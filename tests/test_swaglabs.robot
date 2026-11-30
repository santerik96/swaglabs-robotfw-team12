*** Settings ***
Resource          ../resources/common.resource
Test Setup        Open Swag Labs
Test Teardown     Close Browser

*** Test Cases ***
TC-01: Successful Login With Standard User
    [Documentation]    Verify valid credentials navigate to inventory
    Login With Credentials    ${USER_VALID}    ${PASSWORD}
    Location Should Contain    inventory.html
    Element Should Be Visible    css:.inventory_list

TC-02: Error Displayed For Locked Out User
    [Documentation]    Verify appropriate banner for locked account
    Login With Credentials    ${USER_LOCKED}    ${PASSWORD}
    Element Text Should Be    css:[data-test="error"]    Epic sadface: Sorry, this user has been locked out.

TC-03: Add Product To Cart And Verify Badge
    [Documentation]    Verify cart counter increments when adding an item
    Login With Credentials    ${USER_VALID}    ${PASSWORD}
    Click Button    css:[data-test="add-to-cart-sauce-labs-backpack"]
    Element Text Should Be    css:.shopping_cart_badge    1

TC-04: Remove Item From Cart
    [Documentation]    Verify removing an item decrements the cart
    Login With Credentials    ${USER_VALID}    ${PASSWORD}
    Click Button    css:[data-test="add-to-cart-sauce-labs-backpack"]
    Click Link      css:[data-test="shopping-cart-link"]
    Location Should Contain    cart.html
    Click Button    css:[data-test="remove-sauce-labs-backpack"]
    Page Should Not Contain Element    css:.shopping_cart_badge
