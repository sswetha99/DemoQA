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
    
   Select Menu    ${widget_xpath}    ${elements_xpath}

   
The user should be able to add records 

    
    Wait Until Keyword Succeeds   2x   2    Click Element    ${webtables_xpath}
    Sleep    1s
    Click Button    ${addbutton_xpath}

    ${count}=    Get Length    ${firstName}
    Log    ${count}

    Set Global Variable    ${count}

    Entering the details    ${count}

    Update Employee Salary   ${name}    ${updated_salary}

    Sleep    2s


    Delete Created Records    ${count}     #testing
    
    
  