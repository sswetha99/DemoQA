*** Settings ***
Resource    test_keywords.robot
Test Teardown    Close Browser



*** Test Cases ***
TC01
    When select Demosite
    When select Widgets
    When select Web Tables