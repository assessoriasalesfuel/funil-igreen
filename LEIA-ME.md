# Funil iGreen

Quiz para celular que qualifica o lead, recebe os documentos e envia tudo ao painel.

## Arquivos
- `index.html`: todas as telas do quiz
- `config.js`: configuração usada só no computador, para testes
- `img/`: foto e ícones
- `Dockerfile` e `servidor/`: publicação na VPS

## Publicar na VPS (Easypanel)
1. **Fonte → Github:** repositório `assessoriasalesfuel/funil-igreen`, ramo `main`, caminho de build `/`.
2. **Construção:** Dockerfile.
3. **Ambiente:** as variáveis abaixo.
4. **Domínios:** o domínio do funil na porta **80**, com HTTPS.
5. **Implantar.** Depois de mudar uma variável ou enviar código novo, implante de novo.

| Variável | Para que serve |
|---|---|
| `DESTINO` | Endereço do painel que recebe os leads, terminado em `/envio`. Sem ela, o quiz abre, mas avisa que não conseguiu enviar |
| `PIXEL_ID` | ID do Pixel da Meta |
| `LICENCIADO_NOME` e `LICENCIADO_ID` | Aparecem no rodapé |
| `DESCONTO` | Desconto mínimo em %, só o número. Padrão: 10 |

## Testar no computador
Na pasta do projeto: `python -m http.server 8123` e abra http://localhost:8123

## Testar sem mexer nos números
Abra o funil uma vez com `?teste` no fim do endereço. Aquele aparelho deixa de contar no gráfico do painel, mas o lead é enviado normalmente. Para voltar a contar, abra com `?contar`.
