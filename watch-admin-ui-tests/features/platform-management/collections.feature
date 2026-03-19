@QA
Feature: Platform Management - Collections

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        And I expect the elements list "section headers" text to equals a given list "section header list"
        And I expect that the element "nav bar" contains the element "hamburger menu"
        And I select the menu item "Platform Management" and the submenu "Collections"
        And I wait on element "collection title" for 5000ms to be displayed
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add collection container" is displayed

    @PENGDEV-43311
    Scenario:  Collections - UI
        Then I expect the elements list "input labels" text to equals a given list "input labels list"

    @PENGDEV-43318
    Scenario:  Collections - Add Collection - Type Already Exists
        Then I expect the elements list "input labels" text to equals a given list "input labels list"
        And I complete the inputfield "display name input" with the text "Test Auto Collection - Type"
        And I complete the inputfield "name input" with the text "Test Auto Collection - Type"
        And I complete the inputfield "description field" with the text "Test Auto Collection - Type"
        And I click on the element "type dropdown"
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "types list"
        And I click on the element "dropdown options" that contains the text "Browse"
        And I press "Tab"
        And I wait on element "add collection button" to be displayed
        And I click on the element "add collection button"
        And I wait on element "error message" for 5000ms to be displayed
        And I expect that element "error message" contains the text "collections error"

    @PENGDEV-43315
    Scenario:  Collections - Add Collection - Collection Already Exists
        Then I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add collection container" above to "display name input" element is displayed
        And I complete the inputfield "display name input" with the text "Test Auto Collection"
        And I expect that element "display name input" above to "name input" element is displayed
        And I complete the inputfield "name input" with the text "Test Auto Collection"
        And I expect that element "name input" above to "description field" element is displayed
        And I complete the inputfield "description field" with the text "Test Auto Collection"
        And I click on the element "type dropdown"
        And I wait on element "dropdown options" to be displayed
        And I press "Tab"
        And I wait on element "add collection button" to be displayed
        And I click on the element "add collection button"
        And I wait on element "error message" for 5000ms to be displayed
        And I expect that element "error message" contains the text "collections error"
