-- Create tasks table
CREATE TABLE IF NOT EXISTS tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    duration INTEGER NOT NULL
);

-- Create index on title for faster searches
CREATE INDEX idx_tasks_title ON tasks(title);

-- Insert sample data
INSERT INTO tasks (title, description, duration) VALUES
    ('Setup Database', 'Create PostgreSQL database with Docker', 30),
    ('Design API', 'Design RESTful API endpoints for task management', 60),
    ('Implement Backend', 'Build backend service with Express.js', 120);
