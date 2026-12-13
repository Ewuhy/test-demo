*** Settings ***
Library    Browser

*** Variables ***
${URL}         https://www.saucedemo.com/
${USERNAME}    [data-test="username"]
${PASSWORD}    [data-test="password"]
${LOGIN_BTN}   [data-test="login-button"]
${ERROR}       [data-test="error"]
${TITLE}       [data-test="title"]

*** Keywords ***
Open Login Page
    New Browser    chromium    headless=True
    New Page       ${URL}

Login As
    [Arguments]    ${user}    ${pass}
    Fill Text      ${USERNAME}    ${user}
    Fill Text      ${PASSWORD}    ${pass}
    Click          ${LOGIN_BTN}

Products Page Should Be Open
    Get Text    ${TITLE}    ==    Products

Login Error Should Contain
    [Arguments]    ${text}
    Get Text    ${ERROR}    *=    ${text}