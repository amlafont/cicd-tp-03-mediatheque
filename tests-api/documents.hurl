# Un document qui n'existe pas
GET {{base}}/api/documents/X-99999
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

# Une liste de documents qui existent - tests recherche sans majuscules et accents
GET {{base}}/api/documents?titre=les%20miserables
HTTP 200
[Asserts]
jsonpath "$[0].titre" == "Les Misérables"

# Aucun document ne correspond - liste vite retournée
GET {{base}}/api/documents?titre=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
HTTP 200
[Asserts]
jsonpath "$" count == 0

# Un titre de moins de 3 lettres - erreur 400
GET {{base}}/api/documents?titre=X
HTTP 400
[Asserts]
jsonpath "$.erreur" contains "au moins 3 caractères"