FROM debian:stable

# Minimal Chromium image for automated tests. Runs as an unprivileged user.
RUN apt-get update && apt-get install -y \
    chromium \
    ca-certificates \
    && useradd -m nonroot \
    && mkdir -p /home/nonroot/.config/chromium \
    && chown -R nonroot:nonroot /home/nonroot

# Keep a tiny, readable entrypoint that ensures the profile directory exists
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

USER nonroot
ENV HOME=/home/nonroot

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["chromium", "--headless", "--disable-gpu", "--no-sandbox"]
