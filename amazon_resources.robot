*** Settings ***
Library           SeleniumLibrary


*** Variables ***
${URL}                   https://www.amazon.com.br/
${Venda na Amazon}          //header[@id='navbar-main']//li[1]//div[1]
${Header_Comissão ZERO por até 5 meses}    //h1[contains(text(),'Comissão ZERO por até 5 meses')]

*** Keywords ***
Abrir o navegador
    Open Browser   browser=chrome 
    Maximize Browser Window


Fechar o navegador
    Close Browser


Acessar a home page do site Amazon.com.br
    Go To    ${URL}
    Wait Until Element Is Visible  locator=${Venda na Amazon}    timeout=10s


Entrar no menu "Venda na Amazon"
    Click Element  locator=${Venda na Amazon}


Verificar se aparece a frase "comissão ZERO por até 5 meses"
    Wait Until Page Contains  text=Comissão ZERO por até 5 meses   timeout=10s 
    Wait Until Element Is Visible   locator=${Header_Comissão ZERO por até 5 meses}   timeout=10s    
    

Verificar se o título da página fica "${TITULO}"
    ${TITULO_ATUAL}   Get Title
    # O "Should Contain" não liga se tem espaço sobrando no final do "ATUAL"
    # Ele só quer saber se o que você digitou está lá dentro.
    Should Contain    ${TITULO_ATUAL}    ${TITULO}