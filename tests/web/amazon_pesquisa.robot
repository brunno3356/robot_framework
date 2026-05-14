*** Settings ***
Documentation     Testes BDD para a funcionalidade de Pesquisa da Amazon.com.br.
...               Valida busca de produtos, resultados e filtros.
Resource          ../../resources/pages/home_page.robot
Resource          ../../resources/pages/pesquisa_page.robot
Test Setup        Abrir Navegador
Test Teardown     Fechar Navegador
Default Tags      pesquisa


*** Test Cases ***
Cenário 01: Pesquisar um produto e verificar resultados
    [Documentation]    Verifica que ao pesquisar um produto, os resultados são exibidos corretamente.
    [Tags]    critical    smoke
    Dado que estou na home page da Amazon
    Quando eu pesquiso por "Kindle"
    Então os resultados devem conter o produto "Kindle"

Cenário 02: Pesquisar produto e verificar que a página de resultados carregou
    [Documentation]    Valida o carregamento completo da página de resultados após pesquisa.
    [Tags]    resultados
    Dado que estou na home page da Amazon
    Quando eu pesquiso por "Echo Dot"
    Então a página de resultados deve estar carregada
    E existem filtros de departamento disponíveis

Cenário 03: Pesquisar um produto e verificar informações do primeiro resultado
    [Documentation]    Verifica que o primeiro resultado da pesquisa contém informações válidas.
    [Tags]    detalhes
    Dado que estou na home page da Amazon
    Quando eu pesquiso por "Fone Bluetooth"
    Então o primeiro produto deve ter um nome válido

Cenário 04: Pesquisar produto com nome específico "Xbox Series S"
    [Documentation]    Testa a pesquisa com um produto específico de alta relevância.
    [Tags]    produto_especifico
    Dado que estou na home page da Amazon
    Quando eu pesquiso por "Xbox Series S"
    Então os resultados devem conter o produto "Xbox"

Cenário 05: Realizar duas pesquisas consecutivas
    [Documentation]    Verifica que é possível fazer múltiplas pesquisas na mesma sessão.
    [Tags]    regressao
    Dado que estou na home page da Amazon
    Quando eu pesquiso por "Mouse Gamer"
    Então os resultados devem conter o produto "Mouse"
    Quando eu pesquiso por "Teclado Mecânico"
    Então os resultados devem conter o produto "Teclado"


*** Keywords ***
# === GIVEN (Dado) ===
Dado que estou na home page da Amazon
    Acessar A Home Page Da Amazon

# === WHEN (Quando) ===
Quando eu pesquiso por "${PRODUTO}"
    Digitar "${PRODUTO}" No Campo De Pesquisa
    Clicar No Botão De Pesquisa

# === THEN (Então) ===
Então os resultados devem conter o produto "${PRODUTO}"
    Verificar Que Os Resultados Contêm "${PRODUTO}"

Então a página de resultados deve estar carregada
    Verificar Que A Página De Resultados Carregou

Então o primeiro produto deve ter um nome válido
    Verificar Nome Do Primeiro Produto Não Está Vazio

# === AND (E) ===
E existem filtros de departamento disponíveis
    Verificar Que Existem Filtros De Departamento
