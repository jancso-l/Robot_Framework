*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections
Resource    Resources/UserKeywords.robot

*** Variables ***
${Base_URL}    https://thetestingworldapi.com/


*** Test Cases ***
TC_007 Validate status code
    Fetch and Validate GET status code    10882480    200
    ${response}=    Fetch and Return GET response    10882479
    Log To Console    ${response.content}
    ${response}=    Fetch and Return GET response    10882478
    Log To Console    ${response.content}
    