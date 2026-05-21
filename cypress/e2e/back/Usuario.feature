#utf-8

#language: pt



Funcionalidade: Criar usuário via API



 Cenário: Criação de usuário com sucesso

    Dado que realizo uma requisição POST para o endpoint "/api/createAccount"

    Então o retorno deve conter o status code 201

    E validar mensagem de resposta "User created!"

    E Validar que o usuário foi criado com sucesso

    E Validar estrutura da resposta da API  