*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/test_variables.robot

*** Keywords ***
Open Swag Labs Browser
    # Run headless (e.g. in CI) with: --variable HEADLESS:True
    IF    ${HEADLESS}
        Open Browser    ${URL}    ${BROWSER}
        ...    options=add_argument("--headless=new");add_argument("--window-size=1920,1080");add_argument("--no-sandbox");add_argument("--incognito");add_argument("--disable-features=PasswordLeakDetection")
    ELSE
        Open Browser    ${URL}    ${BROWSER}
        ...    options=add_argument("--incognito");add_argument("--disable-features=PasswordLeakDetection");add_argument("--disable-save-password-bubble")
        Maximize Browser Window
    END
    Set Selenium Implicit Wait    5s

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text        ${INPUT_USERNAME}    ${username}
    Input Password    ${INPUT_PASSWORD}    ${password}
    Click Button      ${BTN_LOGIN}

Login As Standard User
    Login With Credentials    ${VALID_USER}    ${PASSWORD}
