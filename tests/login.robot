*** Settings ***
Resource          ../resources/common_keywords.robot
Test Setup        Open Swag Labs Browser
Test Teardown     Close Browser

*** Test Cases ***
TC-01 Positive: Successful Login With Standard User
    [Documentation]    Verify valid credentials navigate to the inventory catalog
    [Tags]    positive    smoke
    Login With Credentials    ${VALID_USER}    ${PASSWORD}
    Location Should Contain    inventory.html
    Element Should Be Visible    ${INVENTORY_LIST}

TC-02 Negative: Error Displayed For Locked Out User
    [Documentation]    Verify locked account displays appropriate error banner
    [Tags]    negative    regression
    Login With Credentials    ${LOCKED_USER}    ${PASSWORD}
    Element Should Be Visible    ${ERROR_BANNER}
    Element Text Should Be    ${ERROR_BANNER}    ${LOCKED_ERROR_MSG}

TC-03 Negative: Empty Credentials Show Required Error
    [Documentation]    Verify submitting empty login form shows username error
    [Tags]    negative
    Login With Credentials    ${EMPTY}    ${EMPTY}
    Element Should Be Visible    ${ERROR_BANNER}
    Element Should Contain    ${ERROR_BANNER}    Username is required

TC-04 Positive: Logout Via Sidebar Menu
    [Documentation]    Verify user can log out from the burger menu
    [Tags]    positive    menu
    Login As Standard User
    Click Button    css:#react-burger-menu-btn
    Wait Until Element Is Visible    css:#logout_sidebar_link
    Click Link    css:#logout_sidebar_link
    Element Should Be Visible    ${BTN_LOGIN}
