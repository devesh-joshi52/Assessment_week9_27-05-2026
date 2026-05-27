*** Settings ***
Library    SeleniumLibrary
Resource   ../../locators/login_locators.robot

*** Keywords ***

Click Login
    Wait Until Element Is Visible    ${LOGIN_BTN}    20s
    Click Element                    ${LOGIN_BTN}
    Wait Until Element Is Visible    ${MOBILE_INPUT}    20s

Close Login Modal If Open
    ${backdrop_visible}    ${_}=    Run Keyword And Ignore Error
    ...    Element Should Be Visible    ${MODAL_BACKDROP}
    Run Keyword If    '${backdrop_visible}'=='PASS'
    ...    Press Keys    //body    ESCAPE
    Sleep    1s

Enter Mobile Number
    [Arguments]    ${phone}
    Wait Until Element Is Visible    ${MOBILE_INPUT}    20s
    Clear Element Text               ${MOBILE_INPUT}
    Input Text                       ${MOBILE_INPUT}    ${phone}

Click Continue
    Wait Until Element Is Visible    ${CONTINUE_BTN}    20s
    Click Element                    ${CONTINUE_BTN}
    Sleep    3s

Enter Invalid OTP
    ${multi}=    Get Element Count    xpath=//input[@maxlength='1']
    Run Keyword If    ${multi} >= 4
    ...    Fill Multi Box OTP
    ...    ELSE
    ...    Fill Single OTP Field

Fill Multi Box OTP
    FOR    ${i}    IN RANGE    1    7
        ${box}=    Set Variable    xpath=(//input[@maxlength='1'])[${i}]
        ${s}    ${_}=    Run Keyword And Ignore Error    Element Should Be Visible    ${box}
        Run Keyword If    '${s}'=='PASS'    Input Text    ${box}    1
    END

Fill Single OTP Field
    ${field}=    Set Variable    xpath=(//input[@type='number' or @maxlength='6'])[1]
    ${s}    ${_}=    Run Keyword And Ignore Error    Wait Until Element Is Visible    ${field}    5s
    Run Keyword If    '${s}'=='PASS'    Input Text    ${field}    111111

Click Verify OTP
    Wait Until Element Is Visible    ${VERIFY_OTP_BTN}    20s
    Click Element                    ${VERIFY_OTP_BTN}
    Sleep    2s