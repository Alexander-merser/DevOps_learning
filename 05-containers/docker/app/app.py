import os

import redis
from flask import Flask, jsonify

app = Flask(__name__)
r = redis.Redis(host=os.getenv("REDIS_HOST", "redis"), port=6379, decode_responses=True)


@app.get("/")
def index():
    count = r.incr("visits")
    return jsonify(message="Hello from DevOps Learning", visits=count)


@app.get("/health")
def health():
    try:
        r.ping()
        return jsonify(status="ok"), 200
    except redis.RedisError as e:
        return jsonify(status="degraded", error=str(e)), 503


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
