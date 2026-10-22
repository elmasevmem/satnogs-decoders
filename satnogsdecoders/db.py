"""Module for writing data to InfluxDB."""
from influxdb import InfluxDBClient


class Settings:
    INFLUX_HOST = 'localhost'
    INFLUX_PORT = '8086'
    INFLUX_USER = 'db'
    INFLUX_PASS = 'db'
    INFLUX_DB = 'mydb'
    INFLUX_SSL = False
    INFLUX_VERIFY_SSL = False


settings = Settings()


def write_influx(json_obj):
    """Take a json object and send to influxdb."""
    client = InfluxDBClient(settings.INFLUX_HOST,
                            settings.INFLUX_PORT,
                            settings.INFLUX_USER,
                            settings.INFLUX_PASS,
                            settings.INFLUX_DB,
                            ssl=settings.INFLUX_SSL,
                            verify_ssl=settings.INFLUX_VERIFY_SSL)
    client.write_points(json_obj)
