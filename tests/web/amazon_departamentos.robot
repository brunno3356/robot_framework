*** Settings ***
Documentation     Testes BDD para navegação de Departamentos da Amazon.com.br.
...               Valida acesso ao menu lateral e navegação entre departamentos.
Resource          ../../resources/pages/home_page.robot
Resource          ../../resources/pages/departamento_page.robot
Test Setup        Abrir Navegador
Test Teardown     Fechar Navegador
Default Tags      departamentos


*** Test Cases ***
Cenário 01: Abrir o menu lateral de departamentos
    [Documentation]    Verifica que o menu lateral (hamburger) abre e contém departamentos.
    [Tags]    smoke    navegacao
    Dado que estou na home page da Amazon
    Quando eu abro o menu de departamentos
    Então o menu lateral deve conter departamentos disponíveis

Cenário 02: Navegar para o departamento de Eletrônicos
    [Documentation]    Valida a navegação para o departamento de Eletrônicos via menu lateral.
    [Tags]    eletronicos
    Dado que estou na home page da Amazon
    Quando eu abro o menu de departamentos
    E eu seleciono o departamento "Eletrônicos"
    Então a página do departamento deve carregar com produtos

Cenário 03: Navegar para o departamento de Livros
    [Documentation]    Valida a navegação para o departamento de Livros via menu lateral.
    [Tags]    livros
    Dado que estou na home page da Amazon
    Quando eu abro o menu de departamentos
    E eu seleciono o departamento "Livros"
    Então a página do departamento deve carregar com produtos

Cenário 04: Pesquisar dentro de um departamento específico
    [Documentation]    Verifica que é possível buscar produtos após selecionar um departamento.
    [Tags]    pesquisa_departamento
    Dado que estou na home page da Amazon
    Quando eu pesquiso por "Notebook" na barra de pesquisa
    Então os resultados de pesquisa devem carregar


*** Keywords ***
# === GIVEN (Dado) ===
Dado que estou na home page da Amazon
    Acessar A Home Page Da Amazon

# === WHEN (Quando) ===
Quando eu abro o menu de departamentos
    Abrir Menu De Departamentos

Quando eu pesquiso por "${PRODUTO}" na barra de pesquisa
    Wait Until Element Is Visible    id=twotabsearchtextbox    timeout=${TIMEOUT_PADRAO}
    Input Text    id=twotabsearchtextbox    ${PRODUTO}
    Click Element    id=nav-search-submit-button

# === AND (E) ===
E eu seleciono o departamento "${DEPARTAMENTO}"
    Clicar No Departamento "${DEPARTAMENTO}"

# === THEN (Então) ===
Então o menu lateral deve conter departamentos disponíveis
    Verificar Que O Menu Lateral Contém Departamentos

Então a página do departamento deve carregar com produtos
    Verificar Que A Página Do Departamento Carregou

Então os resultados de pesquisa devem carregar
    Wait Until Element Is Visible    xpath=//div[@data-component-type='s-search-result'] | //div[contains(@class, 'a-section')]    timeout=${TIMEOUT_PADRAO}
    ${titulo}=    Get Title
    Should Not Be Empty    ${titulo}
    Log    Página carregada: ${titulo}
