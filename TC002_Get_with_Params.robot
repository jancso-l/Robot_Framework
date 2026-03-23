*** Settings ***
Library  RequestsLibrary
Library  JSONLibrary
Library  Collections

*** Variables ***
${Base_URL}    https://69b675b7583f543fbd9dc80a.mockapi.io/


*** Test Cases ***
TC002_Validate_GET_Request_with_params
    Create Session    Get_param    ${Base_URL}
    &{param}    Create Dictionary    sortBy=name
    ${response}=    GET On Session    Get_param    testproject/users    params=${param}
    # Log To Console    ${response.status_code}
    # Log To Console    ${response.content}
    ${statuscode}=    Convert To String    ${response.status_code}
    Should Be Equal    ${statuscode}    200
    # ${jsonresponse}=    Set Variable    ${response.json()}
    @{namelist}=    Get Value From Json    ${response.json()}   $[0].name
    ${name}=    Get From List    ${namelist}    0
    Should Contain    ${name}    Alberto