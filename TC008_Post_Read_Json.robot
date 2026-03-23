*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections
Resource    Resources/UserKeywords.robot

*** Variables ***
${Base_URL}    https://thetestingworldapi.com/

*** Test Cases ***
TC_008 Create New Resource with Keyword
    Create Session    AppData    ${Base_URL}
    ${body}=    Fetch Request Content
    &{header}=    Create Dictionary    Content-Type=application/json
    ${response}=    POST On Session    AppData    api/studentsDetails    json=${body}    headers=${header}
    Should Be Equal As Strings    ${response.status_code}    201