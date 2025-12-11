FROM namshi/smtp:latest

# Step 1: Replace standard Debian links with the Archive server links
# This is necessary because Debian 10 (buster) is old/archived
RUN sed -i 's/deb.debian.org/archive.debian.org/g' /etc/apt/sources.list && \
    sed -i 's/security.debian.org/archive.debian.org/g' /etc/apt/sources.list

# Step 2: Update package lists and install net-tools
RUN apt-get update && \
    apt-get install -y net-tools && \
    rm -rf /var/lib/apt/lists/*