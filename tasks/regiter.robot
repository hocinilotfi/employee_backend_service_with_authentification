
*** Settings ***
Library    ../libs/read_write_csv.py
Library    FakerLibrary
Library    RequestsLibrary

*** Tasks ***
Generate and Save User Cridentials and Register
    [Documentation]    Generer un username et un password et sauvegarder en csv
    ${fake_username}    FakerLibrary.Email
    ${fake_password}    FakerLibrary.Password
    &{body}    Create Dictionary
    ...    username=${fake_username} 
    ...    password1=${fake_password}
    ...    password2=${fake_password}
    
    ${response}    POST    http://192.168.1.94:8002/register    json=${body}
    Status Should Be    200
    Write User Cridentials    data/cridentials.csv    ${fake_username}    ${fake_password} 