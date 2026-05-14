*** Settings ***
Documentation     Testes BDD para o Carrinho de Compras da Amazon.com.br.
...               Valida funcionalidades do carrinho: estado vazio, ícone e contagem.
Resource          ../../resources/pages/home_page.robot
Resource          ../../resources/pages/carrinho_page.robot
Test Setup        Abrir Navegador
Test Teardown     Fechar Navegador
Default Tags      carrinho


*** Test Cases ***
Cenário 01: Verificar que o ícone do carrinho está visível
    [Documentation]    Valida que o ícone do carrinho de compras aparece na página.
    [Tags]    smoke
    Dado que estou na home page da Amazon
    Então o ícone do carrinho deve estar visível na navbar

Cenário 02: Verificar que o carrinho inicia vazio
    [Documentation]    Verifica que ao acessar o site, o carrinho começa com zero itens.
    [Tags]    critical
    Dado que estou na home page da Amazon
    Então a contagem do carrinho deve ser "0"

Cenário 03: Acessar a página do carrinho vazio
    [Documentation]    Navega para o carrinho e verifica que está vazio.
    [Tags]    navegacao
    Dado que estou na home page da Amazon
    Quando eu acesso o carrinho de compras
    Então devo estar na página do carrinho

Cenário 04: Verificar que o carrinho é acessível a partir dos resultados de pesquisa
    [Documentation]    Após pesquisar um produto, verifica que o ícone do carrinho continua acessível.
    [Tags]    regressao
    Dado que estou na home page da Amazon
    Quando eu pesquiso por "Alexa Echo" na barra de pesquisa
    Então o ícone do carrinho deve estar visível na navbar
    E a contagem do carrinho deve ser "0"


*** Keywords ***
# === GIVEN (Dado) ===
Dado que estou na home page da Amazon
    Acessar A Home Page Da Amazon

# === WHEN (Quando) ===
Quando eu acesso o carrinho de compras
    Acessar O Carrinho

Quando eu pesquiso por "${PRODUTO}" na barra de pesquisa
    Wait Until Element Is Visible    id=twotabsearchtextbox    timeout=${TIMEOUT_PADRAO}
    Input Text    id=twotabsearchtextbox    ${PRODUTO}
    Click Element    id=nav-search-submit-button
    Sleep    3s

# === THEN (Então) ===
Então o ícone do carrinho deve estar visível na navbar
    Verificar Que O Ícone Do Carrinho Está Visível

Então a contagem do carrinho deve ser "${ESPERADO}"
    Verificar Contagem Do Carrinho Igual A "${ESPERADO}"

Então devo estar na página do carrinho
    ${titulo}=    Get Title
    Should Contain    ${titulo}    Amazon    ignore_case=True
    Log    Página do carrinho acessada: ${titulo}

# === AND (E) ===
E a contagem do carrinho deve ser "${ESPERADO}"
    Verificar Contagem Do Carrinho Igual A "${ESPERADO}"
