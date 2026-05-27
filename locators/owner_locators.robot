*** Variables ***

${POST_PROPERTY_BTN}        xpath=//button[contains(text(),'Post Free Property Ad')]

${RESIDENTIAL_TAB}          xpath=//div[normalize-space(text())='Residential'] | //button[normalize-space(text())='Residential']

${COMMERCIAL_TAB}           xpath=//div[normalize-space(text())='Commercial'] | //button[normalize-space(text())='Commercial']

${RENT_BTN}                 xpath=//button[normalize-space(text())='Rent'] | //div[normalize-space(text())='Rent']

${RESALE_BTN}               xpath=//button[normalize-space(text())='Resale'] | //div[normalize-space(text())='Resale']

${NAME_INPUT}               xpath=//input[@placeholder='Name']

${EMAIL_INPUT}              xpath=//input[contains(@placeholder,'email') or contains(@placeholder,'Email')]

${MOBILE_INPUT}             xpath=//input[@placeholder='Mobile Number' or @placeholder='Phone Number']

${CITY_DROPDOWN}            xpath=//div[contains(text(),'Select City')] | //select[contains(.,'Select City')]

${START_POSTING_BTN}        xpath=//button[contains(text(),'Start Posting Your Ad For FREE')]

${MANDATORY_ERROR}          xpath=//*[contains(text(),'required') or contains(text(),'mandatory') or contains(text(),'enter') or contains(text(),'select') or contains(@class,'error')]