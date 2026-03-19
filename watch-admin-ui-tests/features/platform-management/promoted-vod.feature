@QA
Feature: Platform Managment - Promoted VOD

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        And I select the menu item "Platform Management" and the submenu "Promoted VOD"
        And I wait on element "promoted vod title" for 5000ms to be displayed
        Then I expect the elements list "table columns labels" text to equals a given list "table columns labels list" in any order
        And I expect that element "add promoted vod container" is displayed

    @PENGDEV-43374
    Scenario:  Promoted VOD - UI
        And I expect the elements list "input labels" text to equals a given list "input labels list"

    @PENGDEV-43377
    Scenario:  Promoted VOD - Already Exists
        And I expect that element "search by id input" is displayed
        And I complete the inputfield "search by id input" with the text "1af94b9d-c975-4051-9bd9-eb03a23d47b7"
        And I wait on element "search text" for 5000ms to be displayed
        And I click on the element "search text"
        And I expect that element "add to bucket by id or name" is displayed
        And I complete the inputfield "add to bucket by id or name" with the text "QA Test Bucket"
        And I click on the element "search text"
        And I wait on element "selected bucket" for 5000ms to be displayed
        And I complete the inputfield "score content input" with the text "0"
        And I expect that element "is active checkbox" is displayed
        And I click on the element "is active checkbox"
        And I expect that element "add promoted vod button" is displayed
        And I click on the element "add promoted vod button"
        And I wait on element "error message" for 5000ms to be displayed
        And I expect that element "error message" contains the text "This Listing already appears."
        And I click on the element "close message box"
        And I expect that element "error message" is not displayed
