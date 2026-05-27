*** Settings ***
Library    SeleniumLibrary
Resource   ../../locators/owner_locators.robot

*** Keywords ***

Open Owner Page
    Wait Until Element Is Visible    ${POST_PROPERTY_BTN}    20s
    Click Element                    ${POST_PROPERTY_BTN}
    Wait Until Element Is Visible    ${START_POSTING_BTN}    20s
    Sleep    2s

Select Property Type
    [Arguments]    ${type}
    # type = Rent, Resale, PG/Hostel, Flatmates
    ${btn}=    Set Variable    xpath=//button[normalize-space(text())='${type}'] | //div[normalize-space(text())='${type}']
    Wait Until Element Is Visible    ${btn}    10s
    Click Element                    ${btn}
    Sleep    1s

Fill Owner Details
    [Arguments]    ${name}    ${email}    ${phone}    ${city}
    Wait Until Element Is Visible    ${NAME_INPUT}    10s
    Input Text    ${NAME_INPUT}    ${name}
    Input Text    ${EMAIL_INPUT}    ${email}
    Input Text    ${MOBILE_INPUT}    ${phone}
    # City is a dropdown
    Click Element    ${CITY_DROPDOWN}
    Sleep    1s
    ${city_option}=    Set Variable    xpath=//*[contains(text(),'${city}')]
    Wait Until Element Is Visible    ${city_option}    5s
    Click Element    ${city_option}
    Sleep    1s

Click Start Posting
    Wait Until Element Is Visible    ${START_POSTING_BTN}    10s
    Click Element                    ${START_POSTING_BTN}
    Sleep    2s

Post Property
    [Arguments]    ${ad_type}    ${city}
    Open Owner Page
    Select Property Type    ${ad_type}
    Fill Owner Details    Test Owner    test@gmail.com    9999999999    ${city}
    Click Start Posting

Submit Without Required Fields
    Open Owner Page
    Click Start Posting