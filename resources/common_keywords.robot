*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/test_variables.robot

*** Keywords ***
Open Swag Labs Browser
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    5s

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text        ${INPUT_USERNAME}    ${username}
    Input Password    ${INPUT_PASSWORD}    ${password}
    Click Button      ${BTN_LOGIN}

Login As Standard User
    Login With Credentials    ${VALID_USER}    ${PASSWORD}
