*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://www.nobroker.in
${BROWSER}    chrome
${VALID_PHONE}    8854068022

*** Keywords ***

Open Application
    Open Browser    ${URL}    ${BROWSER}

    Maximize Browser Window

    Set Selenium Timeout    20s

    Set Selenium Implicit Wait    10s


Close Application
    Close Browser