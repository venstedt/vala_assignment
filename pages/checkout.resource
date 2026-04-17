*** Settings ***
Library    String

*** Keywords ***
Fill Customer Information
    Click		 //button[contains(@data-test, 'checkout')]
    Wait For Elements State    //input[@data-test='firstName']    enabled
    Fill Text    //input[@data-test='firstName']    ${CUSTOMER_FIRST_NAME}
    Fill Text    //input[@data-test='lastName']     ${CUSTOMER_LAST_NAME}
    Fill Text    //input[@data-test='postalCode']   ${CUSTOMER_ZIP_CODE}
    Click        //input[@data-test='continue']

Checkout Overview
    Wait For Elements State    //span[contains(@class, 'title') and text()='Checkout: Overview']    visible
	${overview_item}=    Get Text    //div[@data-test='inventory-item-name']
	${overview_price}=   Get Product Price Without Currency Sign    //div[@data-test='inventory-item-price']
	Should Be Equal As Strings    ${overview_item}    ${ITEM}
	Should Be Equal As Strings    ${overview_price}   ${PRICE}
	Click    //button[contains(@data-test, 'finish')]

Checkout Finish
	Wait For Elements State    //span[contains(@class, 'title') and text()='Checkout: Complete!']    visible
	Get Text    //h2[@data-test='complete-header']    ==    ${CHECKOUT_COMPLETE_MESSAGE}

Get Product Price Without Currency Sign
    [Arguments]    ${price_locator}
    ${price_with_sign}=    Get Text    ${price_locator}
    ${price}=    Remove String    ${price_with_sign}    $
    Log    Extracted price: ${price}
    RETURN    ${price}