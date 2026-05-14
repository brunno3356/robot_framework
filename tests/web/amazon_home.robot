*** Settings ***
Documentation     Testes BDD para a Home Page da Amazon.com.br.
...               Valida carregamento da home, navegação no menu e elementos essenciais.
Resource          ../../resources/pages/home_page.robot
Test Setup        Abrir Navegador
Test Teardown     Fechar Navegador
Default Tags      home    smoke


*** Test Cases ***
Cenário 01: Acessar a home page da Amazon com sucesso
    [Documentation]    Verifica que a home page da Amazon carrega com todos os elementos essenciais.
    [Tags]    critical
    Dado que estou na home page da Amazon
    Então a home page deve estar completamente carregada
    E o título da página deve conter "Amazon"

Cenário 02: Verificar que o campo de pesquisa está disponível
    [Documentation]    Valida que o campo de pesquisa está visível e pronto para uso.
    [Tags]    pesquisa
    Dado que estou na home page da Amazon
    Então o campo de pesquisa deve estar visível
    E o botão de pesquisa deve estar visível

Cenário 03: Verificar que o menu principal está visível
    [Documentation]    Valida que a barra de navegação principal está carregada.
    [Tags]    navegacao
    Dado que estou na home page da Amazon
    Então o menu principal deve estar visível
    E o ícone do carrinho deve estar visível

Cenário 04: Navegar para a página "Venda na Amazon"
    [Documentation]    Verifica a navegação para a página de vendedores da Amazon.
    [Tags]    navegacao    vendedor
    Dado que estou na home page da Amazon
    Quando eu clico no menu "Venda na Amazon"
    Então a página de venda na Amazon deve carregar


*** Keywords ***
# === GIVEN (Dado) ===
Dado que estou na home page da Amazon
    Acessar A Home Page Da Amazon

# === WHEN (Quando) ===
Quando eu clico no menu "Venda na Amazon"
    Clicar No Menu Venda Na Amazon

# === THEN (Então) ===
Então a home page deve estar completamente carregada
    Verificar Que A Home Page Carregou Corretamente

Então o campo de pesquisa deve estar visível
    Element Should Be Visible    ${CAMPO_PESQUISA}

Então o menu principal deve estar visível
    Verificar Menu Principal Visível

Então a página de venda na Amazon deve carregar
    A Página De Venda Na Amazon Deve Carregar

# === AND (E) ===
E o título da página deve conter "${TEXTO}"
    Verificar Que O Título Da Página Contém "${TEXTO}"

E o botão de pesquisa deve estar visível
    Element Should Be Visible    ${BOTAO_PESQUISA}

E o ícone do carrinho deve estar visível
    Element Should Be Visible    ${ICONE_CARRINHO}
