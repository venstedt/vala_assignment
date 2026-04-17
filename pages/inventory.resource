*** Keywords ***
Verify Inventory Page Visibility
    Wait For Elements State    ${INVENTORY_PAGE}    visible
    Wait For Load State        networkidle

Add Item To Cart
    ${count}=    Get Element Count    //button[contains(@data-test, 'add-to-cart')]
    ${index}=    Evaluate    random.randint(1, ${count})
    Click        (//button[contains(@data-test, 'add-to-cart')])[${index}]
    ${item}=     Get Text    (//div[@data-test='inventory-item-name'])[${index}]
    ${price}=    Get Product Price Without Currency Sign    (//div[@data-test='inventory-item-price'])[${index}]
    Wait For Elements State  (//button[contains(@data-test, 'remove')])[1]
    Log    Added ${item} to cart
    Set Test Variable    ${ITEM}    ${item}
    Set Test Variable    ${PRICE}   ${price}
    Log    ${ITEM} is in the cart with price ${PRICE}

Verify Cart Badge
    Wait For Elements State    ${CART_BADGE}    visible

Open Shopping Cart
	Click    ${CART_BADGE}
	Wait For Elements State     //span[contains(@class, 'title') and text()='Your Cart']    visible
	${cart_item}=               Get Text    //div[@data-test='inventory-item-name']
	${cart_item_price}=         Get Product Price Without Currency Sign    //div[@data-test='inventory-item-price']
	Should Be Equal As Strings  ${cart_item}    ${ITEM}
	Should Be Equal As Strings  ${cart_item_price}    ${PRICE}
