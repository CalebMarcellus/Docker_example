
FROM python:3
#FROM ubuntu:20.04


# Prevent interactive prompts during package installs
#ENV DEBIAN_FRONTEND=noninteractive

# Update system and install Python + pip
# RUN apt-get update && apt-get install -y python3 python3-pip

# RUN apt-get update && apt-get install -y \
#     python3 \
#     python3-pip \
#     python3-venv \
#     && rm -rf /var/lib/apt/lists/*

# Set Python3 as default
# RUN update-alternatives --install /usr/bin/python python /usr/bin/python3 1

# Install Python libraries
# (replace with whatever you need, e.g. numpy, pandas, flask, etc.)
RUN pip3 install ollama
RUN pip3 install requests
# Set working directory
WORKDIR /app

# Copy your application code
COPY . /app


# Default command (adjust if you have a specific entrypoint)
CMD ["python", "Ollama-example.py"]
