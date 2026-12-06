def add_note(notes, text):
  text = text.strip()
  if not text:
    raise ValueError('note cannot be empty')
  return notes + [text]
