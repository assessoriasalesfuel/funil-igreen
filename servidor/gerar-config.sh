#!/bin/sh
# Cria o config.js do site publicado a partir das variáveis da aba "Ambiente" do Easypanel.
set -e
limpar() { printf '%s' "$1" | tr -d '"\\\r\n'; }
desconto=$(printf '%s' "${DESCONTO:-10}" | tr -cd '0-9')
cat > "${SAIDA:-/usr/share/nginx/html/config.js}" <<FIM
window.FUNIL = {
  desconto: ${desconto:-10},
  destino: "$(limpar "$DESTINO")",
  pixelId: "$(limpar "$PIXEL_ID")",
  licenciado: { nome: "$(limpar "$LICENCIADO_NOME")", id: "$(limpar "$LICENCIADO_ID")" }
};
FIM
