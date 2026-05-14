*** Settings ***
Documentation     Suite de testes de API utilizando Robot Framework + RequestsLibrary.
...               Testa operações CRUD na API pública JSONPlaceholder.
...               Demonstra validação de status code, body, schema e query parameters.
Resource          ../../resources/api/api_resources.robot
Library           Collections
Test Setup        Criar Sessão Da API
Default Tags      api


*** Test Cases ***
# ============================================================
# GET REQUESTS
# ============================================================

Cenário API 01: GET - Buscar lista de posts
    [Documentation]    Verifica que a API retorna uma lista de posts com status 200.
    [Tags]    get    smoke    critical
    Dado que a sessão da API está ativa
    Quando eu faço uma requisição GET para "/posts"
    Então o status code deve ser 200
    E a resposta deve ser uma lista com 100 posts

Cenário API 02: GET - Buscar post específico por ID
    [Documentation]    Verifica que é possível buscar um post pelo ID e os dados estão corretos.
    [Tags]    get    critical
    Dado que a sessão da API está ativa
    Quando eu faço uma requisição GET para "/posts/1"
    Então o status code deve ser 200
    E a resposta deve conter o campo "id" com valor 1
    E a resposta deve conter o campo "title"
    E a resposta deve conter o campo "body"
    E a resposta deve conter o campo "userId"

Cenário API 03: GET - Buscar comentários de um post
    [Documentation]    Verifica a busca de comentários filtrados por postId via query parameter.
    [Tags]    get    query_params
    Dado que a sessão da API está ativa
    Quando eu faço uma requisição GET para "/comments?postId=1"
    Então o status code deve ser 200
    E a resposta deve ser uma lista não vazia
    E todos os comentários devem pertencer ao post 1

Cenário API 04: GET - Buscar usuário específico e validar schema
    [Documentation]    Verifica que o schema do usuário contém todos os campos esperados.
    [Tags]    get    schema
    Dado que a sessão da API está ativa
    Quando eu faço uma requisição GET para "/users/1"
    Então o status code deve ser 200
    E o usuário deve conter os campos obrigatórios

Cenário API 05: GET - Buscar todos os álbuns
    [Documentation]    Verifica que a API retorna a lista completa de álbuns.
    [Tags]    get
    Dado que a sessão da API está ativa
    Quando eu faço uma requisição GET para "/albums"
    Então o status code deve ser 200
    E a resposta deve ser uma lista não vazia

# ============================================================
# POST REQUESTS
# ============================================================

Cenário API 06: POST - Criar um novo post
    [Documentation]    Verifica a criação de um novo post via POST com status 201.
    [Tags]    post    critical
    Dado que a sessão da API está ativa
    Quando eu crio um novo post com título "Teste Robot Framework" e body "Automação de API"
    Então o status code da criação deve ser 201
    E o post criado deve conter o título "Teste Robot Framework"
    E o post criado deve conter um ID

Cenário API 07: POST - Criar post com dados completos
    [Documentation]    Verifica a criação de um post com todos os campos preenchidos.
    [Tags]    post
    Dado que a sessão da API está ativa
    Quando eu crio um post completo
    Então o status code da criação deve ser 201
    E o post criado deve conter userId 1

# ============================================================
# PUT REQUESTS
# ============================================================

Cenário API 08: PUT - Atualizar um post existente
    [Documentation]    Verifica a atualização completa de um post via PUT.
    [Tags]    put    critical
    Dado que a sessão da API está ativa
    Quando eu atualizo o post 1 com título "Post Atualizado" e body "Conteúdo atualizado"
    Então o status code da atualização deve ser 200
    E o post atualizado deve conter o título "Post Atualizado"

# ============================================================
# PATCH REQUESTS
# ============================================================

Cenário API 09: PATCH - Atualizar parcialmente um post
    [Documentation]    Verifica a atualização parcial de um post via PATCH.
    [Tags]    patch
    Dado que a sessão da API está ativa
    Quando eu atualizo parcialmente o post 1 com título "Título Parcial"
    Então o status code da atualização parcial deve ser 200
    E o post atualizado deve conter o título "Título Parcial"

# ============================================================
# DELETE REQUESTS
# ============================================================

Cenário API 10: DELETE - Remover um post
    [Documentation]    Verifica a remoção de um post via DELETE com status 200.
    [Tags]    delete    critical
    Dado que a sessão da API está ativa
    Quando eu removo o post 1
    Então o status code da remoção deve ser 200


*** Keywords ***
# ============================================================
# GIVEN (Dado)
# ============================================================
Dado que a sessão da API está ativa
    [Documentation]    Keyword placeholder - sessão já criada no Test Setup.
    Log    Sessão da API ativa: ${SESSION_ALIAS}

# ============================================================
# WHEN (Quando)
# ============================================================
Quando eu faço uma requisição GET para "${ENDPOINT}"
    ${response}=    GET On Session    ${SESSION_ALIAS}    ${ENDPOINT}
    Set Test Variable    ${RESPONSE}    ${response}

Quando eu crio um novo post com título "${TITULO}" e body "${BODY}"
    &{body}=    Create Dictionary    title=${TITULO}    body=${BODY}    userId=1
    ${response}=    POST On Session    ${SESSION_ALIAS}    /posts    json=${body}
    Set Test Variable    ${RESPONSE}    ${response}

Quando eu crio um post completo
    &{body}=    Create Dictionary
    ...    title=Post Completo via Robot Framework
    ...    body=Este post foi criado automaticamente durante testes de API com Robot Framework
    ...    userId=1
    ${response}=    POST On Session    ${SESSION_ALIAS}    /posts    json=${body}
    Set Test Variable    ${RESPONSE}    ${response}

Quando eu atualizo o post ${ID} com título "${TITULO}" e body "${BODY}"
    &{body}=    Create Dictionary    id=${ID}    title=${TITULO}    body=${BODY}    userId=1
    ${response}=    PUT On Session    ${SESSION_ALIAS}    /posts/${ID}    json=${body}
    Set Test Variable    ${RESPONSE}    ${response}

Quando eu atualizo parcialmente o post ${ID} com título "${TITULO}"
    &{body}=    Create Dictionary    title=${TITULO}
    ${response}=    PATCH On Session    ${SESSION_ALIAS}    /posts/${ID}    json=${body}
    Set Test Variable    ${RESPONSE}    ${response}

Quando eu removo o post ${ID}
    ${response}=    DELETE On Session    ${SESSION_ALIAS}    /posts/${ID}
    Set Test Variable    ${RESPONSE}    ${response}

# ============================================================
# THEN (Então)
# ============================================================
Então o status code deve ser ${STATUS}
    Status Should Be    ${STATUS}    ${RESPONSE}

Então o status code da criação deve ser ${STATUS}
    Status Should Be    ${STATUS}    ${RESPONSE}

Então o status code da atualização deve ser ${STATUS}
    Status Should Be    ${STATUS}    ${RESPONSE}

Então o status code da atualização parcial deve ser ${STATUS}
    Status Should Be    ${STATUS}    ${RESPONSE}

Então o status code da remoção deve ser ${STATUS}
    Status Should Be    ${STATUS}    ${RESPONSE}

# ============================================================
# AND (E)
# ============================================================
E a resposta deve ser uma lista com ${QUANTIDADE} posts
    ${json}=    Set Variable    ${RESPONSE.json()}
    ${length}=    Get Length    ${json}
    Should Be Equal As Integers    ${length}    ${QUANTIDADE}
    Log    Lista contém ${length} posts

E a resposta deve ser uma lista não vazia
    ${json}=    Set Variable    ${RESPONSE.json()}
    ${length}=    Get Length    ${json}
    Should Be True    ${length} > 0
    Log    Lista contém ${length} elementos

E a resposta deve conter o campo "${CAMPO}" com valor ${VALOR}
    ${json}=    Set Variable    ${RESPONSE.json()}
    Dictionary Should Contain Key    ${json}    ${CAMPO}
    Should Be Equal As Integers    ${json}[${CAMPO}]    ${VALOR}

E a resposta deve conter o campo "${CAMPO}"
    ${json}=    Set Variable    ${RESPONSE.json()}
    Dictionary Should Contain Key    ${json}    ${CAMPO}

E todos os comentários devem pertencer ao post ${POST_ID}
    ${json}=    Set Variable    ${RESPONSE.json()}
    FOR    ${comment}    IN    @{json}
        Should Be Equal As Integers    ${comment}[postId]    ${POST_ID}
    END
    Log    Todos os comentários pertencem ao post ${POST_ID}

E o usuário deve conter os campos obrigatórios
    ${json}=    Set Variable    ${RESPONSE.json()}
    Dictionary Should Contain Key    ${json}    id
    Dictionary Should Contain Key    ${json}    name
    Dictionary Should Contain Key    ${json}    username
    Dictionary Should Contain Key    ${json}    email
    Dictionary Should Contain Key    ${json}    address
    Dictionary Should Contain Key    ${json}    phone
    Dictionary Should Contain Key    ${json}    website
    Dictionary Should Contain Key    ${json}    company
    Log    Schema do usuário validado com sucesso

E o post criado deve conter o título "${TITULO}"
    ${json}=    Set Variable    ${RESPONSE.json()}
    Should Be Equal As Strings    ${json}[title]    ${TITULO}

E o post criado deve conter um ID
    ${json}=    Set Variable    ${RESPONSE.json()}
    Dictionary Should Contain Key    ${json}    id
    Log    Post criado com ID: ${json}[id]

E o post criado deve conter userId ${USER_ID}
    ${json}=    Set Variable    ${RESPONSE.json()}
    Should Be Equal As Integers    ${json}[userId]    ${USER_ID}

E o post atualizado deve conter o título "${TITULO}"
    ${json}=    Set Variable    ${RESPONSE.json()}
    Should Be Equal As Strings    ${json}[title]    ${TITULO}
