@QA
Feature: Events - Priority

    Background:
        Given I am logged in with user "default"
        And I open the watch site with path "event priority path" waiting for "section headers"
        And I wait on element "spinner" to not be displayed

    @PENGDEV-43473
    Scenario: Edition
        And I expect that the element "nav bar" contains the element "hamburger menu"
        And I expect that element "espn logo" is displayed
        And I expect that element "title" is displayed
        And I expect that element "title" contains the text "WatchESPN Admin QA"
        And I expect that element "country edition" contains the text "United States"
        When I click on the element "country edition"
        And I wait on element "country edition container" to be displayed
        Then I expect the elements list "country edition list" text to equals a given list "country list" in any order
        And I click on the element "deportes option"
        And I wait on element "event priority container" to be displayed
        And I expect that element "country edition" contains the text "Deportes"
        And I expect that element "country edition container" is not displayed
        And I wait on element "section headers" for 5000ms to be displayed
        And I expect the elements list "section headers" text to equals a given list "section header list"
        And I click on the element "country edition"
        And I wait on element "country edition container" to be displayed
        And I click on the element "united states option"
        And I wait on element "event priority container" to be displayed
        And I wait on element "section headers" to be displayed
        And I expect the elements list "section headers" text to equals a given list "section header list"
        And I expect that element "country edition" contains the text "United States"
        And I expect that element "country edition container" is not displayed

    @PENGDEV-43414
    Scenario: No Event Matched
        And I expect that element "add event container" is displayed
        And I expect that the element "add event container" contains the element "search by id or title input"
        When I complete the inputfield "search by id or title input" with the text "Fex"
        Then I wait on element "search text" for 5000ms to be displayed
        And I expect that element "search text" contains the text "No Event matched"


    @PENGDEV-43181
    Scenario: UI
        And I expect the elements list "section headers" text to equals a given list "section header list"
        And I expect the elements list "section labels" text to equals a given list "section labels list"

    @PENGDEV-43341
    Scenario: Already Exists
        And I expect that element "add event container" is displayed
        And I expect that the element "add event container" contains the element "search by id or title input"
        When I complete the inputfield "search by id or title input" with the text "Home"
        Then I wait on element "search text" for 5000ms to be displayed
        And I move to element "search text"
        And I click on the element "search text"
        And I expect that element "section dropdown" is displayed
        And I click on the element "section dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I move to element "editorial overrides option"
        And I click on the element "editorial overrides option"
        And I wait on element "editorial overrides option" to not be displayed
        And I click on the element "add event button"
        And I wait on element "add event error message" for 5000ms to be displayed
        And I expect that element "add event error message" contains the text "error message"
