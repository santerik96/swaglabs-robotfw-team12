*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          https://www.saucedemo.com/
${BROWSER}      chrome
${USER_VALID}   standard_user
${USER_LOCKED}  locked_out_user
${PASSWORD}     secret_sauce

*** Keywords ***
Open Swag Labs
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    5s

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text        css:[data-test="username"]        ${username}
    Input Password    css:[data-test="password"]        ${password}
    Click Button      css:[data-test="login-button"]
