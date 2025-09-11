import ollama
import requests

# Example: connect to a web server running on the host (port 8080)
# r = requests.get("http://host.docker.internal:11434")
# print("Status:", r.status_code)
# print(r.text[:200])  # show first 200 chars

client = ollama.Client(host="http://host.docker.internal:11434")

model = "elsa"
prompt = "Hello!"

response = client.generate(model=model, prompt=prompt)

print("Response from Ollama:")
print(response.response)
