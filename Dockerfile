# Base image
FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Copy backend and frontend code
COPY backend/ backend/
COPY frontend/ frontend/

# Install Python dependencies
RUN pip install -r backend/requirements.txt

# Expose port
EXPOSE 80

# Run the app
CMD ["python", "backend/app.py"]
