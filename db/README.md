# Database Setup

This folder contains the PostgreSQL database configuration for the tasks management system.

## Files

- `Dockerfile`: PostgreSQL database container configuration
- `init.sql`: Database initialization script that creates the tasks table

## Database Schema

### Tasks Table

| Field       | Type         | Description                    |
|-------------|--------------|--------------------------------|
| id          | SERIAL       | Primary key (auto-increment)   |
| title       | VARCHAR(255) | Task title (required)          |
| description | TEXT         | Task description (optional)    |
| duration    | INTEGER      | Task duration in minutes       |

## Running the Database

### Using Docker

```bash
# Build the image
docker build -t tasks-db ./db

# Run the container
docker run -d \
  --name tasks-db \
  -p 5432:5432 \
  -e POSTGRES_PASSWORD=tasks_password \
  tasks-db
```

### Using Docker Compose

Add this service to your `docker-compose.yml`:

```yaml
services:
  db:
    build: ./db
    container_name: tasks-db
    ports:
      - "5432:5432"
    environment:
      POSTGRES_DB: tasks_db
      POSTGRES_USER: tasks_user
      POSTGRES_PASSWORD: tasks_password
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```

## Connection Details

- **Host**: localhost
- **Port**: 5432
- **Database**: tasks_db
- **User**: tasks_user
- **Password**: tasks_password

## Connection String

```
postgresql://tasks_user:tasks_password@localhost:5432/tasks_db
```
