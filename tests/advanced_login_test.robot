*** Settings ***
Library    SeleniumLibrary
Library    keywords.MyKeywords

Test Setup       Open Browser To Login Page
Test Teardown    Close Browser


*** Variables ***
${URL}      https://ecommerce-playground.lambdatest.io/index.php?route=account/login
${BROWSER}  Chrome


*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window


*** Test Cases ***
Login Test With Python Keyword
    Login With Credentials    %{TEST_USERNAME}    %{TEST_PASSWORD}
    Page Should Contain    My Account
