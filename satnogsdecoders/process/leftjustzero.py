"""
Preprocessor used in kaitai struct to left just with zeros

example:
0xff ---leftjustzero(4)---> 0xff00
"""


class LeftJustZero(object):  # pylint: disable=too-few-public-methods
    """
    LeftJustZero preprocessor class
    """

    def __init__(self, length):
        self.length = length

    def decode(self, in_bindata):  # pylint: disable=no-self-use
        """
        leftjustzero method
        """
        return in_bindata + bytes(self.length - len(in_bindata))
