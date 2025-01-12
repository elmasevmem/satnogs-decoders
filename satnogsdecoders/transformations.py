"""
Transform telemetry frames into datapoints suitable to be added to a timeseries database.
"""
import json
import subprocess
from importlib.resources import files

JQ_CMD = '/usr/bin/jq -f {filter_filename} {input_filename}'
JQ_TIMEOUT = 3  # seconds


def frame_to_datapoints(filter_name: str, decoded_frame: dict):
    """Transform one telemetry frame into a list of datapoints using jq filter"""
    filter_filename = files('satnogsdecoders.jq_filters').joinpath(
        f'{filter_name}.jq')

    if not filter_filename.is_file():
        raise KeyError(f'No JQ filter file found for {filter_name}')

    command = JQ_CMD.format(filter_filename=filter_filename,
                            input_filename='-')
    with subprocess.Popen(
            command,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            stdin=subprocess.PIPE,
            shell=True,
    ) as proc:

        try:
            outs, _ = proc.communicate(
                input=json.dumps(decoded_frame).encode('ascii'),
                timeout=JQ_TIMEOUT)
        except subprocess.TimeoutExpired:
            proc.kill()
            outs, _ = proc.communicate()

        return json.loads(outs)
