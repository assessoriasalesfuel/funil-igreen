// Tudo o que muda no funil fica aqui.
window.FUNIL = {
  // Desconto mínimo garantido, em %. Aparece na primeira página e na economia estimada.
  desconto: 10,
  // Endereço que recebe número + documentos. Sem ele, o quiz só simula o envio
  // no seu computador; publicado na internet, ele avisa que o envio está indisponível.
  destino: "http://localhost:8200/envio",
  // ID do Pixel da Meta. Vazio = nenhum rastreamento.
  pixelId: "",
  // Aparece no rodapé. Ex.: { nome: "Seu Nome", id: "123456" }
  licenciado: { nome: "", id: "" }
};
