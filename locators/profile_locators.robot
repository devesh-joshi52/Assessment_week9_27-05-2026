*** Variables ***

${PROFILE_ICON}           xpath=//div[contains(text(),'Sign up') or contains(text(),'Login')]

${EDIT_PROFILE_BTN}       xpath=//button[contains(.,'Edit')]

${NAME_INPUT}             xpath=(//input[@type='text'])[1]

${EMAIL_INPUT}            xpath=//input[@type='email']

${SAVE_PROFILE_BTN}       xpath=//button[contains(.,'Save')]

${SUCCESS_MESSAGE}        xpath=//*[contains(text(),'updated')]

${INVALID_EMAIL_ERROR}    xpath=//*[contains(text(),'valid email')]