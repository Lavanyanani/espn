@QA
Feature: Platform Management - Headers

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        Then I expect the elements list "section headers" text to equals a given list "section header list"
        And I expect that the element "nav bar" contains the element "hamburger menu"
        When I select the menu item "Platform Management" and the submenu "Headers"
        And I wait on element "headers title" for 5000ms to be displayed

    @PENGDEV-43206
    Scenario:  Headers - UI
        And I wait on element "search by name or id label" for 5000ms to be displayed
        Then I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add header container" is displayed
        Then I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "page slicer text" contains the text "Items per page: 40"
        And I expect that the element "slicer records" matches the regular expression "^1 - \d+ of \d+$"
        And I expect that element "slicer arrows" is displayed
        
    @PENGDEV-43194
    Scenario:  Headers - UI Header Expand
        And I wait on element "menu labels" to not be displayed
        And I wait on element "unchecked inline header id arrow" to be enabled
        And I move to element "unchecked inline header id arrow"
        And I click on the element "unchecked inline header id arrow"
        And I wait on element "header details label" to be displayed
        And I wait on element "content identifier label" to be displayed
        And I wait on element "artwork urls title image" to be displayed
        And I wait on element "artwork urls logo image" to be displayed
        And I wait on element "artwork urls tablet background" to be displayed
        And I wait on element "artwork urls slim background" to be displayed
        And I wait on element "artwork urls ott background" to be displayed
        And I wait on element "artwork urls web background" to be displayed
        And I wait on element "artwork urls handset background" to be displayed
        And I wait on element "translation language" to be displayed
        And I wait on element "translation display name" to be displayed
        And I wait on element "translation description" to be displayed
        And I wait on element "translation subtitle" to be displayed
        And I wait on element "translation secondary subtitle" to be displayed
        And I wait on element "translation button override text" to be displayed

    @PENGDEV-43355
    Scenario:  Headers - No records to display
        Then I wait on element "search by name or id search bar" for 5000ms to be displayed
        And I set "Big 11" to the inputfield "search by name or id search bar"
        And I wait on element "no records to display message" for 5000ms to be displayed

    @PENGDEV-43905
    Scenario: Headers - Delete Inline Header
        And I wait on element "search by name or id search bar" for 5000ms to be displayed
        And I set "Test Auto Inline Header" to the inputfield "search by name or id search bar"
        And I wait on element "search by name or id cross button" for 5000ms to be displayed
        And I wait on element "test auto inline header delete button" for 5000ms to be displayed
        And I click on the element "test auto inline header delete button"
        And I wait on element "delete module window" for 5000ms to be displayed
        And I expect that element "delete module window message" contains the text "Are you sure you want to delete: Test Auto Inline Header."
        And I wait on element "delete and cancel buttons section" to be displayed
        And I wait on element "delete button" to be displayed
        # And I click on the element "delete button"
        # And I set "Test Auto Inline Header" to the inputfield "search by name or id search bar"
        # And I wait on element "search by name or id cross button" to be displayed
        # Then I expect that element "test auto inline header table element" is not displayed

    @PENGDEV-43197
    Scenario: Headers - Search by Name or ID
        And I wait on element "search by name or id search bar" for 5000ms to be displayed
        And I click on the element "search by name or id search bar"
        And I set "30" to the inputfield "search by name or id search bar"
        And I wait on element "search by name or id cross button" to be displayed
        And I wait on element "headers entities table" for 5000ms to be displayed
        And I expect the column "{display name column}" from "headers entities table" table to contain the text "30"
        And I click on the element "search by name or id cross button"
        And I wait on element "headers entities table" for 5000ms to be displayed
        And I set "Test" to the inputfield "search by name or id search bar"
        And I wait on element "search by name or id cross button" to be displayed
        Then I expect the column "{display name column}" from "headers entities table" table to contain the text "test"

    @PENGDEV-43309
    Scenario:  Headers - Delete Header - Cannot delete while in use
        And I wait on element "search by name or id search bar" for 5000ms to be displayed
        And I click on the element "search by name or id search bar"
        And I set "Big 12 Now" to the inputfield "search by name or id search bar"
        And I wait on element "search by name or id cross button" to be displayed
        And I wait on element "headers entities table" for 5000ms to be displayed
        When I click on the column "delete row button" of the row "catalog entities row" that contains the text "Big 12 Now"
        And I wait on element "delete modal window" for 5000ms to be displayed
        And I wait on element "Big 12 delete modal window message" for 5000ms to be displayed
        And I wait on element "delete and cancel buttons section" for 5000ms to be displayed
        And I wait on element "delete button" for 5000ms to be displayed
        And I click on the element "delete button"
        Then I wait on element "error message" for 5000ms to be displayed
        And I expect that element "error message" contains the text "error message text"
