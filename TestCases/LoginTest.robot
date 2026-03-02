*** Settings ***
Library     SeleniumLibrary
Resource    ../Resources/Loginkeywords.robot
Suite Setup     Open My Browser    ${siteurl}    ${Browser}
Suite Teardown   Close My Browser

*** Variables ***
${Browser}      Chrome
${siteurl}      https://automationexercise.com
${FILE_PATH}     E:\ADMIN\Rahul miskin.emp

*** Test Cases ***
LoginTest
    Enter Signup
    Wait Until Page Contains    New User Signup!    10
    Enter Username    Ramesh Singh
    Enter Email    rameshsingh@gmail.com
    Enter Login
contact us form
       [Tags]       smoke
       Verify Home Page
       Click On Contact
       Verify Home Page
       Verify Get In Touch
       Enter Data   rahul   rd@gmail.com    marathi     good
       Upload The File
       Click On Submit

       Handle Alert After Login
       #Verify Success Msg
       Click On Home
       Verify Home





