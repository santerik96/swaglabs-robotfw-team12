# Swag Labs Automated Testing Project (Robot Framework)

Laurea University of Applied Sciences - Team 12
- Members: Santeri Kukkanen, Petteri Elf, Jani Filman
- Application Under Test: Swag Labs ([https://www.saucedemo.com](https://www.saucedemo.com))

## Test Strategy Summary
- Objective: Automate critical authentication, catalog, and shopping cart workflows using keyword-driven testing.
- Architecture: Separation of test suites (tests/), reusable keywords (resources/), test data/locators (variables/), and execution logs (results/).
- Scope: Positive and negative functional scenarios utilizing stable data-test locators and explicit assertions.

## Project Structure
- tests/login.robot
- tests/catalog.robot (Jani F)
- tests/cart_and_checkout.robot (Petteri E)
- resources/common_keywords.robot
- resources/catalog_keywords.robot (Jani F)
- resources/cart_checkout_keywords.robot (Petteri E)
- variables/test_variables.robot
- variables/catalog_variables.robot (Jani F)
- variables/cart_checkout_variables.robot (Petteri E)
- results/
- README.md

## Setup & Execution
1. Install dependencies: pip install robotframework robotframework-seleniumlibrary
2. Run all test suites: python -m robot -d results tests/

Run only the catalog suite: `python -m robot -d results tests/catalog.robot`
Run headless (e.g. CI): `python -m robot -d results --variable HEADLESS:True tests/catalog.robot`
Run by tag: `python -m robot -d results --include sorting tests/`

## Jani F: Catalog, Product Details and problem_user Tests (tests/catalog.robot)

| Robot test | Test Plan reference | Type | What it verifies |
|---|---|---|---|
| TC-08 Sort Products By Price Low To High | TS-03 / TC-03 (lohi) | Positive | Prices in ascending numeric order (first $7.99, last $49.99) |
| TC-09 Sort Products By Name Z To A | new (sort option `za`) | Positive | Names in reverse alphabetical order |
| TC-10 Product Details Page Matches Catalog Title And Price | new | Positive | Detail page name and price equal the catalog card values |
| TC-11 Broken Product Images Are Detected For problem_user | new, problem_user persona | Negative / special case | All 6 products show the same placeholder image; defect is detected |
| TC-11a Control: standard_user Has No Broken Product Images | control for TC-11 | Positive | Same detection finds no defects for standard_user |


Notes:
- Price sorting is checked as *non-strict* ascending, because two products cost $15.99. The Test Plan says "strictly ascending", which would fail on correct behaviour.
- TC-11 passes when the defect is found. problem_user is expected to be defective, so the test documents the known issue and guards the detection logic.
- Test IDs TC-08..TC-11 continue after the Test Plan's TC-01..TC-07 to avoid clashing with the Robot IDs in login.robot.

## Petteri E: Shopping Cart and Checkout Tests (tests/cart_and_checkout.robot)

| Robot test | Test Plan reference | Type | What it verifies |
|---|---|---|---|
| TC-09 Add Product To Cart And Verify Badge Counter | TS-04 / TC-04 | Positive | Adding a single product updates the cart badge counter to 1 |
| TC-10 Add Multiple Products And Remove One From Cart | new | Positive | Adding two products and removing one updates the badge to 1 |
| TC-11 Checkout Form Required Field Validation | TS-05 / TC-06 | Negative | Submitting checkout form without First Name displays required error banner |
| TC-12 End-To-End Checkout With Tax Calculation | TS-05 / TC-05 | Positive | Full checkout flow, 8% tax calculation ($2.40), total ($32.39), and order confirmation |
