*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections

*** Variables ***
${Base_URL}    https://thetestingworldapi.com/
${original_first_name}    Tyler
${updated_first_name}    Theo

*** Test Cases ***
TC_006 End-to-End Test
    Create Session    E2E    ${Base_URL}
    &{header}=    Create Dictionary    Content-Type=application/json
    &{body}=    Create Dictionary    first_name=${original_first_name}    middle_name=E.    last_name=Bester    date_of_birth=23/03/1980
    ${post_response}=    POST On Session    E2E    api/studentsDetails    headers=${header}    json=${body}
    ${json_response}=    Set Variable    ${post_response.json()}
    @{id_list}=    Get Value From Json    ${json_response}    id
    ${id}=    Get From List    ${id_list}    0

    &{put_body}=    Create Dictionary    id=${id}    first_name=${updated_first_name}    middle_name=E.    last_name=Bester    date_of_birth=23/03/1980
    PUT On Session    E2E    api/studentsDetails/${id}    json=${put_body}    headers=${header}
    
    ${get_response}=    GET On Session    E2E  api/studentsDetails/${id}
    ${json_response}=    Set Variable    ${get_response.json()}
    @{first_name_list}=    Get Value From Json    ${json_response}    data.first_name
    ${first_name}=    Get From List    ${first_name_list}    0
    Should Be Equal    ${first_name}    ${updated_first_name}

    ${delete_response}=    DELETE On Session    E2E    api/studentsDetails/${id}
    Should Be Equal As Strings    ${delete_response.status_code}    200
    ${json_response}=    Set Variable    ${delete_response.json()}
    @{msg_list}=    Get Value From Json    ${json_response}    $.msg
    ${msg}=    Get From List    ${msg_list}    0
    Should Contain    ${msg}    success