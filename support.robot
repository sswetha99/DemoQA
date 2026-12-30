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
    [Arguments]    ${menu_xpath}    ${submenu_xpath}
    Click Element    ${menu_xpath}
    Capture Page Screenshot
    Click Element    ${submenu_xpath}
    Sleep    1s

Enter Record Details
    [Arguments]    ${firstname}    ${lastname}    ${email}    ${age}    ${salary}    ${department}

    Input Text    ${firstname_xpath}    ${firstname}
    Input Text    ${secondname_xpath}    ${lastname}
    Input Text    ${email_xpath}    ${email}
    Input Text    ${age_xpath}    ${age}
    Input Text    ${salary_xpath}    ${salary}
    Input Text    ${department_xpath}    ${department}
    Sleep    5s
    Capture Page Screenshot
    Click Button    ${submit_xpath}      


Entering the details
    [Arguments]    ${count}
    FOR    ${i}    IN RANGE    ${count}
        
        Enter Record Details    ${firstName}[${i}]    ${lastName}[${i}]    ${emails}[${i}]    ${ages}[${i}]    ${salaries}[${i}]    ${departments}[${i}]    
        # Sleep    3s
        # Capture Page Screenshot
        Click Button    ${addbutton_xpath}
        

    END

    Click Button    ${closebutton_xpath}
 

Update Employee Salary
    [Arguments]    ${name}    ${updated_salary}

    ${new_salary}=    Format String    //tr[td[1][text()='{0}']]//span[@title='Edit']    ${name}

    Click Element    ${new_salary}
    Sleep    2s
    Clear Element Text    ${salary_xpath}
    Input Text    ${salary_xpath}    ${updated_salary}
    Sleep    3s
    Capture Page Screenshot
    Click Button    ${submit_xpath}

Delete Created Records
    [Arguments]    ${count}
     ${delete_count}=    Get Element Count    ${delete_xpath}
    Log    ${delete_count}

    FOR    ${i}    IN RANGE    ${delete_count}
        ${delete_button}=    Format String    ({0})[1]    ${delete_xpath}
        Log    ${delete_button}
        Click Element    ${delete_button}
        Sleep    1s
    END

    ${deleted_count}=    Set Variable    ${count}

    Log    ${count}
    Log    ${deleted_count}

    Should Be Equal As Integers    ${deleted_count}    ${count}


