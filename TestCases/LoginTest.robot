*** Settings ***
Library     SeleniumLibrary
Resource    ../Resources/Loginkeywords.robot

*** Variables ***
${Browser}      Chrome
${siteurl}       https://automationexercise.com
*** Test Cases ***

LoginTest
        Open My Browser    ${siteUrl}    ${Browser}
        Enter Signup
        Wait Until Page Contains     New User Signup!   10

        Enter Username    Ramesh Singh
        Enter Email    rameshsingh@gmail.comstatus

        Enter Login
        Close my browser
    hjkjhjkj
