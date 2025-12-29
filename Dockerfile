# Use Python 3.11 as recommended for Firebase/Cloud Run compat
FROM python:3.11-slim

WORKDIR /app

# Install build dependencies for libraries like chromadb/hnswlib
RUN apt-get update && apt-get install -y \
    build-essential \
    g++ \
    cmake \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Expose the port that Cloud Run expects
ENV PORT=8080
EXPOSE 8080

# Run the application
CMD ["python", "app.py"]
