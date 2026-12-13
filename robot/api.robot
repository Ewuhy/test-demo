*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE}    https://jsonplaceholder.typicode.com

*** Test Cases ***
Get Post Returns Expected Fields
    ${resp}=    GET    ${BASE}/posts/1    expected_status=200
    Should Be Equal As Integers    ${resp.json()}[id]    1
    Dictionary Should Contain Key    ${resp.json()}    title

Create Post Returns 201
    &{body}=    Create Dictionary    title=Test    body=Hello    userId=1
    ${resp}=    POST    ${BASE}/posts    json=${body}    expected_status=201