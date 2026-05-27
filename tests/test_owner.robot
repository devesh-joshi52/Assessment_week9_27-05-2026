*** Settings ***
Resource    ../resource/common_resources.robot
Resource    ../resource/pages/owner_page.robot
Resource    ../locators/owner_locators.robot

Suite Setup       Open Application
Suite Teardown    Close Application

*** Test Cases ***

NB-OWNER-01 Verify Property Posting
    [Documentation]    Open post property page, select Rent, fill details and proceed
    Post Property    Rent    Bangalore

NB-OWNER-02 Verify Mandatory Field Validation
    [Documentation]    Click Start Posting without filling required fields, verify error appears
    Submit Without Required Fields
    Wait Until Element Is Visible    ${MANDATORY_ERROR}    20s
    Element Should Be Visible        ${MANDATORY_ERROR}