-- Create words table for WordleUz game
CREATE TABLE words (
  id SERIAL PRIMARY KEY,
  word VARCHAR(5) NOT NULL,
  level_id INTEGER NOT NULL,
  difficulty INTEGER DEFAULT 1,
  category VARCHAR(50),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add unique constraint to prevent duplicate words at same level
ALTER TABLE words ADD CONSTRAINT unique_word_level UNIQUE (word, level_id);

-- Create index for faster lookups
CREATE INDEX idx_words_level_id ON words (level_id);
CREATE INDEX idx_words_difficulty ON words (difficulty);

-- Insert demo words for each level
INSERT INTO words (word, level_id, difficulty, category) VALUES
('OLCHA', 1, 1, 'meva'),
('KITOB', 2, 2, 'buyum'),
('QALAM', 3, 2, 'buyum'),
('DARYO', 4, 3, 'tabiat'),
('BULUT', 5, 3, 'tabiat'),
('GULLAR', 1, 2, 'tabiat'),
('BOZOR', 2, 2, 'joy'),
('MAKTAB', 3, 3, 'joy'),
('DAFTAR', 4, 2, 'buyum'),
('MUSHUK', 5, 1, 'hayvon'),
('TOVUQ', 1, 2, 'hayvon'),
('BALIQ', 2, 2, 'hayvon'),
('QUYOSH', 3, 3, 'tabiat'),
('ESHIK', 4, 2, 'buyum'),
('POYABZAL', 5, 4, 'buyum');

-- Enable Row Level Security (RLS)
ALTER TABLE words ENABLE ROW LEVEL SECURITY;

-- Create policy to allow read access to all users
CREATE POLICY "Allow read access to words" ON words
  FOR SELECT USING (true);

-- Grant access to authenticated users
GRANT SELECT ON words TO authenticated;
GRANT SELECT ON words TO anon;