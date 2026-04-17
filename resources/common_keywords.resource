*** Settings ***
Library    Browser
Library    OperatingSystem
Resource   variables.resource

*** Keywords ***
Open Browser
    New Browser            ${BROWSER}    headless=${HEADLESS}
    Set Browser Timeout    7

Open Login Page
    New Context    viewport={'width': 1920, 'height': 1080}
    New Page       ${BASE_URL}
    Wait For Elements State    ${USERNAME_FIELD}    enabled    timeout=10s

Login To Application
    [Arguments]    ${username}    ${password}=${PASSWORD}
    Enter Credentials    ${username}    ${password}

Enter Credentials
    [Arguments]    ${username}    ${password}
    Fill Text    ${USERNAME_FIELD}    ${username}
    Fill Text    ${PASSWORD_FIELD}    ${password}
    Wait For Elements State    ${LOGIN_BUTTON}    enabled
    Click        ${LOGIN_BUTTON}

Logout From Application
	Click    id=react-burger-menu-btn
	Click    id=logout_sidebar_link
    Wait For Elements State    id=login-button    visible

Sauce Labs Test Teardown
    ${burger_visible}=    Get Element Count    id=react-burger-menu-btn
    IF    ${burger_visible} > 0
	    Click    id=react-burger-menu-btn
	    Wait For Elements State    id=reset_sidebar_link    visible
	    Click    id=reset_sidebar_link
	    Click    id=logout_sidebar_link
	    Wait For Elements State    id=login-button    visible
	END
	Remove Directory    ${SCREENSHOT_DIR}    recursive=True