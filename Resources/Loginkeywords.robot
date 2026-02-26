*** Settings ***
Library     SeleniumLibrary
Variables   ../PageObject/Locators.py


*** Keywords ***

Open My Browser
    [Arguments]      ${siteUrl}     ${Browser}
    Open Browser     ${siteUrl}     ${Browser}
    Maximize Browser Window

Enter Signup
        Click Element    ${signup}

Enter Username
       [Arguments]  ${username}
       Input Text    ${input_name}     ${username}
       
Enter Email
        [Arguments]  ${email}
        Input Text    ${input_email}    ${email}
Enter Login
        Click Element    ${signuplogin}
Close my browser
        Close Browser
