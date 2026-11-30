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
- resources/common_keywords.robot
- variables/test_variables.robot
- results/
- README.md

## Setup & Execution
1. Install dependencies: pip install robotframework robotframework-seleniumlibrary
2. Run all test suites: python -m robot -d results tests/
