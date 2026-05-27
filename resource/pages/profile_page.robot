*** Settings ***
Library    SeleniumLibrary
Resource   ../../locators/profile_locators.robot

*** Keywords ***

Open Profile Page
    Click Element    ${PROFILE_ICON}

    Run Keyword And Ignore Error    Click Element    ${EDIT_PROFILE_BTN}


Update Profile
    [Arguments]    ${name}    ${email}

    Clear Element Text    ${NAME_INPUT}
    Input Text    ${NAME_INPUT}    ${name}

    Clear Element Text    ${EMAIL_INPUT}
    Input Text    ${EMAIL_INPUT}    ${email}

    Click Element    ${SAVE_PROFILE_BTN}