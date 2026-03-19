@QA
Feature: Scoring & Grouping - Additional Scoring

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        Then I expect the elements list "section headers" text to equals a given list "section header list"
        And I expect that the element "nav bar" contains the element "hamburger menu"
        When I select the menu item "Scoring & Grouping" and the submenu "Additional Scoring"

    @PENGDEV-43370
    Scenario: Additional Scoring - UI
        Then I expect the elements list "page sections" text to equals a given list "page sections list"
        And I expect the elements list "table columns titles" text to equals a given list "table columns title list"

    @PENGDEV-43371
    Scenario: Additional Scoring - Edit
        When I expect the elements list "page sections" text to equals a given list "page sections list"
        And I expect the elements list "table columns titles" text to equals a given list "table columns title list"
        And I click on the column "edit button" of the row "network scoring row" that contains the text "espn1"
        And I wait on element "score field" to be displayed
        And I click on the column "score field" of the row "network scoring row" that contains the text "espn1"
        And I wait on element "save button" to be displayed
        And I wait on element "cancel button" to be displayed
        And I click on the column "cancel button" of the row "network scoring row" that contains the text "espn1"
        And I click on the column "edit button" of the row "network scoring row" that contains the text "espn1"
        And I wait on element "score field" to be displayed
        And I click on the column "score field" of the row "network scoring row" that contains the text "espn1"
        And I set "2075" to the inputfield "score field"
        And I wait on element "save and cancel button" to be displayed
        And I click on the column "save button" of the row "network scoring row" that contains the text "espn1"
        Then I expect that element "saved score field" contains the text "2075"
