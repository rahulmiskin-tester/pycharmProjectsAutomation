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
Verify Home Page
        Wait Until Element Is Visible    ${home_page}
Click On Contact
        Click Element    ${contact_us}
Verify Get In Touch
        Wait Until Element Is Visible    ${click_touch}     10
Enter Data
        [Arguments]        ${name}  ${email}   ${subject}       ${message}
        Input Text    ${contact_name}    ${contact_email}   ${contact_subject} ${contact_msg}
Upload The File
     Choose File     ${upload}    E:\\ADMIN\\aadhar1.pdf
Click On Submit
        Click Element    ${contact_submit}
Handle Alert After Login
            ${status}=    Run Keyword And Return Status         Alert Should Be Present

IF    ${status}
    Handle Alert    ACCEPT
ELSE
    Log    Alert not present
END

Verify Success Msg
        Wait Until Element Is Visible    ${verify_success}  10
        Element Should Be Visible    ${verify_success}
Click On Home
        Click Element      ${home}
Verify Home
        Wait Until Element Is Visible    ${verify_home}       10
