"""
decode a single binary frame
"""

from __future__ import print_function

import argparse
import json
from datetime import datetime

import kaitaistruct

from satnogsdecoders import decoder
from satnogsdecoders.decoder import kaitai_to_dict

from .db import write_influx
from .transformations import frame_to_datapoints


def get_frame(decoder_name: str, raw_frame: bytes):
    try:
        decoder_class = getattr(decoder, decoder_name.capitalize())
    except AttributeError as exc:
        raise KeyError(
            f'No decoder found (decoder_name: {decoder_name}).') from exc

    try:
        frame = decoder_class.from_bytes(raw_frame)
    except (UnicodeDecodeError, kaitaistruct.ValidationNotEqualError) as exc:
        raise ValueError('Frame could not be parsed.') from exc

    return frame


def decode_frame_to_fields(decoder_name: str, raw_frame: bytes):
    """
    Decode raw frames and return fields as specified by the
    fields definition in 'doc'.
    """
    frame = get_frame(decoder_name, raw_frame)
    return decoder.get_fields(frame, empty=False)


def decode_frame_to_dict(decoder_name: str, raw_frame: bytes):
    """
    Decode raw frame into nested dict, as specified by the
    kaitai struct itself.
    """
    frame = get_frame(decoder_name, raw_frame)
    return kaitai_to_dict(frame)


def decode_frame_to_datapoints(decoder_name: str, raw_frame: bytes):
    """
    Decode raw frames into dict, encode as JSON, then appply JQ filter to create
    a list of datapoints.
    """
    decoded_frame = decode_frame_to_dict(decoder_name, raw_frame)
    datapoints = frame_to_datapoints(filter_name=decoder_name,
                                     decoded_frame=decoded_frame)
    return datapoints


def decode_frame(decoder_name: str, raw_frame: bytes):
    """
    Deprecated.
    Use either `decode_frame_to_dict` or `decode_frame_to_fields` to specify
    more precisely the expected response.
    """
    return decode_frame_to_fields(decoder_name, raw_frame)


def check_decoder_available(decoder_name: str):
    try:
        _ = getattr(decoder, decoder_name.capitalize())
        return True
    except AttributeError:
        return False


def create_datapoints(
        decoder_name,
        raw_frame,
        measurement='telemetry',
        tags={
            'satellite_name': 'TUBIN',
            'satellite_norad_id': 48900,
            'satellite_sat_id': 'QDKJ-9029-5923-5577-6213',
            'telemetry_decoder': 'tubin',
            'station': 'PE0SAT-UHF',
            'observer': 'kerel',
            'app_source': 'sids',
            'decoders_version': '1.90.0',
        },
        demoddata_timestamp=None):
    if demoddata_timestamp is None:
        demoddata_timestamp = datetime.now().isoformat() + 'Z'
    datapoints = decode_frame_to_datapoints(decoder_name, raw_frame)

    def filter_datapoints(datapoints):
        """
        Each datapoint is a dict object that contains one ore more fields, and
        thus corresponds to on or more points in InfluxDB that will be written
        in one single write_points call.

        This method makes sure every item is valid can be safely passed to
        'InfluxDBClient.write_points'.
        """
        for datapoint in datapoints:
            # Ensure datapoint has data fields
            if 'fields' not in datapoint:
                continue

            # Set timestamp to demoddata_timestamp if missing
            if 'time' not in datapoint:
                datapoint['time'] = demoddata_timestamp

            # Ensure datapoint has exactly two keys: fields and time,
            # otherwise skip this item
            if len(datapoint.keys()) != 2:
                continue

            # Add measurement name
            datapoint['measurement'] = measurement

            # Add tags
            datapoint['tags'] = tags

            yield datapoint

    datapoints = list(filter_datapoints(datapoints))

    return datapoints


def main():
    """
    main entry point
    """
    quiet = False
    store = False

    parser = argparse.ArgumentParser(
        description='Decode a raw telemetry frame. '
        'Choose output type using the sub-commnd:\n'
        '\'decode_frames frame [INPUT_FILE]\' returns '
        'the full parsed frame as JSON,\n'
        '\'decode_frames fields [INPUT_FILE]\' returns '
        'a dict with the fields selected by the struct docstring\n'
        'and \'decode_frames points [INPUT_FILE]\' returns '
        'a list of datapoints produced by applying '
        'the JQ filter on the parsed frame.')
    subparsers = parser.add_subparsers(help='help for subcommand',
                                       dest="subcommand")

    subcommands = [
        ('frame', 'Decode frame, returns parsed frame as JSON.'),
        ('fields', 'Decode frame, returns JSON object with fields '
         'as specified in the struct docstring.'),
        ('datapoints',
         'Decode frame, apply JQ filter, returns list of datapoints '
         'in JSON format.')
    ]
    sub_parser = {}
    for subcommand_name, subcommand_help in subcommands:
        sub_parser[subcommand_name] = subparsers.add_parser(
            subcommand_name, help=subcommand_help)
        sub_parser[subcommand_name].add_argument(
            'decoder_name',
            type=str,
            help='name of the decoder (e.g. siriussat)')
        sub_parser[subcommand_name].add_argument(
            'raw_frame_file',
            type=str,
            help='Path to the file containing the raw frame')

    args = parser.parse_args()

    # Load the raw frame
    with open(args.raw_frame_file, 'rb') as rawfile:
        raw_frame = rawfile.read()

    try:
        match args.subcommand:
            case 'frame':
                data = decode_frame_to_dict(args.decoder_name, raw_frame)
            case 'fields':
                data = decode_frame_to_fields(args.decoder_name, raw_frame)
            case 'datapoints':
                data = create_datapoints(args.decoder_name, raw_frame)
                if store:
                    write_influx(data)
            #    data = decode_frame_to_datapoints(args.decoder_name, raw_frame)
    except ValueError:
        print(f'Skip {args.raw_frame_file}: Invalid frame.')
        return

    if not quiet:
        print(json.dumps(data, indent=4, sort_keys=False))
