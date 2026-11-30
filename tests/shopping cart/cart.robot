*** Settings ***
Documentation     shopping cart tests (ts-05, ts-06). Author:Anthony Ha
Resource    ../resources/common_keywords.robot
Test Setup    Open Swag Labs And Login
Test teardown    Close Browser

*** Test Cases ***
TS-05 add product to cart
    [Documentation]    Positive: the product is added and the cart icon shows 1
    [Tags]    cart    positive
    Add backpack to cart
    Element Text Should Be       css:.shopping_cart_badge    1
    Element Should Be Visible    id:remove-sauce-labs-backpack
    Open cart
    Element Text Should Be       css:.inventory_item_name    ${PRODUCT_NAME}

TS-06 Remove Product From Cart
    [Documentation]    Positive: the product disappears from the cart and the number disappears
    [Tags]    cart    positive
    Add Backpack To Cart
    Open Cart
    Remove Backpack From Cart
    Page Should Not Contain Element    css:.cart_item
    Page Should Not Contain Element    css:.shopping_cart_badge

Empty Cart Shows No Products
    [Documentation]    Negative: nothing was added, so the cart has no number and no products
    [Tags]    cart    negative
    Page Should Not Contain Element    css:.shopping_cart_badge
    Open Cart
    Page Should Not Contain Element    css:.cart_item

*** Keywords ***
Add Backpack To Cart
    Wait Until Element Is Visible    id:add-to-cart-sauce-labs-backpack
    Wait Until Keyword Succeeds    3x    1s    Click Button    id:add-to-cart-sauce-labs-backpack
    Wait Until Element Is Visible    id:remove-sauce-labs-backpack

Open Cart
    Wait Until Element Is Visible    css:.shopping_cart_link
    Wait Until Keyword Succeeds    3x    1s    Click Element    css:.shopping_cart_link
    Wait Until Location Contains    cart.html

Remove Backpack From Cart
    Wait Until Element Is Visible    id:remove-sauce-labs-backpack
    Wait Until Keyword Succeeds    3x    1s    Click Button    id:remove-sauce-labs-backpack
    Wait Until Page Does Not Contain Element    css:.cart_item
