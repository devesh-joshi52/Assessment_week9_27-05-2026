*** Variables ***

${CITY_INPUT}          xpath=(//input[@type='text'])[1]

${SEARCH_RESULT}       xpath=//div[contains(@class,'nbCard')]

${BHK_FILTER}          xpath=//div[contains(text(),'BHK')]

${BUDGET_FILTER}       xpath=//div[contains(text(),'Budget') or contains(text(),'budget')]

${SEARCH_BUTTON}       xpath=//button[contains(.,'Search')]

${NO_RESULTS_TEXT}     xpath=//*[contains(text(),'No properties found')]