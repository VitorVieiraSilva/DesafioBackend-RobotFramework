*** Settings ***
Resource    ../resources/consultaCep.resource

*** Test Cases ***
Scenario 1: Consultar CEP válido
    [Tags]  cep
    Realiza consulta por CEP válido
    # Create Session    viacep    ${BASE_URL}
    # ${response}=    Get Request    viacep    /45989479/json/
    # Should Be Equal As Integers    ${response.status_code}    200
    # ${json}=    Evaluate    ${response.json()}    json
    # Should Be Equal    ${json["localidade"]}    Teixeira de Freitas

Scenario 2: Consultar CEP inválido
    [Tags]  cep
    Tenta realizar consulta por CEP inválido
    # Create Session    viacep    ${BASE_URL}
    # ${response}=    Get Request    viacep    /00000000/json/
    # Should Be Equal As Integers    ${response.status_code}    200
    # ${json}=    Evaluate    ${response.json()}    json
    # Dictionary Should Contain Key    ${json}    erro

Scenario 3: Consultar por endereço
    [Tags]  endereco
    Realiza consulta por endereço
    # Create Session    viacep    ${BASE_URL}
    # ${response}=    Get Request    viacep    /SP/Sao Paulo/Avenida/json/
    # Should Be Equal As Integers    ${response.status_code}    200
    # ${json}=    Evaluate    ${response.json()}    json
    # Should Be True    isinstance(${json}, list)
    # Should Be Equal    ${json[0]["localidade"]}    Sao Paulo
