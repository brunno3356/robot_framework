*** Settings ***
Documentation     Page Object da página de Departamentos da Amazon.com.br.
...               Contém locators e keywords para navegação entre departamentos.
Library           SeleniumLibrary
Resource          common.robot


*** Variables ***
# === LOCATORS DE DEPARTAMENTOS ===
${MENU_TODOS}                       id=nav-hamburger-menu
${PAINEL_LATERAL}                   id=hmenu-content
${LINK_ELETRONICOS}                 xpath=//a[contains(@href, 'Eletronicos') or contains(text(), 'Eletrônic')]
${LINK_LIVROS}                      xpath=//a[contains(@href, 'Livros') or contains(text(), 'Livros')]
${LINK_COMPUTADORES}                xpath=//a[contains(@href, 'Computadores') or contains(text(), 'Computadores')]
${TITULO_DEPARTAMENTO}              xpath=//h1 | //span[contains(@class, 'nav-a-content') and contains(@class, 'active')]
${BREADCRUMB}                       xpath=//div[contains(@class, 'breadcrumb')] | //ul[@class='a-unordered-list a-horizontal a-size-small']
${CATEGORIAS_SIDEBAR}               xpath=//div[@id='departments']//li | //div[contains(@class, 'left')]//li
${NAV_CATEGORIAS}                   xpath=//div[@id='nav-subnav'] | //div[@id='wayfinding-breadcrumbs_feature_div']


*** Keywords ***
Abrir Menu De Departamentos
    [Documentation]    Abre o menu lateral (hamburger) de departamentos.
    Wait Until Element Is Visible    ${MENU_TODOS}    timeout=${TIMEOUT_PADRAO}
    Click Element    ${MENU_TODOS}
    Wait Until Element Is Visible    ${PAINEL_LATERAL}    timeout=${TIMEOUT_PADRAO}

Clicar No Departamento "${DEPARTAMENTO}"
    [Documentation]    Navega para um departamento específico pelo menu lateral.
    Wait Until Element Is Visible    xpath=//a[contains(text(), '${DEPARTAMENTO}')]    timeout=${TIMEOUT_PADRAO}
    Click Element    xpath=//a[contains(text(), '${DEPARTAMENTO}')]
    Sleep    2s    # Aguarda carregamento da página do departamento

Verificar Que A Página Do Departamento Carregou
    [Documentation]    Valida que uma página de departamento carregou com conteúdo.
    Wait Until Element Is Visible    xpath=//div[@data-component-type='s-search-result'] | //div[contains(@class, 'a-section')]    timeout=${TIMEOUT_PADRAO}
    ${titulo}=    Get Title
    Should Not Be Empty    ${titulo}
    Log    Página carregada: ${titulo}

Verificar Que Existem Produtos No Departamento
    [Documentation]    Verifica que há produtos listados na página do departamento.
    ${contagem}=    Get Element Count    xpath=//div[@data-component-type='s-search-result'] | //div[contains(@class, 'product')]
    Should Be True    ${contagem} > 0    Nenhum produto encontrado no departamento

Verificar Que O Menu Lateral Contém Departamentos
    [Documentation]    Valida que o menu lateral contém links de departamentos.
    Wait Until Element Is Visible    ${PAINEL_LATERAL}    timeout=${TIMEOUT_PADRAO}
    Page Should Contain Element    xpath=//div[@id='hmenu-content']//a
    ${contagem}=    Get Element Count    xpath=//div[@id='hmenu-content']//a
    Should Be True    ${contagem} > 5    O menu deveria conter mais departamentos
    Log    Menu contém ${contagem} links de departamentos
