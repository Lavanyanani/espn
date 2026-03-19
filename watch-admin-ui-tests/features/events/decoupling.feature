@QA
Feature: Events - Decoupling

    Background:
        Given I am logged in with user "default"
        And I open the watch site with path "event priority path" waiting for "section headers"
        And I expect the elements list "section headers" text to equals a given list "section header list"
        And I expect that the element "nav bar" contains the element "hamburger menu"
        When I select the menu item "Events" and the submenu "Decoupling"
        And I wait on element "decoupling entities table" to be displayed
        Then I expect the elements list "section labels" text to equals a given list "section labels list"
        And I wait on element "add decoupling section" for 5000ms to be displayed

    @PENGDEV-43333
    Scenario:  Add/Delete Decoupling - League
    #TODO: Implement solution using mocks 
        And I wait on element "type dropdown" to be displayed
        And I click on the element "type dropdown"
        And I wait on element "type dropdown options" to be displayed
        And I expect the elements list "type dropdown options" text to equals a given list "type dropdown options list"
        And I click on the element "league option"
        And I wait on element "type dropdown options" to not be displayed
        And I expect that element "search by name input" is displayed
        And I set "MLB" to the inputfield "search by name input"
        And I click on the element "first option"
        #And I click on the element "add decoupling button"
        #And I wait on element "decoupling table remove button" for 5000ms to be displayed
        #And I expect that element "decoupling entities row" has the attribute "id"
        #And I expect that element "decoupling table id" is displayed
        #And I expect that element "decoupling table title" contains the text "MLB"
        #And I expect that element "decoupling table type" contains the text "LEAGUE"
        #And I expect that element "decoupling table remove button" is displayed
        #And I click on the element "decoupling table remove button"
        #And I wait on element "decoupling table remove button" for 5000ms to not be displayed
        #And I expect that element "decoupling entities row" does not have the attribute "id"

    @PENGDEV-43332
    Scenario:  Add/Delete Decoupling - Sport
        And I wait on element "type dropdown" to be displayed
        And I click on the element "type dropdown"
        And I wait on element "type dropdown options" to be displayed
        And I expect the elements list "type dropdown options" text to equals a given list "type dropdown options list"
        And I click on the element "sport option"
        And I wait on element "type dropdown options" to not be displayed
        And I expect that element "search by name input" is displayed
        And I set "baseball" to the inputfield "search by name input"
        And I click on the element "first option"
        #And I click on the element "add decoupling button"
        #And I wait on element "decoupling table remove button" for 5000ms to be displayed
        #And I expect that element "decoupling entities row" has the attribute "id"
        #And I expect that element "decoupling table id" is displayed
        #And I expect that element "decoupling table title" contains the text "Baseball"
        #And I expect that element "decoupling table type" contains the text "SPORT"
        #And I expect that element "decoupling table remove button" is displayed
        #And I click on the element "decoupling table remove button"
        #And I wait on element "decoupling table remove button" for 5000ms to not be displayed
        #And I expect that element "decoupling entities row" does not have the attribute "id"

    @PENGDEV-43351
    Scenario:  Decoupling - Airing_Id - No Event Match
        And I expect that element "selected type" contains the text "AIRING_ID"
        And I expect that element "search by id or title input" is displayed
        When I set "Fexx" to the inputfield "search by id or title input"
        Then I wait on element "search text" for 5000ms to be displayed
        And I expect that element "search text" contains the text "No Event matched"

    @PENGDEV-43322
    Scenario:  Decoupling - UI
        And I expect that element "decoupling input label type" is displayed
        And I expect that element "decoupling input label search by id or title" is displayed

    @PENGDEV-43343
    Scenario: Decoupling - Already Exists - Sport
        And I wait on element "type dropdown" to be displayed
        And I click on the element "type dropdown"
        And I wait on element "type dropdown options" to be displayed
        And I click on the element "sport option"
        And I wait on element "type dropdown options" to not be displayed
        And I expect that element "search by name input" is displayed
        And I complete the inputfield "search by name input" with the text "Water Polo"
        And I click on the element "first option"
        And I click on the element "add decoupling button"
        And I wait on element "error message" for 5000ms to be displayed
        And I expect that element "error message" contains the text "error message text"
