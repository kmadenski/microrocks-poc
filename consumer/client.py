import requests

MICROCKS = "http://localhost:8585/rest/Customers+API/1.0"

# GET - pobierz klienta z mocka
customer = requests.get(f"{MICROCKS}/customers/123").json()
print(f"Klient: {customer['name']}, PESEL: {customer['pesel']}")

# POST - utwórz klienta na mocku
new = requests.post(
    f"{MICROCKS}/customers",
    json={"name": "Anna Nowak", "pesel": "85020234567"},
)
print(f"Utworzono: {new.status_code} → {new.json()}")
