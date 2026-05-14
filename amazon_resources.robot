*** Settings ***
Library           SeleniumLibrary


*** Variables ***
${URL}                   https://www.amazon.com.br/
${MENU_VENDA_AMAZON}     xpath=//a[contains(@href, 'sell.amazon.com.br') or contains(text(), 'Venda na Amazon')]
${CAMPO_PESQUISA}        id=twotabsearchtextbox
${BOTAO_PESQUISA}        id=nav-search-submit-button
${RESULTADO_PESQUISA}    xpath=//div[@data-component-type='s-search-result']


*** Keywords ***
Abrir o navegador
    Open Browser    about:blank    browser=chrome
    Maximize Browser Window

Fechar o navegador
    Close All Browsers

Acessar a home page do site Amazon.com.br
    Go To    ${URL}
    Wait Until Element Is Visible    ${CAMPO_PESQUISA}    timeout=15s

Entrar no menu "Venda na Amazon"
    Wait Until Element Is Visible    ${MENU_VENDA_AMAZON}    timeout=10s
    Click Element    ${MENU_VENDA_AMAZON}

Verificar se aparece a frase "${TEXTO}"
    Wait Until Page Contains    ${TEXTO}    timeout=10s

Verificar se o titulo da pagina contem "${TITULO}"
    ${TITULO_ATUAL}=    Get Title
    Should Contain    ${TITULO_ATUAL}    ${TITULO}    ignore_case=True

Digitar o nome de produto "${PRODUTO}" no campo de pesquisa
    Wait Until Element Is Visible    ${CAMPO_PESQUISA}    timeout=10s
    Input Text    ${CAMPO_PESQUISA}    ${PRODUTO}

Clicar no botao de pesquisa
    Click Element    ${BOTAO_PESQUISA}
    Wait Until Element Is Visible    ${RESULTADO_PESQUISA}    timeout=15s

Verificar o resultado da pesquisa listando o produto "${PRODUTO}"
    ${contagem}=    Get Element Count    ${RESULTADO_PESQUISA}
    Should Be True    ${contagem} > 0    Nenhum resultado encontrado para "${PRODUTO}"
    Log    Encontrados ${contagem} resultados para "${PRODUTO}"