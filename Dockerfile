FROM python:3.9-slim

WORKDIR /app

COPY requirements.txt requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Expose the port that Cloud Run expects
ENV PORT=8080
EXPOSE 8080

# Run the application
# We use the python script directly. 
# Ensure app.py uses os.getenv('PORT') if available, or defaults to 8080.
CMD ["python", "app.py"]
