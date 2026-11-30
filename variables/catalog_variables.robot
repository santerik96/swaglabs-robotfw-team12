*** Settings ***
Documentation     Variables for catalog sorting, product details and problem_user tests.
...               Locators use stable data-test attributes (see Test Plan, section 11).

*** Variables ***
# --- Users ---
${PROBLEM_USER}              problem_user

# --- Catalog locators ---
${SORT_DROPDOWN}             css:[data-test="product-sort-container"]
${INVENTORY_ITEM}            css:[data-test="inventory-item"]
${ITEM_NAME}                 css:[data-test="inventory-item-name"]
${ITEM_PRICE}                css:[data-test="inventory-item-price"]
${ITEM_IMAGE}                css:img.inventory_item_img

# --- Product details page locators ---
${DETAILS_NAME}              css:[data-test="inventory-item-name"]
${DETAILS_PRICE}             css:[data-test="inventory-item-price"]
${DETAILS_IMAGE}             css:img.inventory_details_img
${BTN_BACK_TO_PRODUCTS}      css:[data-test="back-to-products"]

# --- Sort option values (value attribute of the <option>) ---
${SORT_PRICE_LOW_HIGH}       lohi
${SORT_NAME_Z_A}             za

# --- Test data ---
${EXPECTED_PRODUCT_COUNT}    6
${DETAIL_PRODUCT_NAME}       Sauce Labs Backpack
# Image file name that problem_user receives for every product (the "dog" placeholder)
${PLACEHOLDER_IMAGE_MARK}    sl-404
