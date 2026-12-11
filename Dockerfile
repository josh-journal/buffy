FROM ruby:4.0.2-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        cmake \
        cloc \
        git \
        libgit2-dev \
        libicu-dev \
        libzstd-dev \
        pkg-config \
    && rm -rf /var/lib/apt/lists/*

RUN gem install bundler --version 4.0.6 --no-document

WORKDIR /app

RUN groupadd --system buffy \
    && useradd --system --gid buffy --home-dir /app buffy

COPY Gemfile Gemfile.lock Gemfile_custom ./
RUN bundle install

COPY --chown=buffy:buffy . .
RUN mkdir -p /app/tmp && chown -R buffy:buffy /app

USER buffy

EXPOSE 3000

CMD ["bundle", "exec", "puma", "-C", "./puma-config.rb"]
