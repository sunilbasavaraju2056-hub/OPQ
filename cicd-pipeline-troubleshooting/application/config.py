import os

class Config:
    APP_NAME = os.getenv("APP_NAME", "CICD Troubleshooting App")
    APP_ENV = os.getenv("APP_ENV")
    if not APP_ENV:
        raise RuntimeError("APP_ENV is required")
    PORT = int(os.getenv("APP_PORT", "5000"))
