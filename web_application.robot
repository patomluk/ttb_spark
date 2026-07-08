*** Settings ***
Documentation     Automated test script for http://the-internet.herokuapp.com/login with Explicit Waits
Library           SeleniumLibrary
Test Teardown     Close All Browsers
Test Setup        Open Browser To Login Page

*** Variables ***
${LOGIN_URL}      http://the-internet.herokuapp.com/login
${BROWSER}        Chrome
${TIMEOUT}        5s

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    5 seconds
    Go To    ${LOGIN_URL}


*** Test Cases ***
Login Success
    [Documentation]    To verify that users can login successfully when input a correct username and password.
    Wait Until Element Is Visible    id=username    timeout=${TIMEOUT}
    Input Text                       id=username    tomsmith
    
    Input Text                       id=password    SuperSecretPassword!
    
    Wait Until Element Is Visible    css=button[type='submit']    timeout=${TIMEOUT}
    Click Button                     css=button[type='submit']
    
    Wait Until Element Is Visible    id=flash       timeout=${TIMEOUT}
    Element Should Contain           id=flash       You logged into a secure area!
    
    Wait Until Element Is Visible    css=a[href='/logout']    timeout=${TIMEOUT}
    Click Link                       css=a[href='/logout']
    
    Wait Until Element Is Visible    id=flash       timeout=${TIMEOUT}
    Element Should Contain           id=flash       You logged out of the secure area!

Login Failed - Password Incorrect
    [Documentation]    To verify that users can login unsuccessfully when they input a correct username but wrong password.
    Wait Until Element Is Visible    id=username    timeout=${TIMEOUT}
    Input Text                       id=username    tomsmith
    Input Text                       id=password    Password!
    
    Wait Until Element Is Visible    css=button[type='submit']    timeout=${TIMEOUT}
    Click Button                     css=button[type='submit']
    
    Wait Until Element Is Visible    id=flash       timeout=${TIMEOUT}
    Element Should Contain           id=flash       Your password is invalid!

Login Failed - Username Not Found
    [Documentation]    To verify that users can login unsuccessfully when they input a username that did not exist.
    Wait Until Element Is Visible    id=username    timeout=${TIMEOUT}
    Input Text                       id=username    tomholland
    Input Text                       id=password    Password!
    
    Wait Until Element Is Visible    css=button[type='submit']    timeout=${TIMEOUT}
    Click Button                     css=button[type='submit']
    
    Wait Until Element Is Visible    id=flash       timeout=${TIMEOUT}
    Element Should Contain           id=flash       Your username is invalid!