*** Settings ***
Resource    ../Resources/App.resource
Resource    ../Resources/CustomerPage.resource    
Library    ../Library/CustomLibrary.py
Variables   ../Variables/customerpage.py


Test Setup    Setup Test


*** Test Cases ***
TEST-000001
    Open Customers Page
    Create 5 Customers
    
    
TEST-000002
    Open Customers Page
    Wait Until Element Is Visible     ${first_row}
    Click Element    ${first_row}
    Sleep    2s
    # Create Customer    ${CUSTOMERS[0]}
    # Sleep    2s
    # Open Customers Page


# TEST-000007
#     ${users}    Get Random Users
#     Launch Browser Wait   https://marmelab.com/react-admin-demo    ${login_txt_username}
#     Login User Marm    demo    demo
#     Open Customers Page
#     Create Multiple Customers    ${users}

# TEST-000008
#     [Documentation]    List Manipulation
#     ${array_1}    Create List    val_1  val_2  
#     ${eval_1}    Evaluate    type(${array_1})
#     ${eval_2}    Evaluate    type(@{array_1})  
#     Append To List    ${array_1}    val_3
#     FOR    ${i}    IN    @{array_1}
#         Log To Console    \n${i}\n
#     END
    
#     Append To List    []

# TEST-000009
#     [Documentation]    Arithmetic
#     ${x}    Set Variable    5
#     ${y}    Set Variable    2
#     ${sum}    Evaluate    ${x} + ${y}
#     Log To Console    ${sum}






