FROM perl:5.42

# locale support
RUN apt-get update && \
    apt-get install -y locales && \
    rm -rf /var/lib/apt/lists/* && \
    sed -i -e 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen && \
    locale-gen

RUN cpanm Dezi Dezi::App

EXPOSE 5000

CMD ["dezi"]
