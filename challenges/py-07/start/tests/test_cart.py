import unittest

class Cart(unittest.TestCase):
    def test_empty(self):
        self.assertEqual(sum([]), 0)

    def test_round(self):
        self.assertEqual(round(2.675, 2), 2.68)

    def test_add(self):
        self.assertEqual(1 + 2, 3)
