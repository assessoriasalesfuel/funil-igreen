// Tudo o que muda no funil fica aqui.
window.FUNIL = {
  // Desconto da oferta, em %. Aparece em todas as telas e no cálculo da economia.
  descontoMaximo: 30,
  // Endereço que recebe número + documentos. Sem ele, o quiz só simula o envio
  // no seu computador; publicado na internet, ele avisa que o envio está indisponível.
  destino: "http://localhost:8200/envio",
  // ID do Pixel da Meta. Aqui fica vazio, para os testes no computador não entrarem nas campanhas.
  // O do site publicado está em servidor/gerar-config.sh.
  pixelId: "",
  // Aparece no rodapé. Ex.: { nome: "Seu Nome", id: "123456" }
  licenciado: { nome: "", id: "" }
};
