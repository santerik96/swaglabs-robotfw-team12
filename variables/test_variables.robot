*** Variables ***
\${URL}                  https://www.saucedemo.com/
\${BROWSER}              chrome

# Credentials (Test Data)
\${VALID_USER}           standard_user
${LOCKED_USER}          locked_out_user${PASSWORD}             secret_sauce

# Expected Messages & Values (Test Data)
${LOCKED_ERROR_MSG}     Epic sadface: Sorry, this user has been locked out.${EXPECTED_CART_COUNT}  1

# Locators
\${INPUT_USERNAME}       css:[data-test="username"]
\${INPUT_PASSWORD}       css:[data-test="password"]
\${BTN_LOGIN}            css:[data-test="login-button"]
\${ERROR_BANNER}         css:[data-test="error"]
${INVENTORY_LIST}       css:.inventory_list${BTN_ADD_BACKPACK}     css:[data-test="add-to-cart-sauce-labs-backpack"]
\${BTN_REMOVE_BACKPACK}  css:[data-test="remove-sauce-labs-backpack"]
\${LINK_CART}            css:[data-test="shopping-cart-link"]
\${CART_BADGE}           css:.shopping_cart_badge
