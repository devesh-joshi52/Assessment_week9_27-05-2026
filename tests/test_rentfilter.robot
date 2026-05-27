*** Settings ***
Documentation     NoBroker Rent Filters Test
Library           SeleniumLibrary
Resource          ../resource/pages/rent_filter_page.robot
Resource          ../locators/login_locators.robot

Suite Setup       Set Selenium Implicit Wait    10s
Suite Teardown    Close Application

*** Test Cases ***
Test NoBroker Rent Search And Apply Filters
    [Documentation]    Search for rent properties and apply single-room and male filters
    [Tags]    Rent    Filters

    Open NoBroker Application For Rent
    Click Rent Button

    Enter City

    Enter Locality  wakad

    Click Search Button

    Apply Single Room Filter
    Apply Male Filter

    Log    Rent filters test completed successfully
