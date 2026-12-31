*** Settings ***
Library    SeleniumLibrary
Variables    data.py
Variables    xpath.py
Resource    support.robot



*** Keywords ***
When select Demosite
    The user should be able to open Demosite
When select Widgets
    The user should be able to select widgets   
When select Web Tables
    The user should be able to add records 



The user should be able to open Demosite
    Should be able to open page    ${URL}    ${browser}


The user should be able to select widgets   
    
   Select Menu    widgets    1   
The user should be able to select Elements
    Select Menu    elements    1
   

   
The user should be able to add records 

    Click Element    ${webtables_xpath}
    Sleep    1s
    Click Button    ${addbutton_xpath}

    ${count}=    Set Variable    3
    ${usercreated_names}    ${usercreated_emails}=    Entering the details    ${count}

    ${count}=    Get Length    ${usercreated_names}
    Log    ${count}

    ${random_index}=    Evaluate    random.randint(0, ${count}-1)    modules=random

    ${random_name}=    Set Variable    ${usercreated_names}[${random_index}]

    ${updated_name}=    Update Employee    ${random_name}

    Set List Value    ${usercreated_names}    ${random_index}    ${updated_name}

    Delete Employee    