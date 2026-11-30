*** Settings ***
Documentation     Keywords for catalog sorting, product details and image checks.
Library           Collections
Library           String
Resource          common_keywords.robot
Resource          ../variables/catalog_variables.robot

*** Keywords ***
Login And Wait For Catalog
    [Documentation]    Logs in with the given user and waits until the catalog is shown.
    [Arguments]    ${username}    ${password}=${PASSWORD}
    Login With Credentials    ${username}    ${password}
    Wait Until Location Contains    inventory.html
    Wait Until Element Is Visible    ${INVENTORY_LIST}

Sort Catalog By
    [Documentation]    Selects a sort option (az, za, lohi, hilo) from the dropdown.
    [Arguments]    ${option_value}
    Select From List By Value    ${SORT_DROPDOWN}    ${option_value}
    List Selection Should Be     ${SORT_DROPDOWN}    ${option_value}

Get Product Names
    [Documentation]    Returns the product names in the order shown on the page.
    ${elements}=    Get WebElements    ${ITEM_NAME}
    ${names}=       Create List
    FOR    ${element}    IN    @{elements}
        ${text}=    Get Text    ${element}
        Append To List    ${names}    ${text}
    END
    RETURN    ${names}

Get Product Prices
    [Documentation]    Returns the displayed prices as numbers (e.g. "$29.99" -> 29.99) in page order.
    ${elements}=    Get WebElements    ${ITEM_PRICE}
    ${prices}=      Create List
    FOR    ${element}    IN    @{elements}
        ${text}=      Get Text    ${element}
        ${number}=    Convert Price To Number    ${text}
        Append To List    ${prices}    ${number}
    END
    RETURN    ${prices}

Convert Price To Number
    [Arguments]    ${price_text}
    ${clean}=     Replace String    ${price_text}    $    ${EMPTY}
    ${number}=    Convert To Number    ${clean.strip()}
    RETURN    ${number}

Prices Should Be In Ascending Order
    [Documentation]    Non-strict ascending check. The catalog contains two items priced $15.99,
    ...                so equal neighbours must be allowed.
    [Arguments]    ${prices}
    ${expected}=    Evaluate    sorted($prices)
    Lists Should Be Equal    ${prices}    ${expected}
    ...    msg=Prices are not in ascending order: ${prices}

Names Should Be In Descending Order
    [Documentation]    Checks Z-A order. Uses Python's code-point ordering, which matches the
    ...                application's JavaScript sort for the standard product names.
    [Arguments]    ${names}
    ${expected}=    Evaluate    sorted($names, reverse=True)
    Lists Should Be Equal    ${names}    ${expected}
    ...    msg=Names are not in Z-A order: ${names}

Catalog Should Show Expected Number Of Products
    ${count}=    Get Element Count    ${INVENTORY_ITEM}
    Should Be Equal As Integers    ${count}    ${EXPECTED_PRODUCT_COUNT}

Get Catalog Product Locator
    [Documentation]    Builds an XPath to a field of the product card with the given name.
    [Arguments]    ${product_name}    ${data_test}
    RETURN    xpath://div[@data-test="inventory-item"][.//div[@data-test="inventory-item-name"][normalize-space()="${product_name}"]]//*[@data-test="${data_test}"]

Open Product Details From Catalog
    [Documentation]    Clicks the product title link in the catalog.
    [Arguments]    ${product_name}
    Click Element    xpath://a[.//div[@data-test="inventory-item-name"][normalize-space()="${product_name}"]]
    Wait Until Location Contains    inventory-item.html?id=

Get Product Image Sources
    [Documentation]    Returns the src attribute of every product image in the catalog.
    ${elements}=    Get WebElements    ${ITEM_IMAGE}
    ${sources}=     Create List
    FOR    ${element}    IN    @{elements}
        ${src}=    Get Element Attribute    ${element}    src
        Append To List    ${sources}    ${src}
    END
    RETURN    ${sources}

Get Broken Product Images
    [Documentation]    Returns the products whose image is defective. An image counts as broken when
    ...                it is the placeholder image, fails to load (naturalWidth = 0) or has no src.
    ...                Returns a list of "<product name> -> <src>" strings.
    ${images}=    Get WebElements    ${ITEM_IMAGE}
    ${broken}=    Create List
    FOR    ${image}    IN    @{images}
        ${alt}=       Get Element Attribute    ${image}    alt
        ${src}=       Get Element Attribute    ${image}    src
        ${width}=     Execute Javascript    return arguments[0].naturalWidth;    ARGUMENTS    ${image}
        ${is_placeholder}=    Evaluate    $PLACEHOLDER_IMAGE_MARK in ($src or '')
        ${not_loaded}=        Evaluate    int($width or 0) == 0
        ${no_src}=            Evaluate    not $src
        IF    ${is_placeholder} or ${not_loaded} or ${no_src}
            Append To List    ${broken}    ${alt} -> ${src}
        END
    END
    RETURN    ${broken}
