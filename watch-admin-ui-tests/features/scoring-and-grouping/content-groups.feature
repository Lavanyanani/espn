@QA
Feature: Scoring & Grouping - Content Groups

    @PENGDEV-43424
    Scenario: Content Groups - UI
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        And I expect that the element "nav bar" contains the element "hamburger menu"
        When I select the menu item "Scoring & Grouping" and the submenu "Content Groups"
        And I wait on element "content groups title" for 5000ms to be displayed
        And I wait on element "table columns titles" for 2000ms to be displayed
        Then I expect the elements list "table columns titles" text to equals a given list "table columns title list"
        And I expect that element "add content group section" is displayed
        Then I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "input checkbox" contains the text "Available"
