*** Settings ***
Documentation    SauceDemo product buy flow
Resource         ../pages/inventory.resource
Resource         ../pages/checkout.resource
Resource         ../resources/common_keywords.resource

Suite Setup       Open Browser
Suite Teardown    Close Browser    ALL
Test Setup        Open Login Page
Test Teardown     Sauce Labs Test Teardown
Test Template     Buy A Product

*** Test Cases ***                     USERNAME                  PASSWORD
Standard User Product Buy              standard_user             ${PASSWORD}
Problem User Product Buy               problem_user              ${PASSWORD}
Performance Glitch User Product Buy    performance_glitch_user   ${PASSWORD}
Locked Out User Product Buy            locked_out_user           ${PASSWORD}
Error User Product Buy                 error_user                ${PASSWORD}
Visual User Product Buy                visual_user               ${PASSWORD}

*** Keywords ***
Buy A Product
    [Arguments]    ${username}    ${password}=${PASSWORD}
    Login To Application    ${username}    ${PASSWORD}
    Verify Inventory Page Visibility
    Add Item To Cart
    Verify Cart Badge
    Open Shopping Cart
    Fill Customer Information
    Checkout Overview
    Checkout Finish
