# Use a specific Ubuntu version
FROM ubuntu:20.04

# Create a non-root user
RUN useradd -ms /bin/bash bitcoin
RUN mkdir -p /home/bitcoin/.bitcoin && chown -R bitcoin:bitcoin /home/bitcoin/.bitcoin

# Set the working directory
WORKDIR /home/bitcoin/.bitcoin

# Install dependencies
RUN apt-get update && \
    apt-get install -y software-properties-common && \
    add-apt-repository ppa:bitcoin/bitcoin && \
    apt-get update && \
    apt-get install -y bitcoind && \
    rm -rf /var/lib/apt/lists/*

# Copy the configuration file
COPY bitcoin.conf /home/bitcoin/.bitcoin/bitcoin.conf
RUN chown bitcoin:bitcoin /home/bitcoin/.bitcoin/bitcoin.conf

# Switch to the non-root user
USER bitcoin

# Expose the port
EXPOSE 18332

# Run bitcoind
CMD ["bitcoind", "-printtoconsole"]
