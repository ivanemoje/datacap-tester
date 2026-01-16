FROM python:3.11-slim

# Set work directory
WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy all source files
COPY . .

# Expose port (default 8000, can be overridden by docker-compose)
EXPOSE 8000

# Use environment variable for port, fallback to 8000
CMD ["sh", "-c", "uvicorn server:main --host 0.0.0.0 --port ${PORT:-8000}"]