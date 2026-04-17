*** Variables ***
${BASE_URL}             https://www.saucedemo.com/
${BROWSER}              chromium
${HEADLESS}             False
${PASSWORD}             secret_sauce
${SCREENSHOT_DIR}       ${OUTPUTDIR}/resources/temp_inventory_screenshots

${ERROR_BOX}            [data-test="error"]
${LOCKED_OUT_ERROR}     Epic sadface: Sorry, this user has been locked out.
${MAX_LOGIN_SECONDS}    3

${USERNAME_FIELD}       //input[@id='user-name']
${PASSWORD_FIELD}       //input[@id='password']
${LOGIN_BUTTON}         //input[@id='login-button']
${ERROR_MESSAGE}        //div[contains(@class, 'error-message-container')]
${CHECKOUT_COMPLETE_MESSAGE}	Thank you for your order!
${INVENTORY_PAGE}       //span[contains(@class, 'title') and text()='Products']
${CART_BADGE}           //*[contains(@data-test, 'shopping-cart-badge')]

${CUSTOMER_FIRST_NAME}  John
${CUSTOMER_LAST_NAME}   Doe
${CUSTOMER_ZIP_CODE}    12345