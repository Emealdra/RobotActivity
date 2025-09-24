*** Settings ***
Library    SeleniumLibrary
Library    Collections
Variables    ../Variables/variables.py
Library    ../Library/CustomLibrary.py

*** Variables ***
${URL}    https://marmelab.com/react-admin-demo
${USERNAME}    demo
${PASSWORD}    demo
${CUSTOMERS} 

*** Keywords ***

Setup Test
    Launch Browser    ${URL}
    Login User    ${USERNAME}    ${PASSWORD}
    ${CUSTOMERS}    Get Random Customers
    Set Global Variable    ${CUSTOMERS}

Launch Browser 
    [Arguments]    ${url}   
    Open Browser    ${url}   chrome    options=add_argument("--start-maximized");

Login User 
    [Arguments]    ${username}=${USERNAME}     ${password}=${PASSWORD}
    Wait Until Element Is Visible    ${login_txt_username} 
    Input Text    ${login_txt_username}    ${username}    
    Input Text    ${login_txt_password}    ${password}
    Capture Page Screenshot
    Click Button    ${login_btn_submit}

Refresh Current Page
    Click Button    ${btn_refresh}
    Wait Until Element Is Visible    ${loading_icon}
    Wait Until Element Is Not Visible    ${loading_icon}


