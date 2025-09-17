*** Settings ***
Library    SeleniumLibrary
Library    ../../libs/browser.py
Variables  ../variables/env_loader.py

*** Keywords ***
Open Browser To Base Url
    Open Configured Browser    ${BASE_URL}
    Set Selenium Timeout    ${DEFAULT_TIMEOUT}
