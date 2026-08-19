*** Settings ***
Documentation     A practical backend API test suite using RequestsLibrary.
Library           RequestsLibrary
Library           Collections

*** Variables ***
${BASE_URL}       https://reqres.in

*** Test Cases ***
Verify Fetching User Profile Data via API
    Create Base Session
    Send Get Request For User Two
    Assert HTTP Success Status Code
    Assert Specific User Data Fields

*** Keywords ***
Create Base Session
    # Fix: Create a dictionary to spoof a real web browser user agent
    &{headers}=    Create Dictionary    User-Agent=Mozilla/5.0 (Windows NT 10.0; Win64; x64)
    Create Session    reqres_session    ${BASE_URL}    headers=${headers}    disable_warnings=1

Send Get Request For User Two
    ${response}=    GET On Session    reqres_session    /api/users/2
    Set Suite Variable    ${RESPONSE_OBJECT}    ${response}

Assert HTTP Success Status Code
    Status Should Be    200    ${RESPONSE_OBJECT}

Assert Specific User Data Fields
    ${json_data}=    Set Variable    ${RESPONSE_OBJECT.json()}
    ${user_details}=    Get From Dictionary    ${json_data}    data
    Dictionary Should Contain Value    ${user_details}    Janet
    Dictionary Should Contain Value    ${user_details}    Weaver
