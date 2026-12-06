import unittest

from notes_cli.notes import add_note

class NoteTests(unittest.TestCase):
  def test_add_note(self):
    self.assertEqual(add_note([], ' buy milk '), ['buy milk'])

  def test_empty_note_rejected(self):
    with self.assertRaises(ValueError):
      add_notes([], '  ')
