# 1. Base image
FROM python:3.12-slim

# 2. Environment settings
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# 3. Working directory
WORKDIR /app

# 4. Install dependencies first (for layer caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy application code
COPY . .


# 7. Document the port
EXPOSE 8080

# 8. Start command
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]
