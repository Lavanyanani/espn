@QA
Feature: Scoring & Grouping - Catalog Scoring

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        Then I expect the elements list "section headers" text to equals a given list "section header list"
        And I expect that the element "nav bar" contains the element "hamburger menu"
        When I select the menu item "Scoring & Grouping" and the submenu "Catalog Scoring"

    @PENGDEV-43335
    Scenario: Catalog Scoring - UI
        And I wait on element "catalog scoring title" for 5000ms to be displayed
        And I wait on element "table columns titles" for 2000ms to be displayed
        Then I expect the elements list "table columns titles" text to equals a given list "table columns title list"
        And I expect that element "add influencer section" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"

    @PENGDEV-43344
    Scenario: Catalog Scoring - Already Exists
        And I wait on element "catalog scoring title" for 5000ms to be displayed
        And I wait on element "table columns titles" for 2000ms to be displayed
        And I expect the elements list "table columns titles" text to equals a given list "table columns title list"
        And I expect that element "add influencer section" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I wait on element "search by id or title input field" to be displayed
        When I click on the element "search by id or title input field"
        And I set "MLB" to the inputfield "search by id or title input field"
        When I store the element's "first mlb data" text, as "MLB League first text"
        And I click on the element "first mlb data"
        And I wait on element "boost input field" to be displayed
        And I expect that element "search by id or title input field" above to "boost input field" element is displayed
        And I click on the element "boost input field"
        And I set "2000" to the inputfield "boost input field"
        And I wait on element "add influencer button" to be displayed
        And I click on the element "add influencer button"
        Then I wait on element "you cannot add mlb msg" to be displayed
        Then I expect that element's "you cannot add mlb msg" text contains the stored text, as "MLB League first text"
        When I store the element's "catalog scoring name title" text, as "table data name"
        Then I expect that element's "you cannot add mlb msg" text contains the stored text, as "table data name"
        When I store the element's "catalog scoring value title" text, as "table data value"
        Then I expect that element's "you cannot add mlb msg" text contains the stored text, as "table data value"
