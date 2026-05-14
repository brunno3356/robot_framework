*** Settings ***
Documentation     Page Object da página de Carrinho da Amazon.com.br.
...               Contém locators e keywords para interação com o carrinho de compras.
Library           SeleniumLibrary
Resource          common.robot


*** Variables ***
# === LOCATORS DO CARRINHO ===
${ICONE_CARRINHO}                   id=nav-cart
${CONTAGEM_CARRINHO}                id=nav-cart-count
${SUBTOTAL_CARRINHO}                id=sc-subtotal-amount-activecart
${LISTA_ITENS_CARRINHO}             xpath=//div[@data-name='Active Items']
${ITEM_CARRINHO}                    xpath=//div[contains(@class, 'sc-list-item')]
${MENSAGEM_CARRINHO_VAZIO}          xpath=//h2[contains(text(), 'carrinho') or contains(text(), 'vazio')] | //div[contains(@class, 'sc-your-amazon-cart-is-empty')]
${BOTAO_ADICIONAR_CARRINHO}         id=add-to-cart-button
${BOTAO_EXCLUIR_ITEM}               xpath=//input[@value='Excluir'] | //span[contains(text(), 'Excluir')]
${CONFIRMACAO_ADICIONADO}           xpath=//div[@id='attachDisplayAddBase498406'] | //span[contains(text(), 'Adicionado ao carrinho')] | //h1[contains(text(), 'Adicionado')]
${QUANTIDADE_ITEM}                  xpath=//select[@name='quantity']


*** Keywords ***
Acessar O Carrinho
    [Documentation]    Navega para a página do carrinho de compras.
    Wait Until Element Is Visible    ${ICONE_CARRINHO}    timeout=${TIMEOUT_PADRAO}
    Click Element    ${ICONE_CARRINHO}
    Wait Until Element Is Visible    xpath=//h1 | //h2    timeout=${TIMEOUT_PADRAO}

Verificar Que O Carrinho Está Vazio
    [Documentation]    Valida que o carrinho de compras não contém itens.
    ${contagem}=    Get Text    ${CONTAGEM_CARRINHO}
    Should Be Equal As Strings    ${contagem}    0
    Log    Carrinho está vazio (contagem: ${contagem})

Verificar Que O Ícone Do Carrinho Está Visível
    [Documentation]    Verifica que o ícone do carrinho aparece na navbar.
    Element Should Be Visible    ${ICONE_CARRINHO}

Obter Quantidade De Itens No Carrinho
    [Documentation]    Retorna a quantidade de itens exibida no ícone do carrinho.
    ${contagem}=    Get Text    ${CONTAGEM_CARRINHO}
    Log    Itens no carrinho: ${contagem}
    RETURN    ${contagem}

Verificar Contagem Do Carrinho Igual A "${ESPERADO}"
    [Documentation]    Valida que o contador do carrinho exibe o valor esperado.
    ${contagem}=    Get Text    ${CONTAGEM_CARRINHO}
    Should Be Equal As Strings    ${contagem}    ${ESPERADO}

Adicionar Produto Ao Carrinho Da Página Do Produto
    [Documentation]    Clica no botão "Adicionar ao Carrinho" na página de detalhes do produto.
    Wait Until Element Is Visible    ${BOTAO_ADICIONAR_CARRINHO}    timeout=${TIMEOUT_PADRAO}
    Click Element    ${BOTAO_ADICIONAR_CARRINHO}
    Sleep    2s    # Aguarda processamento
