FROM debian:12

RUN apt-get update && apt-get install -y mariadb-server

COPY tools/db_setup.sh /usr/local/bin/db_setup.sh
RUN chmod +x /usr/local/bin/db_setup.sh

RUN sed -i 's/bind-address.*/bind-address=0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf

EXPOSE 3306

ENTRYPOINT ["db_setup.sh"]
CMD ["mariadbd", "--user=mysql"]
