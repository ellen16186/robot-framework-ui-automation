*** Settings ***
Library    SeleniumLibrary    timeout=10
Resource   ../../resources/keywords/base_keywords.robot
Resource   ../../resources/keywords/login_page.robot
Resource   ../../resources/keywords/inventory_page.robot
Variables  ../../resources/variables/env_loader.py
Variables  ../../resources/locators/inventory.yml

Suite Setup       Open Browser To Base Url
Suite Teardown    Close All Browsers
Test Teardown     Capture Page Screenshot

*** Test Cases ***
E2E Checkout As Standard User
    [Tags]    e2e    smoke
    Login As    ${STANDARD_USER}    ${SHARED_PASSWORD}
    Wait Until Page Contains Element    ${inventory_list}    10s
    Sort Products By    Name (A to Z)
    Assert Product Count Is    6
    ${price}=    Get Product Price From Grid    Sauce Labs Backpack
    Log    Price: ${price}
    Should Start With    ${price}    $
    Add Product To Cart    Sauce Labs Backpack
    Go To Cart
    Cart Should Contain    Sauce Labs Backpack
    Proceed To Checkout
    Fill Checkout Info    John    Doe    10000
    Continue To Overview
    Finish Checkout
    Thank You Page Should Be Visible
