# Role: Liberação de pagamento

## Quando deve liberar o pagamento 
1. A tela Multipag só deve ser exibida para o Perfil "Admin" 
2. O botão Processar Pendentes , só é permitido quando temos registros com o status 8=ProntoParaPagamentoMultipag

## Nova Regra 
1. O usuário processar os registros com o Perfil "Analista" na tela de Processamento , quando ele importar o registro ele informa o a ContaDebito do arquivo que esta importando
2. Vamos precisar agora ter um controle , quando ele processar todos os registros daquele Status e o mesmo ficar com o Status 6 ou 8 , neste caso vai liberar para o Admin visualizar os registros na tela de Multipag, 
vamos incluir um novo campo chamado DataLiberacaoParaGeracaoArquivo na tabela Processamento , para marcar o momento que o registro ficou disponivel para geração.

Ex:
     4 registros com status 1 , 2, 3, 4 
    Quando ele finalizar o registro 1 , ele nao ira fazer nada porque ainda temos registros diferente de status 6 e 8 para aquela conta Debito.

    Quando ele processar todos e nao tiver mais nenhum registro e tiver somente com status 6 e 8 , neste caso ele vai marcar nova coluna com a data nova.

    Para ficar mais facil , vamos ajustar a tela de Multipag , para gerar somente registros quando este campo 
    estive preenchido.
