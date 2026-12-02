GET {{base}}/health
HTTP 200
[Asserts]
jsonpath "$.status" == "UP"
header "Content-Type" contains "application/json"