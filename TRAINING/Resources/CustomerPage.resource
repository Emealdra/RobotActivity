*** Settings ***
Library    SeleniumLibrary    
Variables   ../Variables/customerpage.py
Resource    App.resource

*** Keywords ***

Open Customers Page
    Wait Until Element Is Visible    ${nav_button_customer}
    Click Element    ${nav_button_customer}
    Wait Until Element Is Visible    ${table_row}    10s

Create Customer
    [Arguments]    ${customer}
    Click Element    ${customers_btn_create}
    Wait Until Element Is Visible    ${customer_txt_firstname}
    Log To Console    ${customer["name"].split(" ")}
    Input Text    ${customer_txt_firstname}     ${customer["name"].split(" ")[0]}
    Input Text    ${customer_txt_lastname}     ${customer["name"].split(" ")[1]}
    Input Text    ${customer_txt_email}    ${customer["email"]}
    Input Text    ${customer_txt_birthday}    ${customer["birthday"]}
    Input Text    ${customer_txt_address}    ${customer["address"]["street"]} ${customer["address"]["suite"]}
    Input Text    ${customer_txt_city}    ${customer["address"]["city"]}
    Input Text    ${customer_txt_stateAbbr}    ${customer["address"]["stateAbbr"]}
    Input Text    ${customer_txt_zipcode}    ${customer["address"] ["zipcode"]}`
    Input Text    ${customer_txt_password}    ${customer["password"]}
    Input Text    ${customer_txt_confirm_password}    ${customer["password"]}
    Click Element    ${customer_btn_Save}
    
    Wait Until Page Contains    Customer created

Create 5 Customers 
    FOR    ${i}    IN RANGE    5
        Create Customer    ${CUSTOMERS[${i}]}
        Verify Customer Is Added    ${CUSTOMERS[${i}]}
    END

Create Multiple Customers
    [Arguments]    ${customers}
    FOR     ${customer}    IN     @{customers}
        Create Customer    ${customer}
        Verify Customer Details    ${customer}    
    END

Verify Customer Is Added
    [Arguments]    ${customer}
    Open Customers Page
    ${expected_name}    Set Variable    ${customer["name"].split(" ")[0]} ${customer["name"].split(" ")[1]}
    Refresh Current Page
    ${fetched_name}    Get Text    (${first_row}//td)[2]
    IF    "\\n" in """${fetched_name}"""
        ${fetched_name}    Evaluate    """${fetched_name}""".replace("\\n", "")[1:]
    END
    Should Be Equal As Strings    ${expected_name}    ${fetched_name}
    Log To Console    ${fetched_name}
    
View Customer Details
    Open Customers Page
    Sleep    2s
    Wait Until Element Is Visible     ${first_row}
    Click Element    ${first_row}
    
Verify Customer Details
    [Arguments]    ${customer}
    Wait Until Page Contains    History
    ${first_name}    Get Element Attribute    ${customer_txt_firstname}    value
    ${last_name}    Get Element Attribute    ${customer_txt_lastname}    value
    ${email}    Get Element Attribute    ${customer_txt_email}    value
    ${birthday}    Get Element Attribute    ${customer_txt_birthday}    value
    ${address}    Get Element Attribute    ${customer_txt_address}    value
    ${city}    Get Element Attribute    ${customer_txt_city}    value
    ${state}    Get Element Attribute    ${customer_txt_stateAbbr}    value
    ${zipcode}    Get Element Attribute    ${customer_txt_zipcode}    value
    
    Should Be Equal As Strings    ${first_name}    ${customer["name"].split(" ")[0]}
    Should Be Equal As Strings    ${last_name}    ${customer["name"].split(" ")[1]}
    Should Be Equal As Strings    ${email}    ${customer["email"]}
    Should Be Equal As Strings    ${birthday}    ${customer["birthday"]}
    Should Be Equal As Strings    ${address}    ${customer["address"]["street"]} ${customer["address"]["suite"]}
    Should Be Equal As Strings    ${city}    ${customer["address"]["city"]}
    Should Be Equal As Strings    ${state}    ${customer["address"]["stateAbbr"]}
    Should Be Equal As Strings    ${zipcode}    ${customer["address"]["zipcode"]}

    Log To Console    User Verified!
    Open Customers Page
    
