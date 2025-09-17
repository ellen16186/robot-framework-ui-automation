*** Settings ***
Library    SeleniumLibrary
Library    ../../libs/visual_diff/diff.py
Resource   ../../resources/keywords/base_keywords.robot
Resource   ../../resources/keywords/login_page.robot
Variables  ../../resources/variables/env_loader.py
Variables  ../../resources/locators/inventory.yml

Suite Setup       Open Browser To Base Url
Suite Teardown    Close All Browsers

*** Test Cases ***
Inventory Grid Should Match Baseline
    [Tags]    visual
    Set Window Size    1920    1080
    Login As    ${STANDARD_USER}    ${SHARED_PASSWORD}
    Wait Until Page Contains Element    ${inventory_list}    10s
    Wait Until Element Is Visible    css=.inventory_item_img    10s
    Page Should Be Stable
    Sleep    5s
    Capture Page Screenshot    ${EXECDIR}/snapshots/inventory_current.png
    Compare Screenshot With Baseline    ${EXECDIR}/snapshots/inventory_current.png    ${EXECDIR}/snapshots/baseline/inventory.png    0.03

*** Keywords ***
Page Should Be Stable
    # Ensure all product items are loaded
    ${count}=    Get Element Count    css=.inventory_item
    Should Be True    ${count} >= 6    # Saucedemo has 6 products
    # Ensure images are loaded (check visibility instead of count)
    Wait Until Element Is Visible    css=.inventory_item_img    10s
