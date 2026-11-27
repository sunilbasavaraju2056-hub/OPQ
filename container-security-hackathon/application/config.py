import os

# Synthetic configuration for the exercise. No real credentials are used.
APP_NAME = os.getenv("APP_NAME", "container-security-hackathon")
DUMMY_API_TOKEN = "DUMMY-CONTAINER-TOKEN-7d8f9a"
PORT = int(os.getenv("PORT", "8080"))
