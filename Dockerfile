# Base image
FROM python:3.12-slim
# Create app directory
WORKDIR /app
# Copy requirements separately for caching
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
# Copy project files
COPY . .
# SQLite database lives here (mounted as a volume in docker-compose.yml)
RUN mkdir -p /app/data
# Expose port for internal container use
EXPOSE 8000
# Gunicorn command
CMD ["gunicorn", "--workers", "3", "--bind", "0.0.0.0:8000", "FarmersMarket.wsgi:application"]
