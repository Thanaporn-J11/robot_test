*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://www.saucedemo.com
${USER}   standard_user
${PASS}   secret_sauce

*** Test Cases ***
Add Product To Cart
    Open Browser    ${URL}    chrome
    Input Text    id=user-name    ${USER}
    Input Text    id=password     ${PASS}
    Click Button  id=login-button

    Click Button    id=add-to-cart-sauce-labs-backpack
    Click Element   class=shopping_cart_link

    Page Should Contain    Sauce Labs Backpack

    Close Browser