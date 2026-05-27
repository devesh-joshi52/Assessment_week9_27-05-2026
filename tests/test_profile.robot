*** Settings ***
Resource    ../resource/common_resources.robot
Resource    ../resource/pages/profile_page.robot
Resource    ../locators/profile_locators.robot

Suite Setup       Open Application
Suite Teardown    Close Application

*** Test Cases ***

NB-PROFILE-01 Verify Profile Update
    Wait Until Element Is Visible    ${PROFILE_ICON}    20s

    Open Profile Page

    Wait Until Element Is Visible    ${NAME_INPUT}    20s
    Update Profile    Rahul Sharma    rahul@gmail.com

    Wait Until Element Is Visible    ${SUCCESS_MESSAGE}    20s
    Element Should Be Visible    ${SUCCESS_MESSAGE}


NB-PROFILE-02 Verify Invalid Email Validation
    Wait Until Element Is Visible    ${PROFILE_ICON}    20s

    Open Profile Page

    Wait Until Element Is Visible    ${NAME_INPUT}    20s
    Update Profile    Rahul Sharma    invalidemail

    Wait Until Element Is Visible    ${INVALID_EMAIL_ERROR}    20s
    Element Should Be Visible    ${INVALID_EMAIL_ERROR}