*** Settings ***
Resource    ../resource/common_resources.robot
Resource    ../resource/pages/login_page.robot
Resource    ../locators/login_locators.robot

Suite Setup       Open Application
Suite Teardown    Close Application

*** Test Cases ***

NB-LOGIN-01 Verify Login Page Opens
    Wait Until Element Is Visible    ${LOGIN_BTN}    20s
    Click Login
    Element Should Be Visible        ${MOBILE_INPUT}

NB-LOGIN-02 Verify Invalid OTP Error
    Close Login Modal If Open
    Wait Until Element Is Visible    ${LOGIN_BTN}    20s
    Click Login
    Enter Mobile Number              ${VALID_PHONE}
    Sleep    5s
    Click Continue
    Wait Until Element Is Visible    ${ERROR_MESSAGE}    20s
    Element Should Be Visible        ${ERROR_MESSAGE}