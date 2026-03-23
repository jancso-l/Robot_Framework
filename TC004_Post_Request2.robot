*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections

*** Variables ***
${Base_URL}    https://69b675b7583f543fbd9dc80a.mockapi.io/

*** Test Cases ***
TC_004 Create New Resource
    Create Session    AppData    ${Base_URL}
    &{body}=    Create Dictionary    name=Tituba    address=Testtown
    &{header}=    Create Dictionary    Content-Type=application/json
    ${response}=    POST On Session    AppData    testproject/users    json=${body}    headers=${header}
    # ${status_code}=    Convert To String    ${response.status_code}
    Should Be Equal As Strings    ${response.status_code}    201