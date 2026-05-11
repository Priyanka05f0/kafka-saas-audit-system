from flask import Flask, request, jsonify
from kafka import KafkaProducer
import json

app = Flask(__name__)

VALID_TENANTS = [
    "tenant-acme",
    "tenant-globex",
    "tenant-initech"
]

BOOTSTRAP = "kafka:9092"


def get_producer(username):
    return KafkaProducer(
        bootstrap_servers=BOOTSTRAP,
        value_serializer=lambda v: json.dumps(v).encode("utf-8")
    )


@app.route("/")
def home():
    return "Kafka SaaS Audit System Running"


@app.route("/events", methods=["POST"])
def events():

    tenant = request.headers.get("X-Tenant-ID")

    if tenant not in VALID_TENANTS:

        try:
            producer = get_producer("system")

            producer.send(
                "audit.violations",
                {
                    "error": "unauthorized tenant",
                    "tenant": tenant
                }
            )

            producer.flush()

        except Exception as e:
            print(e)

        return jsonify({
            "error": "Unauthorized"
        }), 401

    data = request.json

    topic = f"audit.{tenant}.events"

    try:
        producer = get_producer(tenant)

        producer.send(topic, data)

        producer.flush()

        return jsonify({
            "message": "accepted",
            "tenant": tenant,
            "topic": topic
        }), 202

    except Exception as e:

        return jsonify({
            "error": str(e)
        }), 500


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)