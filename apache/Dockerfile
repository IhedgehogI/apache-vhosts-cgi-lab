FROM debian:12-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends apache2 python3 python3-pip && \
    pip3 install --break-system-packages art && \
    rm -rf /var/lib/apt/lists/*

COPY ports.conf /etc/apache2/ports.conf
COPY sites/ /etc/apache2/sites-available/
COPY html/index.html /var/www/html/index.html
COPY www/ /var/www/
COPY cgi-bin/test.py /usr/lib/cgi-bin/test.py

RUN chmod 755 /usr/lib/cgi-bin/test.py && \
    a2enmod cgid && \
    printf 'ServerName localhost\n' > /etc/apache2/conf-available/servername.conf && \
    a2enconf servername && \
    a2ensite 001-default-8080.conf a1.com.conf b2.com.conf c3.com.conf

EXPOSE 80 8080

CMD ["apachectl", "-D", "FOREGROUND"]

