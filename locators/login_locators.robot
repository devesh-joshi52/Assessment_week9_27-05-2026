*** Variables ***

${LOGIN_BTN}          xpath=//div[contains(text(),'Sign up') or contains(text(),'Login')]
${MOBILE_INPUT}       xpath=//input[@type='tel']
${CONTINUE_BTN}       xpath=//button[@id="signUpSubmit"
${OTP_INPUT}          xpath=(//input[@type='number' or @maxlength='1'])[1]
${VERIFY_OTP_BTN}     xpath=//button[contains(.,'Verify') or contains(.,'Confirm') or contains(.,'Submit') or @type='submit'][not(contains(.,'Continue') or contains(.,'Send'))]
${ERROR_MESSAGE}      xpath=//div[contains(text(),'Please enter valid OTP')]
${MODAL_BACKDROP}     xpath=//div[contains(@class,'backdrop')]
${CLOSE_MODAL_BTN}    xpath=//div[contains(@class,'login-signup')]//button[contains(@class,'close') or contains(@aria-label,'close') or contains(@aria-label,'Close')] | //div[contains(@class,'login-signup')]//span[contains(@class,'close')]


${LOGIN_BUTTON_XPATH}           xpath=(//div[@class="m-auto py-0.8p"])[2]
${PHONE_NUMBER_FIELD_XPATH}     xpath=//input[@type='tel']
${LOGIN_BUTTON_FINAL_XPATH}     xpath=//button[@id="signUpSubmit"]
${BASE_URL}                     https://www.nobroker.in/


# Rent Page Locators
${RENT_BUTTON_XPATH}            xpath=(//div[text()="Rent"])[1]
${CITY_INPUT_XPATH}             xpath=(//div[@id="searchCity"])[1]
${LOCALITY_INPUT_XPATH}         xpath=//input[@id="listPageSearchLocality"]
${SEARCH_BUTTON_XPATH}          xpath=//img[@alt="searchIcon"]

# Single Room and Male Filters
${SINGLE_ROOM_FILTER_XPATH}    xpath=//div[@name='appartment1Rk']
${GENDER_MALE_FILTER_XPATH}     xpath=//label[@for='tenant_bachelor_male']
#${SEARCH_RESULTS_XPATH}         xpath=//label[@for='tenant_bachelor_male']