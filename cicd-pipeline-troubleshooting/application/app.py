from flask import Flask, jsonify, render_template_string
from config import Config

app = Flask(__name__)
app.config.from_object(Config)

PAGE = """<!doctype html><title>{{ title }}</title><h1>{{ title }}</h1><p>Pipeline troubleshooting demo</p>"""

@app.get("/")
def home():
    return render_template_string(PAGE, title=app.config["APP_NAME"])

@app.get("/health")
def health():
    return jsonify(status="healthy", service=app.config["APP_NAME"]), 200

@app.get("/api/info")
def info():
    return jsonify(name=app.config["APP_NAME"], version="1.0.0", environment=app.config["APP_ENV"]), 200

@app.get("/api/products")
def products():
    return jsonify(products=[{"id": 1, "name": "Laptop", "price": 799.00}, {"id": 2, "name": "Monitor", "price": 249.00}]), 200

@app.errorhandler(404)
def not_found(error):
    return jsonify(error="not found"), 404

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(app.config["PORT"]))
