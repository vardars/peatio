# ---- Builder Stage ----
FROM ubuntu:20.04 AS builder

# Install build dependencies
RUN apt-get update && \
    apt-get install -y git-core curl zlib1g-dev build-essential \
    libssl-dev libreadline-dev libyaml-dev libsqlite3-dev sqlite3 \
    libxml2-dev libxslt1-dev libcurl4-openssl-dev \
    python-software-properties libffi-dev rbenv ruby-build wget \
    nodejs npm imagemagick && \
    rm -rf /var/lib/apt/lists/*

# Set up Ruby
ENV RBENV_ROOT /usr/local/rbenv
ENV PATH $RBENV_ROOT/bin:$RBENV_ROOT/shims:$PATH
RUN rbenv install 2.7.2 && \
    rbenv global 2.7.2

# Install Bundler
RUN gem install bundler

# Copy the application code
COPY peatio /app
WORKDIR /app

# Install gems
RUN bundle install --jobs 4 --retry 3

# Precompile assets
RUN bundle exec rake assets:precompile

# ---- Final Stage ----
FROM ubuntu:20.04

# Create a non-root user
RUN useradd -ms /bin/bash app
WORKDIR /home/app

# Install runtime dependencies
RUN apt-get update && \
    apt-get install -y libsqlite3-0 libcurl4-openssl-dev nodejs && \
    rm -rf /var/lib/apt/lists/*

# Copy the application from the builder stage
COPY --from=builder /app /home/app
COPY --from=builder /usr/local/rbenv /usr/local/rbenv

# Set up the environment
ENV RBENV_ROOT /usr/local/rbenv
ENV PATH $RBENV_ROOT/bin:$RBENV_ROOT/shims:$PATH
RUN chown -R app:app /home/app

# Switch to the non-root user
USER app

# Expose the port
EXPOSE 3000

# Start the application
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]
