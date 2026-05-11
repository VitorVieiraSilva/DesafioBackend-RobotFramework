*** Settings ***
Library    RequestsLibrary
#Library    Collections

*** Variables ***
${BASE_URL}      https://viacep.com.br/ws
${CEP_VALIDO}    45989479
${CIDADE}        Teixeira de Freitas
${CEP_INVALIDO}  00000000
${UF}            BA
${LOGRADOURO}    Rua Abaeté


*** Keywords ***
Realiza consulta por CEP válido
    ${response}=    metodo busca por cep    ${CEP_VALIDO}
    Should Be Equal As Integers    ${response.status_code}    200
    Should Be Equal    ${response.json()["localidade"]}    ${CIDADE}

Tenta realizar consulta por CEP inválido
    ${response}=   metodo busca por cep    ${CEP_INVALIDO}
    Should Be Equal As Integers    ${response.status_code}    200
    Should Be Equal    ${response.json()["erro"]}    true

Realiza consulta por endereço
    Create Session    viacep    ${BASE_URL}
    ${response}=    Get Request    viacep    /${UF}/${CIDADE}/${LOGRADOURO}/json/
    Should Be Equal As Integers    ${response.status_code}    200
    Should Be True    isinstance(${response.json()}, list)
    Should Be Equal    ${response.json()[0]["localidade"]}    ${CIDADE}

metodo busca por cep
    [Arguments]    ${cep}
    Create Session    viacep    ${BASE_URL}
    ${response}=    Get Request    viacep    /${cep}/json/

    [Return]    ${response}