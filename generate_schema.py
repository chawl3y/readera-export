# generate_schema.py
import json
from genson import SchemaBuilder

builder = SchemaBuilder()
with open('library.json', 'r') as f:
    data = json.load(f)
builder.add_object(data)

with open('library_schema.json', 'w') as f:
    json.dump(builder.to_schema(), f, indent=2)

print("Schema generated to library_schema.json")
