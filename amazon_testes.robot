*** Settings ***
Documentation     Testes automatizados para o site Amazon.com.br utilizando a biblioteca SeleniumLibrary.
Resource          amazon_resources.robot
Test Setup        Abrir o navegador
Test Teardown     Fechar o navegador

*** Test Cases ***

Caso de Teste 01 - Acesso ao menu "Venda na Amazon"
    [Documentation]    Este teste verifica o acesso ao menu "Venda na Amazon" no site Amazon.com.br
    ...                e valida que a página de destino carregou corretamente.
    [Tags]             VendaNaAmazon
    Acessar a home page do site Amazon.com.br
    Entrar no menu "Venda na Amazon"
    Verificar se o titulo da pagina contem "Amazon"

Caso de Teste 02 - Pesquisa de um produto
    [Documentation]    Este teste verifica a funcionalidade de pesquisa no site Amazon.com.br, garantindo que o produto "Xbox Series S" seja listado nos resultados.
    [Tags]             PesquisaProduto
    Acessar a home page do site Amazon.com.br
    Digitar o nome de produto "Xbox Series S" no campo de pesquisa
    Clicar no botao de pesquisa
    Verificar o resultado da pesquisa listando o produto "Xbox"