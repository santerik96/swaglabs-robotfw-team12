*** Settings ***
Documentation     Catalog sorting, product details and problem_user image tests.
...               Test cases TC-05 ... TC-08 (see README for mapping to the Test Plan).
Resource          ../resources/catalog_keywords.robot
Test Setup        Open Swag Labs Browser
Test Teardown     Close All Browsers

*** Test Cases ***
TC-05 Positive: Sort Products By Price Low To High
    [Documentation]    Test Plan TS-03 / TC-03. Sorting by "Price (low to high)" lists the prices
    ...                in ascending numeric order. Non-strict: two products cost $15.99.
    [Tags]    positive    catalog    sorting    regression
    Login And Wait For Catalog    ${VALID_USER}
    Sort Catalog By    ${SORT_PRICE_LOW_HIGH}
    ${prices}=    Get Product Prices
    Length Should Be    ${prices}    ${EXPECTED_PRODUCT_COUNT}
    Prices Should Be In Ascending Order    ${prices}
    # Cheapest and most expensive item are at the expected ends of the list
    Should Be Equal As Numbers    ${prices}[0]     7.99
    Should Be Equal As Numbers    ${prices}[-1]    49.99

TC-06 Positive: Sort Products By Name Z To A
    [Documentation]    Sorting by "Name (Z to A)" lists the product names in reverse alphabetical order.
    [Tags]    positive    catalog    sorting    regression
    Login And Wait For Catalog    ${VALID_USER}
    Sort Catalog By    ${SORT_NAME_Z_A}
    ${names}=    Get Product Names
    Length Should Be    ${names}    ${EXPECTED_PRODUCT_COUNT}
    Names Should Be In Descending Order    ${names}
    Should Be Equal    ${names}[0]     Test.allTheThings() T-Shirt (Red)
    Should Be Equal    ${names}[-1]    Sauce Labs Backpack

TC-07 Positive: Product Details Page Matches Catalog Title And Price
    [Documentation]    Opening a single product shows the same name and price as the catalog card.
    [Tags]    positive    catalog    product-details    regression
    Login And Wait For Catalog    ${VALID_USER}
    ${name_locator}=     Get Catalog Product Locator    ${DETAIL_PRODUCT_NAME}    inventory-item-name
    ${price_locator}=    Get Catalog Product Locator    ${DETAIL_PRODUCT_NAME}    inventory-item-price
    ${catalog_name}=     Get Text    ${name_locator}
    ${catalog_price}=    Get Text    ${price_locator}
    Open Product Details From Catalog    ${DETAIL_PRODUCT_NAME}
    Wait Until Element Is Visible    ${DETAILS_NAME}
    Element Text Should Be    ${DETAILS_NAME}     ${catalog_name}
    Element Text Should Be    ${DETAILS_PRICE}    ${catalog_price}
    Element Should Be Visible    ${BTN_BACK_TO_PRODUCTS}

TC-08 Negative: Broken Product Images Are Detected For problem_user
    [Documentation]    Special case. problem_user is a deliberately glitchy persona: every product
    ...                shows the same placeholder image instead of its own picture. The test
    ...                PASSES when this defect is detected (all products are flagged), and acts as a
    ...                regression guard for the detection logic. Control case: TC-08a.
    [Tags]    negative    problem-user    images    known-issue
    Login And Wait For Catalog    ${PROBLEM_USER}
    Catalog Should Show Expected Number Of Products
    ${broken}=    Get Broken Product Images
    Log Many    @{broken}
    Should Not Be Empty    ${broken}    msg=No broken product images detected for problem_user
    Length Should Be    ${broken}    ${EXPECTED_PRODUCT_COUNT}
    ${sources}=    Get Product Image Sources
    ${unique}=     Evaluate    len(set($sources))
    Should Be Equal As Integers    ${unique}    1
    ...    msg=Expected all problem_user products to share one placeholder image

TC-08a Control: standard_user Has No Broken Product Images
    [Documentation]    Control for TC-08: the same detection finds no defects for standard_user and
    ...                every product has its own image. Proves TC-08 does not give false positives.
    [Tags]    positive    images    regression
    Login And Wait For Catalog    ${VALID_USER}
    Catalog Should Show Expected Number Of Products
    ${broken}=    Get Broken Product Images
    Should Be Empty    ${broken}    msg=Broken images for standard_user: ${broken}
    ${sources}=    Get Product Image Sources
    ${unique}=     Evaluate    len(set($sources))
    Should Be Equal As Integers    ${unique}    ${EXPECTED_PRODUCT_COUNT}
