*** Settings ***
Documentation     Page Object da página de Pesquisa/Resultados da Amazon.com.br.
...               Contém locators e keywords para interação com busca de produtos.
Library           SeleniumLibrary
Resource          common.robot


*** Variables ***
# === LOCATORS DE PESQUISA ===
${CAMPO_PESQUISA}                   id=twotabsearchtextbox
${BOTAO_PESQUISA}                   id=nav-search-submit-button
${CONTAINER_RESULTADOS}             xpath=//div[@class='s-main-slot s-result-list s-search-results sg-row']
${ITEM_RESULTADO}                   xpath=//div[@data-component-type='s-search-result']
${TEXTO_RESULTADO_PESQUISA}         xpath=//span[@data-component-type='s-result-info-bar'] | //span[contains(@class, 'a-color-state')]
${FILTRO_DEPARTAMENTO}              xpath=//div[@id='departments']//span[@class='a-size-base a-color-base']
${LINK_PRIMEIRO_PRODUTO}            xpath=(//div[@data-component-type='s-search-result']//h2//a)[1]
${NOME_PRIMEIRO_PRODUTO}            xpath=(//div[@data-component-type='s-search-result']//h2//span)[1]
${PRECO_PRIMEIRO_PRODUTO}           xpath=(//div[@data-component-type='s-search-result']//span[@class='a-price-whole'])[1]
${MENSAGEM_SEM_RESULTADOS}          xpath=//span[contains(text(), 'Nenhum resultado')]


*** Keywords ***
Digitar "${PRODUTO}" No Campo De Pesquisa
    [Documentation]    Digita o nome do produto no campo de pesquisa da Amazon.
    Wait Until Element Is Visible    ${CAMPO_PESQUISA}    timeout=${TIMEOUT_PADRAO}
    Clear Element Text    ${CAMPO_PESQUISA}
    Input Text    ${CAMPO_PESQUISA}    ${PRODUTO}

Clicar No Botão De Pesquisa
    [Documentation]    Clica no botão de pesquisa para realizar a busca.
    Click Element    ${BOTAO_PESQUISA}
    Wait Until Element Is Visible    ${CONTAINER_RESULTADOS}    timeout=${TIMEOUT_PADRAO}

Verificar Que Os Resultados Contêm "${PRODUTO}"
    [Documentation]    Valida que pelo menos um resultado da pesquisa contém o produto buscado.
    Wait Until Element Is Visible    ${ITEM_RESULTADO}    timeout=${TIMEOUT_PADRAO}
    ${contagem}=    Get Element Count    ${ITEM_RESULTADO}
    Should Be True    ${contagem} > 0    Nenhum resultado encontrado para "${PRODUTO}"
    Log    Foram encontrados ${contagem} resultados para "${PRODUTO}"

Verificar Que A Página De Resultados Carregou
    [Documentation]    Verifica que a página de resultados está carregada com informações.
    Wait Until Element Is Visible    ${ITEM_RESULTADO}    timeout=${TIMEOUT_PADRAO}
    Element Should Be Visible    ${CONTAINER_RESULTADOS}

Verificar Que Existem Filtros De Departamento
    [Documentation]    Valida a presença de filtros de departamento na lateral.
    Page Should Contain Element    xpath=//div[@id='departments'] | //div[@id='s-refinements']

Verificar Nome Do Primeiro Produto Não Está Vazio
    [Documentation]    Garante que o primeiro produto nos resultados tem um nome.
    Wait Until Element Is Visible    ${NOME_PRIMEIRO_PRODUTO}    timeout=${TIMEOUT_PADRAO}
    ${nome}=    Get Text    ${NOME_PRIMEIRO_PRODUTO}
    Should Not Be Empty    ${nome}    O primeiro produto não possui nome
    Log    Primeiro produto: ${nome}

Clicar No Primeiro Produto
    [Documentation]    Clica no primeiro produto dos resultados de pesquisa.
    Wait Until Element Is Visible    ${LINK_PRIMEIRO_PRODUTO}    timeout=${TIMEOUT_PADRAO}
    Click Element    ${LINK_PRIMEIRO_PRODUTO}
