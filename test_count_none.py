import unittest

from notes_cli.notes import count_notes

class CountNoneTests(unittest.TestCase):
  def test_none_counts_as_zero(self):
    self.assertEqual(count_notes(None), 0)
