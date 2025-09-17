*** Settings ***
Resource    base_keywords.robot
Library     SeleniumLibrary
Library     String
Variables   ../locators/inventory.yml
Variables   ../variables/env_loader.py

*** Keywords ***
Locator For Add Button
    [Arguments]    ${product_name}
    ${raw}=        Set Variable    ${add_to_cart_button}
    ${locator}=    Replace String  ${raw}    {product_name}    ${product_name}
    RETURN         ${locator}

Locator For Product Title
    [Arguments]    ${product_name}
    ${raw}=        Set Variable    ${product_title_equals}
    ${locator}=    Replace String  ${raw}    {product_name}    ${product_name}
    RETURN         ${locator}

Add Product To Cart
    [Arguments]    ${product_name}
    ${btn}=        Locator For Add Button    ${product_name}
    Wait Until Element Is Visible    ${btn}    10s
    Click Element                     ${btn}

Go To Cart
    Click Element                     ${cart_link}
    Wait Until Page Contains Element  ${checkout_button}    10s

Cart Should Contain
    [Arguments]    ${product_name}
    ${locator}=    Set Variable    xpath=//div[@class='cart_item']//div[text()='${product_name}']
    Wait Until Element Is Visible    ${locator}    10s

Proceed To Checkout
    Click Element                     ${checkout_button}
    Wait Until Page Contains Element  ${first_name}    10s

Fill Checkout Info
    [Arguments]    ${first}    ${last}    ${zip}
    Input Text    ${first_name}    ${first}
    Input Text    ${last_name}     ${last}
    Input Text    ${postal_code}   ${zip}

Page Should Be Stable
    # Ensure all product items are loaded
    ${count}=    Get Element Count    css=.inventory_item
    Should Be True    ${count} >= 6    # Saucedemo has 6 products
    # Ensure images are loaded (check visibility instead of count)
    Wait Until Element Is Visible    css=.inventory_item_img    10s

Continue To Overview
    Submit Form    # Submit the checkout form
    Sleep    2s
    Wait Until Element Is Visible    ${finish_button}    15s

Finish Checkout
    Execute JavaScript    document.getElementById('finish').click()
    Sleep    3s
    Wait Until Location Contains    checkout-complete    10s

Thank You Page Should Be Visible
    Wait Until Element Is Visible    ${thank_you_header}    15s

Sort Products By
    [Arguments]    ${option}
    Select From List By Label    ${sort_dropdown}    ${option}

Assert Product Count Is
    [Arguments]    ${expected}
    ${count}=      Get Element Count    ${product_card}
    Should Be Equal As Integers    ${count}    ${expected}

Get Product Price From Grid
    [Arguments]    ${product_name}
    # Find the inventory item containing the product name, then get its price
    ${price_el}=   Set Variable    xpath=//div[contains(@data-test,'inventory-item') and .//div[text()='${product_name}']]//div[@data-test='inventory-item-price']
    Wait Until Element Is Visible    ${price_el}    5s
    ${txt}=        Get Text        ${price_el}
    RETURN         ${txt}
