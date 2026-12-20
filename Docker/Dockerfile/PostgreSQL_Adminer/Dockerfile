FROM postgres:16-alpine
ENV POSTGRES_USER=myuser
ENV POSTGRES_PASSWORD=mypassword
ENV POSTGRES_DB=mydatabase
COPY init.sql /docker-entrypoint-initdb.d/init.sql
