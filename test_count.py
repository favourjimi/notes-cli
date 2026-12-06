import unittest

from notes_cli.notes import count_notes

class CountTests(unittest.TestCase):
  def test_count_notes(self):
    self.assertEqual(count_notes(['a', 'b']), 2)
