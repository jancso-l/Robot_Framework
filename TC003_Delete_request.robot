*** Settings ***
Library  RequestsLibrary
Library  JSONLibrary
Library  Collections

*** Variables ***
${Base_URL}    https://thetestingworldapi.com/

*** Test Cases ***
TC_003 Validate Delete Request
    Create Session    AppAccess    ${Base_URL}
    ${response}=    DELETE On Session    AppAccess    api/studentsDetails/10882372
    ${status_code}=    Convert To String    ${response.status_code}
    Should Be Equal    ${status_code}    200
    ${json_response}=    Set Variable    ${response.json()}
    @{msg_list}=    Get Value From Json    ${json_response}    $.msg
    ${msg}=    Get From List    ${msg_list}    0
    Should Contain    ${msg}    success