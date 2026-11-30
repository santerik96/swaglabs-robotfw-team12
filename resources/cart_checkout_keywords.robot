*** Settings ***
Documentation    Keywords for shopping cart and checkout workflow tests.
Library          SeleniumLibrary
Resource         common_keywords.robot
Resource         ../variables/cart_checkout_variables.robot

*** Keywords ***
Open Browser And Login As Standard User
    Open Swag Labs Browser
    Login As Standard User
    Wait Until Element Is Visible    ${CART_LINK}

Navigate To Shopping Cart
    Click Element    ${CART_LINK}
    Wait Until Element Is Visible    ${CHECKOUT_BTN}

Fill Checkout Information And Continue
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Wait Until Element Is Visible    ${FIRST_NAME_INPUT}
    Input Text      ${FIRST_NAME_INPUT}     ${first_name}
    Input Text      ${LAST_NAME_INPUT}      ${last_name}
    Input Text      ${POSTAL_CODE_INPUT}    ${postal_code}
    Click Button    ${CONTINUE_BTN}
