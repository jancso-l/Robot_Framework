*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections
Library    ../read_json_content.py

*** Variables ***
${Base_URL}    https://thetestingworldapi.com/

*** Keywords ***
Fetch and Validate GET status code
    [Arguments]    ${id}    ${expectedStatusCode}
    Create Session    session    ${Base_URL}
    ${response}=    GET On Session    session    api/studentsDetails/${id}
    Should Be Equal As Strings    ${response.status_code}    ${expectedStatusCode}

Fetch and Return GET response
    [Arguments]    ${id}
    Create Session    session    ${Base_URL}
    ${response}=    GET On Session    session    api/studentsDetails/${id}
    RETURN    ${response}

Fetch Request Content
    ${json_body}=    read_request_content
    RETURN    ${json_body}