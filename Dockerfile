# Funil iGreen: página estática servida pelo Nginx
FROM nginx:stable-alpine

COPY servidor/site.conf /etc/nginx/conf.d/default.conf
COPY servidor/gerar-config.sh /docker-entrypoint.d/40-gerar-config.sh
RUN chmod +x /docker-entrypoint.d/40-gerar-config.sh

# Só o que o visitante precisa. O config.js é criado ao iniciar, com as variáveis do Easypanel.
COPY index.html /usr/share/nginx/html/
COPY img /usr/share/nginx/html/img

EXPOSE 80
