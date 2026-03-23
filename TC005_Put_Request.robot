*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections

*** Variables ***
${Base_URL}    https://69b675b7583f543fbd9dc80a.mockapi.io/

*** Test Cases ***
TC_005 Modify Resource
    Create Session    AppData    ${Base_URL}
    &{body}=    Create Dictionary    name=Tituba Master    address=Test City
    &{header}=    Create Dictionary    Content-Type=application/json
    ${response}=    PUT On Session    AppData    testproject/users/70    json=${body}    headers=${header}
    Should Be Equal As Strings    ${response.status_code}    200