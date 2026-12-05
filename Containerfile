FROM fedora:latest

# Install httpd and create /var/www/html/index.html
RUN dnf install -y httpd && \
    dnf clean all && \
    echo "Containers are easy!" > /var/www/html/index.html

# Create user collin and /structure with 777 permissions as root
USER root
RUN useradd collin && \
    mkdir -p /structure && \
    chmod 777 /structure

# Create /structure/sync-work as sync
USER sync
RUN mkdir -p /structure/sync-work

# Create /structure/nobody-work as nobody
USER nobody
RUN mkdir -p /structure/nobody-work

# Switch back to root so httpd can bind to port 80
USER root
EXPOSE 80
ENTRYPOINT /usr/sbin/httpd -DFOREGROUND