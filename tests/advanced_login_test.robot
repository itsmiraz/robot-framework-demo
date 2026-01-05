*** Settings ***
Library    SeleniumLibrary
Library    keywords.MyKeywords

*** Variables ***
${URL}      https://ecommerce-playground.lambdatest.io/index.php?route=account/login
${BROWSER}  Chrome

*** Test Cases ***
Login Test With Python Keyword
    Open Browser    ${URL}    ${BROWSER}
    Login With Credentials    %{TEST_USERNAME}    %{TEST_PASSWORD}
    Page Should Contain    My Account
    [Teardown]    Close Browser