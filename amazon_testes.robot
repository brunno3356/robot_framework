*** Settings ***
Documentation     Testes automatizados para o site Amazon.com.br utilizando a biblioteca SeleniumLibrary.
Resource          amazon_resources.robot
Task Setup        abrir o navegador
# Task Teardown     fechar o navegador

*** Test Cases ***

Caso de Teste 01 - Acesso ao menu "Eletronicos"
    [Documentation]    Este teste verifica o acesso ao menu "Eletrônicos" no site Amazon.com.br e valida o título da página,
    ...                a presença de uma frase específica e a categoria "Computadores e Informática".
    [Tags]             MenuEletronicos
    Acessar a home page do site Amazon.com.br
      Entrar no menu "Venda na Amazon"
      Verificar se aparece a frase "Comissão ZERO por até 5 meses" 
      Verificar se o título da página fica "Comece a Vender na Amazon | Amazon.com.br "

#     Verificar se aparece a categoria "Computadores eInformática"

# Caso de Teste 02 - Pesquisa de um produto
#     [Documentation]    Este teste verifica a funcionalidade de pesquisa no site Amazon.com.br, garantindo que o produto "Xbox Series S" seja listado nos resultados.
#     [Tags]             PesquisaProduto
#     Acessar a home page do site Amazon.com.br 
#     Digitar o nome de produto "Xbox Series S" no campo de pesquisa
#     Clicar no botão de pesquisa 
#     Verificar o resultado da pesquisa, listando o produto pesquisado