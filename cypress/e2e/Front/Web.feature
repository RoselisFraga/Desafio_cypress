#utf-8

#language: pt



Funcionalidade: Realizar cadastro e adicionar um produto no carrinho


    Cenario: Realizar um novo cadastro de usuário e adicionar um produto no carrinho
        Dado que acesso o site automation exercise
        E acesso Signup_Login
        E realizo um novo cadastro de usuário e salvo
        Quando valido que o login foi realizado com sucesso 
        Então na tela inicial localizo o produto “Men Tshirt”
        E pressiono View Product
        E Adiciono o produto ao carrinho 
        Então Valido mensagem de sucesso 
        E valido nome do produto com sucesso
        E valido valor do produto com sucesso 