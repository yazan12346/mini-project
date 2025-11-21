FROM python:3.11-slim

# Lightweight mitmproxy image used for transparent HTTP inspection.
RUN pip install --no-cache-dir mitmproxy

CMD ["mitmdump", "--mode", "transparent", "--showhost"]
