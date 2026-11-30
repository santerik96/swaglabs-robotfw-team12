*** Settings ***
Documentation   Automated test cases for shopping cart and checkout workflow (TC-09 to TC-12).
Library         SeleniumLibrary
Library         String
Resource        ../resources/cart_checkout_keywords.robot

Test Setup      Open Browser And Login As Standard User
Test Teardown   Close Browser

*** Test Cases ***
TC-09 Positive: Add Product To Cart And Verify Badge Counter
    [Documentation]    Verify adding a single product updates the shopping cart badge counter to 1.
    [Tags]             positive    cart    smoke
    Click Button    ${ADD_BACKPACK_BTN}
    Element Text Should Be    ${CART_BADGE}    1

TC-10 Positive: Add Multiple Products And Remove One From Cart
    [Documentation]    Verify adding two products and removing one from the cart updates the badge to 1.
    [Tags]             positive    cart    regression
    Click Button    ${ADD_BACKPACK_BTN}
    Click Button    ${ADD_BIKE_LIGHT_BTN}
    Element Text Should Be    ${CART_BADGE}    2
    Navigate To Shopping Cart
    Click Button    ${REMOVE_BACKPACK_BTN}
    Element Text Should Be    ${CART_BADGE}    1

TC-11 Negative: Checkout Form Required Field Validation
    [Documentation]    Verify submitting the checkout form without a First Name displays the required error banner.
    [Tags]             negative    checkout    regression
    Click Button    ${ADD_BACKPACK_BTN}
    Navigate To Shopping Cart
    Click Button    ${CHECKOUT_BTN}
    Fill Checkout Information And Continue    ${EMPTY}    ${LAST_NAME}    ${POSTAL_CODE}
    Wait Until Element Is Visible    ${ERROR_BANNER}
    Element Should Contain    ${ERROR_BANNER}    Error: First Name is required

TC-12 Positive: End-To-End Checkout With Tax Calculation
    [Documentation]    Verify full purchase flow, 8% tax calculation, total amount, and order confirmation.
    [Tags]             positive    checkout    smoke    regression
    Click Button    ${ADD_BACKPACK_BTN}
    Navigate To Shopping Cart
    Click Button    ${CHECKOUT_BTN}
    Fill Checkout Information And Continue    ${FIRST_NAME}    ${LAST_NAME}    ${POSTAL_CODE}
    Wait Until Element Is Visible    ${SUBTOTAL_LABEL}

    # Calculation
    ${subtotal_txt}=    Get Text    ${SUBTOTAL_LABEL}
    ${tax_txt}=         Get Text    ${TAX_LABEL}
    ${total_txt}=       Get Text    ${TOTAL_LABEL}

    ${subtotal}=        Remove String    ${subtotal_txt}    Item total: $
    ${tax}=             Remove String    ${tax_txt}         Tax: $
    ${total}=           Remove String    ${total_txt}       Total: $

    ${calculated_tax}=      Evaluate    round(float(${subtotal}) * 0.08, 2)
    ${calculated_total}=    Evaluate    round(float(${subtotal}) + ${calculated_tax}, 2)

    Should Be Equal As Numbers    ${tax}      ${calculated_tax}
    Should Be Equal As Numbers    ${total}    ${calculated_total}

    Click Button    ${FINISH_BTN}
    Wait Until Element Is Visible    ${COMPLETE_HEADER}
    Element Text Should Be    ${COMPLETE_HEADER}    Thank you for your order!
