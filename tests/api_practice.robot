*** Settings ***
Documentation     A practical backend API test suite using RequestsLibrary.
Library           RequestsLibrary
Library           Collections

*** Variables ***
${BASE_URL}       https://reqres.in

*** Test Cases ***
Verify Fetching User Profile Data via API
    [Documentation]    Sends a GET request to retrieve user ID 2 and validates the response.
    Create Base Session
    Send Get Request For User Two
    Assert HTTP Success Status Code
    Assert Specific User Data Fields

*** Keywords ***
Create Base Session
    # Establishes the base connection path to the target server
    Create Session    reqres_session    ${BASE_URL}    disable_warnings=1

Send Get Request For User Two
    # Appends the specific user endpoint path to the session
    ${response}=    GET On Session    reqres_session    /api/users/2
    # Store the response object in a suite variable so other keywords can see it
    Set Suite Variable    ${RESPONSE_OBJECT}    ${response}

Assert HTTP Success Status Code
    # Verifies that the server returned a 200 OK status code
    Status Should Be    200    ${RESPONSE_OBJECT}

Assert Specific User Data Fields
    # Convert the raw string response body into a clean Python dictionary (JSON)
    ${json_data}=    Set Variable    ${RESPONSE_OBJECT.json()}
    
    # Drill down into the 'data' block of the API response payload
    ${user_details}=    Get From Dictionary    ${json_data}    data
    
    # Assert that the data belongs to the correct user
    Dictionary Should Contain Value    ${user_details}    Janet
    Dictionary Should Contain Value    ${user_details}    Weaver
