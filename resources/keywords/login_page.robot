*** Settings ***
Resource    base_keywords.robot
Library     SeleniumLibrary
Variables   ../locators/login.yml
Variables   ../variables/env_loader.py

*** Keywords ***
Login As
    [Arguments]    ${username_val}    ${password_val}
    Wait Until Element Is Visible    ${txtUserName}    10s
    Input Text      ${txtUserName}    ${username_val}
    Wait Until Element Is Visible    ${txtPassword}    10s
    Input Text      ${txtPassword}    ${password_val}
    Wait Until Element Is Visible    ${btnLogin}    10s
    Click Element   ${btnLogin}

Login As Expecting Success
    [Arguments]    ${username_val}    ${password_val}
    Login As    ${username_val}    ${password_val}
    Wait Until Page Contains Element    css:.inventory_list    10s

Login Should Fail With Message
    [Arguments]    ${message_substring}
    Wait Until Page Contains Element    ${lblErrorMessage}    10s
    ${msg}=    Get Text    ${lblErrorMessage}
    Should Contain    ${msg}    ${message_substring}
