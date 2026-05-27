*** Settings ***
Library           SeleniumLibrary
Library           Collections
Resource          ../../locators/login_locators.robot

*** Keywords ***
Open NoBroker Application For Rent
    [Documentation]    Opens the NoBroker website and maximizes the browser
    Open Browser       ${BASE_URL}    Chrome
    Maximize Browser Window
    Wait Until Page Contains Element    ${RENT_BUTTON_XPATH}    timeout=10s

Click Rent Button
    [Documentation]    Clicks the Rent button on the home page
    Wait Until Element Is Visible    ${RENT_BUTTON_XPATH}    timeout=10s
    Click Element    ${RENT_BUTTON_XPATH}
    Sleep    2s

Enter City
    [Arguments]
    [Documentation]    Enters the city name in the city field
    Click Element    ${CITY_INPUT_XPATH}
    Sleep  3s
    Wait Until Element Is Visible    xpath=(//div[text()='Pune'])
    Click Element    xpath=(//div[text()='Pune'])
    Sleep    1s

Enter Locality
    [Arguments]  ${locality}
    [Documentation]    Enters the locality name in the locality field
    Click Element    ${LOCALITY_INPUT_XPATH}
    Input Text    ${LOCALITY_INPUT_XPATH}    ${locality}
    Sleep  3s
    Wait Until Element Is Visible    xpath=//div[text()=", Pimpri-Chinchwad, Maharashtra, India"]
    Click Element    xpath=//div[text()=", Pimpri-Chinchwad, Maharashtra, India"]
    Sleep    1s

Click Search Button
    [Documentation]    Clicks the Search button to search for properties
    Wait Until Element Is Visible    ${SEARCH_BUTTON_XPATH}    timeout=10s
    Click Element    ${SEARCH_BUTTON_XPATH}
    Sleep    2s

Apply Single Room Filter
    [Documentation]    Select the single-room (1 RK / 1 BHK) filter
    Wait Until Element Is Visible    ${SINGLE_ROOM_FILTER_XPATH}    timeout=2s
    Click Element    ${SINGLE_ROOM_FILTER_XPATH}
    Sleep    2s

Apply Male Filter
    [Documentation]    Select the male (bachelors) filter
    Wait Until Element Is Visible    ${GENDER_MALE_FILTER_XPATH}    timeout=10s
    Click Element    ${GENDER_MALE_FILTER_XPATH}
    Sleep    2s


Close Application
    [Documentation]    Close the browser
    Close Browser
