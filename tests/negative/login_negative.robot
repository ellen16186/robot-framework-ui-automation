*** Settings ***
Library    SeleniumLibrary    timeout=10
Resource   ../../resources/keywords/base_keywords.robot
Resource   ../../resources/keywords/login_page.robot
Variables  ../../resources/variables/env_loader.py

Suite Setup       Open Browser To Base Url
Suite Teardown    Close All Browsers
Test Teardown     Capture Page Screenshot

*** Test Cases ***
Locked Out User Should See Error
    [Tags]    negative
    Login As    ${LOCKED_USER}    ${SHARED_PASSWORD}
    Login Should Fail With Message    Sorry, this user has been locked out.
    Sleep    5s    # Wait for all images to load
