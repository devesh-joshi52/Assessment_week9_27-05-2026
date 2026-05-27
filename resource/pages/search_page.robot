*** Settings ***
Library     SeleniumLibrary
Resource   ../../locators/search_locators.robot

*** Keywords ***

Search Property
    [Arguments]    ${city}

    Wait Until Element Is Visible    ${CITY_INPUT}    20s
    Click Element    ${CITY_INPUT}

    Clear Element Text    ${CITY_INPUT}
    Input Text    ${CITY_INPUT}    ${city}

    Sleep    2s

    Press Keys    ${CITY_INPUT}    ENTER

    Sleep    3s


Apply Budget Filter
    Wait Until Element Is Visible    ${BUDGET_FILTER}    20s

    Scroll Element Into View    ${BUDGET_FILTER}

    Click Element    ${BUDGET_FILTER}

    Sleep    2s


Apply BHK Filter
    Wait Until Element Is Visible    ${BHK_FILTER}    20s

    Scroll Element Into View    ${BHK_FILTER}

    Click Element    ${BHK_FILTER}

    Sleep    2s


Verify Search Results
    Wait Until Element Is Visible    ${SEARCH_RESULT}    20s

    Element Should Be Visible    ${SEARCH_RESULT}


Verify No Results Message
    Wait Until Element Is Visible    ${NO_RESULTS_TEXT}    20s

    Element Should Be Visible    ${NO_RESULTS_TEXT}