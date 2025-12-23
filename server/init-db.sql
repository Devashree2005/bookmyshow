-- Create seats table
CREATE TABLE IF NOT EXISTS seats (
    id VARCHAR(10) PRIMARY KEY
);

-- Create bookings table
CREATE TABLE IF NOT EXISTS bookings (
    id UUID PRIMARY KEY,
    seat_id VARCHAR(10) REFERENCES seats(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert seats A1 to A30
INSERT INTO seats (id) VALUES
('A1'), ('A2'), ('A3'), ('A4'), ('A5'), ('A6'), ('A7'), ('A8'), ('A9'), ('A10'),
('A11'), ('A12'), ('A13'), ('A14'), ('A15'), ('A16'), ('A17'), ('A18'), ('A19'), ('A20'),
('A21'), ('A22'), ('A23'), ('A24'), ('A25'), ('A26'), ('A27'), ('A28'), ('A29'), ('A30')
ON CONFLICT (id) DO NOTHING;
