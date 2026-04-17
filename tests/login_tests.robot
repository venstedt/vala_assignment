*** Settings ***
Documentation     SauceDemo login test
Library           DateTime
Library           WatchUI
Resource          ../pages/inventory.resource
Resource          ../resources/common_keywords.resource


Test Template     Login Should End Up As
Suite Setup       Open Browser
Suite Teardown    Close Browser    ALL
Test Setup        Open Login Page
Test Teardown     Sauce Labs Test Teardown

*** Test Cases ***                   USERNAME                  EXPECTATION
Standard User Login                  standard_user             SUCCESS
Problem User Login                   problem_user              SUCCESS
Performance Glitch User Login        performance_glitch_user   SUCCESS
Locked Out User Login                locked_out_user           LOCKED
Error User Login                     error_user                SUCCESS
Visual User Login                    visual_user               SUCCESS

*** Keywords ***

Login Should End Up As
    [Arguments]    ${username}    ${expectation}
    ${start}=    Get Current Date    result_format=epoch
    Enter Credentials      ${username}    ${PASSWORD}
    IF    '${expectation}' == 'SUCCESS'
        Verify Inventory Page Visibility
        ${end}=    Get Current Date    result_format=epoch
        Take Screenshot    ${SCREENSHOT_DIR}/login_success_${username}
        Compare Images     resources/baseline_inventory_page.png
        ...                ${SCREENSHOT_DIR}/login_success_${username}.png
        ...                ssim=0.99
        Validate Login Time    ${start}    ${end}    ${username}
    ELSE IF    '${expectation}' == 'LOCKED'
        Wait For Elements State    ${ERROR_BOX}    enabled
        Get Text    ${ERROR_BOX}    ==    ${LOCKED_OUT_ERROR}
    ELSE
        Fail    Unknown EXPECTATION value: ${expectation}
    END

Validate Login Time
    [Arguments]    ${start}    ${end}	${username}
	${elapsed}=     Subtract Date From Date    ${end}    ${start}    result_format=number
	Log             Login duration for ${username}: ${elapsed} seconds
	Should Be True  ${elapsed} < ${MAX_LOGIN_SECONDS}
	...    msg=Login took too long for ${username}: ${elapsed}s (limit ${MAX_LOGIN_SECONDS}s)