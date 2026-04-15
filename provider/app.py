from flask import Flask, jsonify, request

app = Flask(__name__)


@app.get("/customers")
def list_customers():
    return jsonify([
        {"id": 1, "name": "Jan Kowalski", "nip": "90010112345"},
        {"id": 2, "name": "Anna Nowak", "nip": "85020234567"},
    ])


@app.get("/customers/<int:id>")
def get_customer(id):
    return jsonify({
        "id": id,
        "name": "Jan Kowalski",
        "pesel": "90010112345",
    })


@app.post("/customers")
def create_customer():
    data = request.json
    return jsonify({
        "id": 1,
        "name": data["name"],
        "pesel": data["pesel"],
    }), 201


if __name__ == "__main__":
    app.run(port=5001)
