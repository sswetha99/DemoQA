*** Settings ***
Library    SeleniumLibrary
Library    Collections
Library    String
Variables    data.py
Variables    xpath.py


*** Keywords ***

Should be able to open page
    [Arguments]    ${URL}    ${browser}
    Open Browser    ${URL}    ${browser}    --Incognito
    Set Window Size    1920    1080
    Maximize Browser Window
    Capture Page Screenshot
    Sleep    2s

Select Menu
    [Arguments]    ${menu_name}    ${submenu_index}
    ${menu_xpath}=    Format String    //a[@href='/{}']    ${menu_name}
    Click Element    ${menu_xpath}   
    Capture Page Screenshot
    ${submenu_xpath}=    Format String    (//div[@class='header-text'])[{}]    ${submenu_index}
    Click Element    ${submenu_xpath}
    Sleep    1s

Entering the details
    [Arguments]    ${count}
    @{usercreated_emails}=    Create List
    @{usercreated_names}=    Create List

    FOR    ${i}    IN RANGE    ${count}

        IF    ${i} > 0
            Click Button    ${addbutton_xpath}
            Wait Until Element Is Visible    ${firstname_xpath}    10s
        END

        ${firstname}=    Generate Random String    5    [LETTERS]
        Log    ${firstname}

        ${first_char}=    Get Substring    ${firstname}    0    1
        ${last_char}=    Get Substring    ${firstname}    -1
        ${lastname}=    Set Variable    ${first_char}${last_char}

        ${email}=        Set Variable    ${firstname}${i}@gmail.com
        ${age}=          Evaluate    random.randint(20, 50)    modules=random
        ${salary}=       Evaluate    random.randint(10000, 50000)    modules=random
        ${department}=   Generate Random String    5    [LETTERS]

        Wait Until Element Is Visible    ${firstname_xpath}    10s
        Enter Record Details    ${firstname}    ${lastname}    ${email}    ${age}    ${salary}    ${department}

        Click Button    ${submit_xpath}

        ${row_xpath}=    Format String    //tbody/tr[td[1][text()='{0}']]    ${firstname}
        Wait Until Element Is Visible    ${row_xpath}    10s

        Append To List    ${usercreated_emails}    ${email}
        Append To List    ${usercreated_names}    ${firstname}

    END

    Wait Until Element Is Visible    ${submit_xpath}    10s
    Click Element    ${closebutton_xpath}
    Wait Until Element Is Visible    ${closebutton_xpath}    10s

    RETURN    ${usercreated_names}    ${usercreated_emails}

Enter Record Details
    [Arguments]    ${firstname}    ${lastname}    ${email}    ${age}    ${salary}    ${department}

    Input Text    ${firstname_xpath}    ${firstname}
    Input Text    ${secondname_xpath}    ${lastname}
    Input Text    ${email_xpath}    ${email}
    Input Text    ${age_xpath}    ${age}
    Input Text    ${salary_xpath}    ${salary}
    Input Text    ${department_xpath}    ${department} 

Update Employee 

    [Arguments]    ${name}

    ${new_firstname}=    Generate Random String    5    [LETTERS]

    ${edit_name}=    Format String    //tr[td[1][text()='{0}']]//span[@title='Edit']    ${name}
    Wait Until Element Is Visible   ${edit_name}   10s
    Click Element    ${edit_name}
    Sleep    5s
    Wait Until Element Is Visible    ${firstname_xpath}    10s
    Clear Element Text    ${firstname_xpath}
    Input Text    ${firstname_xpath}    ${new_firstname}
    Click Button    ${submit_xpath}
    Log    Updated ${name} to ${new_firstname}   
    RETURN    ${new_firstname}
  

Delete Employee
    ${delete_count}=    Get Element Count    //tbody/tr
    Log    ${delete_count}

    FOR    ${i}    IN RANGE    3
        ${delete_index}=    Evaluate    ${delete_count}-${i}
        ${delete_count}=    Get Element Count    //tbody/tr
        Log    ${delete_count}
        ${delete_xpath}=    Format String    (//tbody/tr)[{}]//span[@title='Delete']    ${delete_count}
        Click Element    ${delete_xpath}
    
    END