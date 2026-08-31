FROM python:3.12-slim

WORKDIR /workspace
COPY pyproject.toml README.md ./

# Scaffold-only image. The Week 7 application layer will replace this command.
CMD ["python", "--version"]
