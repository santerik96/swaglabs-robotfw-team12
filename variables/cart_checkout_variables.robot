*** Settings ***
Documentation    Variables for shopping cart and checkout workflow tests.

*** Variables ***
# Inventory & Cart Selectors
${ADD_BACKPACK_BTN}     css:[data-test="add-to-cart-sauce-labs-backpack"]
${ADD_BIKE_LIGHT_BTN}   css:[data-test="add-to-cart-sauce-labs-bike-light"]
${CART_BADGE}           css:[data-test="shopping-cart-badge"]
${CART_LINK}            css:[data-test="shopping-cart-link"]
${REMOVE_BACKPACK_BTN}  css:[data-test="remove-sauce-labs-backpack"]

# Checkout Selectors
${CHECKOUT_BTN}         css:[data-test="checkout"]
${FIRST_NAME_INPUT}     css:[data-test="firstName"]
${LAST_NAME_INPUT}      css:[data-test="lastName"]
${POSTAL_CODE_INPUT}    css:[data-test="postalCode"]
${CONTINUE_BTN}         css:[data-test="continue"]
${SUBTOTAL_LABEL}       css:[data-test="subtotal-label"]
${TAX_LABEL}            css:[data-test="tax-label"]
${TOTAL_LABEL}          css:[data-test="total-label"]
${FINISH_BTN}           css:[data-test="finish"]
${COMPLETE_HEADER}      css:[data-test="complete-header"]

# Checkout Test Data
${FIRST_NAME}           Test
${LAST_NAME}            User
${POSTAL_CODE}          12345
