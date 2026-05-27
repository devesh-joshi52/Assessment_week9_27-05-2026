*** Settings ***
Resource    ../resource/common_resources.robot
Resource    ../resource/pages/search_page.robot

Suite Setup       Open Application
Suite Teardown    Close Application

*** Test Cases ***

NB-SEARCH-01 Verify Property Search
    Search Property    Bangalore

    Sleep    5s

    Verify Search Results


NB-SEARCH-02 Verify Budget Filter
    Search Property    Bangalore

    Sleep    5s

    Apply Budget Filter


NB-SEARCH-03 Verify BHK Filter
    Search Property    Bangalore

    Sleep    5s

    Apply BHK Filter