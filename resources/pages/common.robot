*** Settings ***
Documentation     Keywords comuns reutilizáveis em todos os testes web.
...               Contém ações genéricas como abrir/fechar navegador e tratamento de falhas.
Library           SeleniumLibrary


*** Variables ***
${BROWSER}                chrome
${TIMEOUT_PADRAO}         15s
${URL_AMAZON}             https://www.amazon.com.br


*** Keywords ***
Abrir Navegador
    [Documentation]    Abre o navegador Chrome e maximiza a janela.
    Open Browser    about:blank    browser=${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${TIMEOUT_PADRAO}

Fechar Navegador
    [Documentation]    Fecha todas as instâncias do navegador.
    Close All Browsers

Tirar Screenshot Em Caso De Falha
    [Documentation]    Captura screenshot automaticamente quando um teste falha.
    Run Keyword If Test Failed    Capture Page Screenshot
