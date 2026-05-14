*** Settings ***
Documentation     Keywords reutilizáveis para testes de API.
...               Utiliza a RequestsLibrary para interações HTTP RESTful.
Library           RequestsLibrary
Library           Collections


*** Variables ***
${BASE_URL_API}         https://jsonplaceholder.typicode.com
${SESSION_ALIAS}        jsonplaceholder


*** Keywords ***
Criar Sessão Da API
    [Documentation]    Cria uma sessão HTTP persistente para a API JSONPlaceholder.
    Create Session    ${SESSION_ALIAS}    ${BASE_URL_API}    verify=${True}

Realizar GET E Validar Status "${STATUS}"
    [Documentation]    Realiza uma requisição GET e valida o status code.
    [Arguments]    ${endpoint}
    ${response}=    GET On Session    ${SESSION_ALIAS}    ${endpoint}
    Status Should Be    ${STATUS}    ${response}
    RETURN    ${response}

Realizar POST E Validar Status "${STATUS}"
    [Documentation]    Realiza uma requisição POST com body JSON e valida o status code.
    [Arguments]    ${endpoint}    ${body}
    ${response}=    POST On Session    ${SESSION_ALIAS}    ${endpoint}    json=${body}
    Status Should Be    ${STATUS}    ${response}
    RETURN    ${response}

Realizar PUT E Validar Status "${STATUS}"
    [Documentation]    Realiza uma requisição PUT com body JSON e valida o status code.
    [Arguments]    ${endpoint}    ${body}
    ${response}=    PUT On Session    ${SESSION_ALIAS}    ${endpoint}    json=${body}
    Status Should Be    ${STATUS}    ${response}
    RETURN    ${response}

Realizar PATCH E Validar Status "${STATUS}"
    [Documentation]    Realiza uma requisição PATCH com body JSON e valida o status code.
    [Arguments]    ${endpoint}    ${body}
    ${response}=    PATCH On Session    ${SESSION_ALIAS}    ${endpoint}    json=${body}
    Status Should Be    ${STATUS}    ${response}
    RETURN    ${response}

Realizar DELETE E Validar Status "${STATUS}"
    [Documentation]    Realiza uma requisição DELETE e valida o status code.
    [Arguments]    ${endpoint}
    ${response}=    DELETE On Session    ${SESSION_ALIAS}    ${endpoint}
    Status Should Be    ${STATUS}    ${response}
    RETURN    ${response}

Validar Que Response Contém Campo "${CAMPO}"
    [Documentation]    Verifica que o JSON de resposta contém um campo específico.
    [Arguments]    ${response}
    Dictionary Should Contain Key    ${response.json()}    ${CAMPO}

Validar Que Response É Uma Lista Não Vazia
    [Documentation]    Verifica que a resposta é uma lista com pelo menos um elemento.
    [Arguments]    ${response}
    ${length}=    Get Length    ${response.json()}
    Should Be True    ${length} > 0    A resposta deveria conter elementos, mas está vazia
    Log    Resposta contém ${length} elementos
