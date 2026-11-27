from flask import Flask, jsonify

app = Flask(__name__)

@app.get("/health")
def health():
    return jsonify(status="healthy"), 200

@app.get("/info")
def info():
    return jsonify(name="container-security-hackathon", version="1.0.0", runtime="python"), 200

@app.get("/api/orders")
def orders():
    return jsonify(orders=[{"id": 1001, "status": "ready"}, {"id": 1002, "status": "pending"}]), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
