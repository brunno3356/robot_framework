*** Settings ***
Documentation     Page Object da Home Page da Amazon.com.br.
...               Contém locators e keywords específicos da página inicial.
Library           SeleniumLibrary
Resource          common.robot


*** Variables ***
# === LOCATORS DA HOME PAGE ===
${LOGO_AMAZON}                      id=nav-logo-sprites
${CAMPO_PESQUISA}                   id=twotabsearchtextbox
${BOTAO_PESQUISA}                   id=nav-search-submit-button
${MENU_HAMBURGER}                   id=nav-hamburger-menu
${LINK_CONTA}                       id=nav-link-accountList
${ICONE_CARRINHO}                   id=nav-cart
${NAVBAR}                           id=navbar-main
${MENU_VENDA_NA_AMAZON}             xpath=//a[contains(@href, 'sell.amazon.com.br') or contains(text(), 'Venda na Amazon')]
${MENU_OFERTAS_DO_DIA}              xpath=//a[contains(@href, 'deals') or contains(text(), 'Ofertas')]
${MENU_MAIS_VENDIDOS}               xpath=//a[contains(@href, 'bestsellers') or contains(text(), 'Mais Vendidos')]


*** Keywords ***
Acessar A Home Page Da Amazon
    [Documentation]    Navega para a home page da Amazon.com.br e aguarda carregamento.
    Go To    ${URL_AMAZON}
    Wait Until Element Is Visible    ${CAMPO_PESQUISA}    timeout=${TIMEOUT_PADRAO}

Verificar Que A Home Page Carregou Corretamente
    [Documentation]    Valida que elementos essenciais da home page estão visíveis.
    Element Should Be Visible    ${LOGO_AMAZON}
    Element Should Be Visible    ${CAMPO_PESQUISA}
    Element Should Be Visible    ${BOTAO_PESQUISA}
    Element Should Be Visible    ${ICONE_CARRINHO}

Verificar Que O Título Da Página Contém "${TEXTO}"
    [Documentation]    Verifica se o título da página contém o texto esperado.
    ${titulo}=    Get Title
    Should Contain    ${titulo}    ${TEXTO}    ignore_case=True

Verificar Menu Principal Visível
    [Documentation]    Valida que a barra de navegação principal está visível.
    Element Should Be Visible    ${NAVBAR}

Clicar No Menu Venda Na Amazon
    [Documentation]    Clica no link "Venda na Amazon" no menu principal.
    Wait Until Element Is Visible    ${MENU_VENDA_NA_AMAZON}    timeout=${TIMEOUT_PADRAO}
    Click Element    ${MENU_VENDA_NA_AMAZON}

A Página De Venda Na Amazon Deve Carregar
    [Documentation]    Verifica que a página de destino "Venda na Amazon" carregou.
    Wait Until Element Is Visible    xpath=//h1    timeout=${TIMEOUT_PADRAO}
    ${titulo}=    Get Title
    Should Not Be Empty    ${titulo}
    Log    Título da página: ${titulo}
