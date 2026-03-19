@QA
Feature: Platform Managment - Rows

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        Then I expect that the element "nav bar" contains the element "hamburger menu"
        When I select the menu item "Platform Management" and the submenu "Rows"
        And I wait on element "rows title" for 5000ms to be displayed
        And I wait on element "search by name or id label" for 5000ms to be displayed

    @PENGDEV-43310
    Scenario: Delete Row - Cannot delete being used
        And I set "QA Test Bucket" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        And I wait on element "qa test bucket delete button" for 5000ms to be displayed
        And I click on the element "qa test bucket delete button"
        And I wait on element "delete module window" for 5000ms to be displayed
        And I expect that element "delete module window message" contains the text "You are about to delete the Bucket ."
        And I expect that element "delete module window second message" contains the text "Are you sure you want to delete this Bucket?"
        And I wait on element "delete and cancel buttons section" for 5000ms to be displayed
        And I wait on element "delete button" for 5000ms to be displayed
        And I click on the element "delete button"
        And I wait on element "error modal window" for 5000ms to be displayed
        Then I expect that element "error modal window" contains the text "Operation cannot be performed. This entry is used in other locations."

    @PENGDEV-43222
    Scenario: Rows - UI
        Then I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add row container" is displayed
        And I expect that element "display name english" is displayed
        And I expect that element "display description" is displayed
        And I expect that element "internal description" is displayed
        And I expect that element "add translations for spanish" is displayed
        And I expect that element "add translations for portuguese" is displayed
        And I expect that element "add translations for dutch" is displayed
        And I expect that element "content limit" is displayed
        And I expect that element "content minimum" is displayed
        And I expect that element "search content" is displayed
        And I expect that element "search content references" is displayed
        And I expect that element "search inline headers" is displayed
        And I expect that element "content sort order" is displayed
        And I expect the elements list "form checkbox" text to equals a given list "form checkbox list"
        And I expect that element "page slicer text" contains the text "Items per page: 40"
        And I expect that the element "slicer records" matches the regular expression "^1 - \d+ of \d+$"
        And I expect that element "slicer arrows" is displayed

    @PENGDEV-43220
    Scenario: Row - Footer - Items per page
        And I expect that element "page slicer text" contains the text "Items per page: 40"
        And I expect that the element "slicer records" matches the regular expression "^1 - 40 of \d+$"
        And I set "60" to the inputfield "range option"
        And I click on the element "range option"
        And I wait on the element "page slicer text" for 5000ms to contain the text "Items per page: 60"
        And I expect that the element "slicer records" matches the regular expression "^1 - 60 of \d+$"

    @PENGDEV-43221
    Scenario: Row - Footer - Page
        Then I expect there is more than one page, otherwise skip the test
        And I store the element's "first row id" text, as "first page id"
        Then I expect that element "page list field" is displayed
        And I expect that element "page list left arrow" is displayed
        And I expect that element "page list rigth arrow" is displayed
        And I expect that element "page" is displayed
        When I click on the element "page" that matches the text "2"
        And I wait on the element "selected page" for 5000ms to contain the text "2"
        Then I expect that element's "first row id" text not to equal the stored text, as "first page id"
        When I move to element "page list left arrow"
        And I click on the element "page list left arrow"
        And I wait on the element "selected page" for 5000ms to contain the text "1"
        Then I expect that element's "first row id" text to equal the stored text, as "first page id"

    @PENGDEV-43221
    Scenario: Row - Footer - Page (Only One Page)
        Then I expect there is only one page, otherwise skip the test
        And I expect that element "page list left arrow" is not displayed
        And I expect that element "page list rigth arrow" is not displayed

    @PENGDEV-43352
    Scenario: Row - Search by Name or ID
        And I wait on element "search by name or id input field" for 5000ms to be displayed
        And I click on the element "search by name or id input field"
        And I set "30" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        And I wait on element "rows entities table" for 5000ms to be displayed
        And I expect either of the columns "{display name column}, {internal description column}" from "rows entities table" table to contain the text "30"
        And I click on the element "search by name or id cross button"
        And I wait on element "rows entities table" for 5000ms to be displayed
        And I set "Test" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        Then I expect either of the columns "{display name column}, {internal description column}" from "rows entities table" table to contain the text "test"

    @PENGDEV-43230
    Scenario: Rows - Expand Row - Row Usages
        And I wait on element "search by name or id input field" for 5000ms to be displayed
        And I click on the element "search by name or id input field"
        And I set "QA Test Bucket" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        And I wait on element "rows entities table" for 5000ms to be displayed
        And I expect either of the columns "{display name column}, {internal description column}" from "rows entities table" table to contain the text "QA Test Bucket"
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        And I wait on element "row detail title" to be displayed
        And I wait on element "row usages title" to be displayed
        And I click on the element "row usages title"
        And I wait on element "row usages table" to be displayed
        And I expect that element "row usages title" above to "row usages title message" element is displayed
        And I expect that the column elements "id reference usages row column" contains the text "row usages default page content id"
        And I expect that the column elements "name reference usages row column" contains the text "row usages default page name id" 
        And I click on the column "name reference usages column" of the row "catalog reference usages row" that contains the text "row usages default page name id"
        And I wait on element "page data version" for 5000ms to be displayed
        Then I expect the url to contain "platform management page"
        And I expect that the element "platform page container section" contains the element "qa test bucket container row"
        And I wait on element "qa test bucket container row" for 5000ms to be displayed

    @PENGDEV-43228
    Scenario: Rows - Expand Row-Row Detail_Add Content
        And I wait on element "search by name or id input field" for 5000ms to be displayed
        And I click on the element "search by name or id input field"
        And I set "Test Auto Row" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        And I wait on element "rows entities table" for 5000ms to be displayed
        And I expect either of the columns "{display name column}, {internal description column}" from "rows entities table" table to contain the text "Test Auto Row"
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        And I wait on element "row detail" for 5000ms to be displayed
        And I wait on element "row usages" for 5000ms to be displayed
        And I wait on element "row detail header" for 5000ms to be displayed
        And I wait on element "row detail add content reference button" for 5000ms to be displayed
        And I wait on element "row detail add content button" for 5000ms to be displayed
        And I wait on element "row detail edit detail button" for 5000ms to be displayed
        And I click on the element "row detail add content button"
        And I wait on element "add content search field" for 5000ms to be displayed
        And I set "Away" to the inputfield "add content search field"
        And I wait on element "add content first checkbox" for 5000ms to be displayed
        And I click on the element "add content first checkbox"
        And I wait on element "add content close button" for 5000ms to be displayed
        And I click on the element "add content close button"
        And I wait on element "row detail add content button" for 5000ms to be displayed
        And I click on the element "row detail add content button"
        And I expect that element "add content search field" above to "add content toggle bar" element is displayed
        And I wait on element "add content live toggle bar" for 5000ms to be displayed
        And I wait on element "add content upcoming toggle bar" for 5000ms to be displayed
        And I wait on element "add content replay toggle bar" for 5000ms to be displayed
        And I wait on element "add content VOD toggle bar" for 5000ms to be displayed
        And I wait on element "add content search field" for 5000ms to be displayed
        And I set "Away" to the inputfield "add content search field"
        And I wait on element "add content first checkbox" for 5000ms to be displayed
        And I click on the element "add content first checkbox"
        And I wait on element "add content save button" for 5000ms to be displayed
        And I click on the element "add content save button"
        And I wait on element "added content away1" for 5000ms to be displayed
        And I wait on element "row detail add content button" for 5000ms to be displayed
        And I click on the element "row detail add content button"
        And I wait on element "add content replay toggle bar" for 5000ms to be displayed
        And I click on the element "add content replay toggle bar"
        And I wait on element "add content VOD toggle bar" for 5000ms to be displayed
        And I click on the element "add content VOD toggle bar"
        And I wait on element "add content live toggle bar" for 5000ms to be displayed
        And I wait on element "add content upcoming toggle bar" for 5000ms to be displayed
        And I wait on element "add content live toggle bar" for 5000ms to be displayed
        And I click on the element "add content live toggle bar"
        And I wait on element "add content upcoming toggle bar" for 5000ms to be displayed
        And I click on the element "add content upcoming toggle bar"
        And I set "Away" to the inputfield "add content search field"
        And I wait on element "add content first checkbox" for 5000ms to be displayed
        And I click on the element "add content first checkbox"
        And I wait on element "add content save button" for 5000ms to be displayed
        And I click on the element "add content save button"
        And I wait on element "added content away2" for 5000ms to be displayed
        And I wait on element "add content remove button" for 5000ms to be displayed
        And I click on the column "add content remove button" of the row "catalog entities row" that contains the text "AWAY"
        And I wait on element "rows entities table" for 5000ms to be displayed
        And I wait on element "added content away1" to not be displayed
        And I wait on element "add content remove button" for 5000ms to be displayed
        And I click on the column "add content remove button" of the row "catalog entities row" that contains the text "AWAY"
        And I wait on element "rows entities table" for 5000ms to be displayed
        Then I wait on element "added content away2" to not be displayed
