*** Settings ***
Resource          resources/login.resource
Test Setup        Open Login Page
Test Teardown     Close Browser

*** Test Cases ***
Valid User Sees Products Page
    Login As    standard_user    secret_sauce
    Products Page Should Be Open

Locked User Sees Error
    Login As    locked_out_user    secret_sauce
    Login Error Should Contain    locked out

Invalid Logins Show Errors
    [Template]    Invalid Login Should Show
    ${EMPTY}         secret_sauce    Username is required
    standard_user    ${EMPTY}        Password is required
    wrong_user       wrong_pass      do not match

*** Keywords ***
Invalid Login Should Show
    [Arguments]    ${user}    ${pass}    ${message}
    Login As    ${user}    ${pass}
    Login Error Should Contain    ${message}
    Reload