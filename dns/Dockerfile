FROM alpine:3.18

# dnsmasq provides a small DNS server used to implement the project blocklist.
# The container mounts `blocklist.conf` into `/etc/dnsmasq.d/blocked.conf`.
RUN apk add --no-cache dnsmasq

COPY blocklist.conf /etc/dnsmasq.d/blocked.conf

EXPOSE 53/tcp 53/udp

# Run dnsmasq in the foreground so Docker can manage the process
CMD ["/usr/sbin/dnsmasq", "-k", "--no-resolv", "--keep-in-foreground"]
