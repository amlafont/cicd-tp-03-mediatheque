# Emprunter un document disponible
POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "L-00002" }
HTTP 201
[Asserts]
jsonpath "$.document" == "L-00002"

# Emprunter un document déjà emprunté :
POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "L-00001" }
HTTP 409

# Emprunter un document inconnu
POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "LLLLLLLLLLLL" }
HTTP 404

# Emprunter par un adhérent inconnu
POST {{base}}/api/emprunts
{ "adherent": "AAAAAAAAAA", "document": "L-00001" }
HTTP 404