*** Settings ***
Documentation     Automated API test script for reqres.in
Library           RequestsLibrary
Library           Collections
Suite Setup       Disable SSL Warnings

*** Variables ***
${BASE_URL}       https://reqres.in
${API_KEY}        free_user_3GCsClhEqLEIQUpvxGopGUPuO8k

*** Keywords ***
Disable SSL Warnings
    Evaluate    urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)    urllib3
    
*** Test Cases ***
Test Get User Profile Success
    [Documentation]    Verify API returns 200 and correct user data for an existing user[cite: 67].
    ${headers}=    Create Dictionary    x-api-key=${API_KEY}

    Create Session    reqres    ${BASE_URL}    headers=${headers}    verify=${False}
    ${response}=      GET On Session    reqres    /api/users/12    expected_status=200
    Status Should Be    200    ${response}
    ${data}=          Set Variable    ${response.json()}[data]
    Should Be Equal As Integers    ${data}[id]            12
    Should Be Equal As Strings     ${data}[email]         rachel.howell@reqres.in
    Should Be Equal As Strings     ${data}[first_name]    Rachel
    Should Be Equal As Strings     ${data}[last_name]     Howell
    Should Be Equal As Strings     ${data}[avatar]        https://reqres.in/img/faces/12-image.jpg

Test Get User Profile Not Found
    [Documentation]    Verify API returns 404 and empty body for a non-existing user[cite: 67].
        ${headers}=    Create Dictionary    x-api-key=${API_KEY}

    Create Session    reqres    ${BASE_URL}    headers=${headers}    verify=${False}
    ${response}=      GET On Session    reqres    /api/users/1234    expected_status=404
    Status Should Be    404    ${response}
    Should Be Empty    ${response.json()}
