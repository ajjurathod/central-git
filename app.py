from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/")
def home():
    return jsonify(message="Hello from myapp v1", status="ok")

@app.route("/health")
def health():
    return jsonify(status="healthy"), 200
