import json

def read_request_content():
    f = open("Resources/request.json", "r")
    content = f.read()
    json_content = json.loads(content)
    return json_content
