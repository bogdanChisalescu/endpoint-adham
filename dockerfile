FROM python:3.14-slim

WORKDIR /app

# Copy and install dependencies first to leverage Docker layer caching
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy your application code
COPY . .

# Run the FastAPI server
CMD ["fastapi", "run", "app/main.py", "--port", "3333"]