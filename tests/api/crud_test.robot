*** Settings ***
Library    ../../libs/read_write_csv.py
Library    RequestsLibrary
Library    Collections
Resource    ../../resources/env1.resource
Suite Setup    Do Authentification

*** Test Cases ***
Get all employees
    ${header}    Create Dictionary    
    ...    Content-Type=application/json
    ...    Authorization=Bearer ${token}
    ${response}    GET   ${url}/employees    headers=${header}
    Status Should Be    200


*** Keywords ***
Do Authentification
    ${cridentials}    Read User Cridentials    data/cridentials.csv
    &{body}    Create Dictionary
    ...    username=${cridentials}[0]
    ...    password=${cridentials}[1]
    
    ${response}    POST    http://192.168.1.94:8002/login    json=${body}
    Status Should Be    200
    Set Suite Variable    ${token}      ${response.json()}[access_token]
    # Log    +++++++ Reponse-recue:${response.json()}[access_token]
    # Log    Mes Cridentials:${cridentials} 