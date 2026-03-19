@QA
Feature: Platform Managment - Content - References

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        And I expect the elements list "section headers" text to equals a given list "section header list"
        And I expect that the element "nav bar" contains the element "hamburger menu"
        And I select the menu item "Platform Management" and the submenu "Content References"
        And I wait on element "headers title" for 5000ms to be displayed
        And I wait on element "search by name or id label" for 5000ms to be displayed

    @PENGDEV-43357
    Scenario: No records to display
        And I set "XXX" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        And I expect that the element "table body" contains the element "error message"
        Then I expect that element "error message" matches the text "No records to display"

    @PENGDEV-43263
    Scenario: Content References - UI
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        Then I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "page slicer text" contains the text "Items per page: 40"
        And I expect that the element "slicer records" matches the regular expression "^1 - \d+ of \d+$"
        And I expect that element "slicer arrows" is displayed

    @PENGDEV-43268
    Scenario: Content References - UI - Expand - Content Reference Detail
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        Then I wait on element "expanded first row" for 5000ms to be displayed
        And I wait on element "content reference detail tab" to be displayed
        And I wait on element "content reference usages tab" to be displayed
        And I expect that element "content reference detail tab" above to "source url column" element is displayed
        And I wait on element "fetchable coulmn" to be displayed

    @PENGDEV-43353
    Scenario: Content References - Search by Name or ID
        And I wait on element "search by name or id input field" for 5000ms to be displayed
        And I click on the element "search by name or id input field"
        And I set "30" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        And I expect either of the columns "{id column}, {name column}" from "content reference table" table to contain the text "30"
        And I click on the element "search by name or id cross button"
        And I wait on element "content reference table" for 5000ms to be displayed
        And I set "test" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        Then I expect the column "{name column}" from "content reference table" table to contain the text "test"
    
    @PENGDEV-43271
    Scenario:  Content References - UI - Expand - Content Reference Usages
        And I wait on element "search by name or id input field" for 5000ms to be displayed
        And I click on the element "search by name or id input field"
        And I set "input text value" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        Then I expect the column "name column" from "content reference table" table to contain the text "input text value"
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        And I wait on element "expanded first row" for 5000ms to be displayed
        And I wait on element "content reference detail tab" to be displayed
        And I wait on element "content reference usages tab" to be displayed
        When I click on the element "content reference usages tab"
        And I expect that element "content reference usages tab" above to "content reference in rows" element is displayed
        And I wait on element "row id title column" to be displayed
        And I wait on element "row name id title column" to be displayed
        And I expect that the column elements "id reference usages row column" contains the text "content refrence usages row id"
        And I expect that the column elements "name reference usages row column" contains the text "content refrence usages row name id"
        And I click on the column "name reference usages column" of the row "catalog reference usages row" that contains the text "content refrence usages row name id"
        Then I expect the url to contain "content reference usages regex path"

    @PENGDEV-43267
    Scenario: Content References - Add CR - Video (Clips)
    #TODO: Remove Deletion steps WAA-2
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add content reference label" above to "add content reference's name input" element is displayed
        And I complete the inputfield "add content reference's name input" with the text "Test Auto CR - Video"
        And I expect that element "add content reference's name input" above to "add content reference listings type" element is displayed
        And I click on the element "add content reference listings type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content reference type list"
        And I click on the element "dropdown options" that contains the text "Video (Short-form VOD)"
        And I expect that element "add content reference listings type" above to "add content reference query type" element is displayed
        And I click on the element "add content reference query type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content query type list"
        And I click on the element "dropdown options" that contains the text "1 - Individual Asset (Enter Media/Airing ID)"
        And I expect that element "add content reference query type" above to "add content reference content type" element is displayed
        And I click on the element "add content reference content type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content reference content type list"
        And I click on the element "dropdown options" that contains the text "Clips (Scribe)"
        And I expect that element "add content reference content type" above to "add content reference enter scribe id" element is displayed
        And I complete the inputfield "add content reference enter scribe id" with the text "scribe id"
        And I expect that element "add content reference enter scribe id" above to "add content reference create button" element is displayed
        And I wait on element "add content reference create button" for 5000ms to be displayed
        And I click on the element "add content reference create button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        And I expect that element "first created row" contains the text "Test Auto CR - Video"
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I wait on element "source url column" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I wait on element "source url field" for 5000ms to be displayed
        Then I wait on element "checkmark fetchable field" for 5000ms to be displayed
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "delete content button" to be displayed
        And I click on the column "delete content button" of the row "content entries row" that contains the text "Test Auto CR - Video"
        And I wait on element "delete module window" for 8000ms to be displayed 
        And I expect that element "delete button" is displayed
        And I click on the element "delete button"
        Then I expect that element "delete module window" becomes not displayed

    @PENGDEV-43270
    Scenario: Content Reference - Add CR - Listing (Upcoming)
    #TODO: Remove Deletion steps WAA-2
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add content reference label" above to "add content reference's name input" element is displayed
        And I complete the inputfield "add content reference's name input" with the text "Test Auto CR - Upcoming"
        And I expect that element "add content reference's name input" above to "add content reference listings type" element is displayed
        And I click on the element "add content reference listings type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content reference type list"
        And I click on the element "dropdown options" that contains the text "Listings"
        And I expect that element "add content reference listings type" above to "add content reference query type" element is displayed
        And I click on the element "add content reference query type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content query type list"
        And I click on the element "dropdown options" that contains the text "1 - Individual Asset (Enter Media/Airing ID)"
        And I expect that element "add content reference query type" above to "add content reference content type" element is displayed
        And I click on the element "add content reference content type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content reference content type list"
        And I click on the element "dropdown options" that contains the text "Upcoming Only"
        And I expect that element "add content reference content type" above to "add content reference enter media" element is displayed
        And I complete the inputfield "add content reference enter media" with the text "airing id"
        And I expect that element "add content reference enter media" above to "add content reference create button" element is displayed
        And I wait on element "add content reference create button" for 5000ms to be displayed
        And I click on the element "add content reference create button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        And I expect that element "first created row" contains the text "Test Auto CR - Upcoming"
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I wait on element "source url column" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I wait on element "upcoming source url" for 5000ms to be displayed
        Then I wait on element "checkmark fetchable field" for 5000ms to be displayed
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "delete content button" to be displayed
        And I click on the column "delete content button" of the row "content entries row" that contains the text "Test Auto CR - Upcoming"
        And I wait on element "delete module window" for 8000ms to be displayed 
        And I expect that element "delete button" is displayed
        And I click on the element "delete button"
        Then I expect that element "delete module window" becomes not displayed

    @PENGDEV-43269
    Scenario: Content References - Add CR - Listing (On-Demand/VOD)
    #TODO: Remove Deletion steps WAA-2
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add content reference label" above to "add content reference's name input" element is displayed
        And I complete the inputfield "add content reference's name input" with the text "Test Auto CR - VOD"
        And I expect that element "add content reference's name input" above to "add content reference listings type" element is displayed
        And I click on the element "add content reference listings type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content reference type list"
        And I click on the element "dropdown options" that contains the text "Listings"
        And I expect that element "add content reference listings type" above to "add content reference query type" element is displayed
        And I click on the element "add content reference query type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content query type list"
        And I click on the element "dropdown options" that contains the text "1 - Individual Asset (Enter Media/Airing ID)"
        And I expect that element "add content reference query type" above to "add content reference content type" element is displayed
        And I click on the element "add content reference content type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content reference content type list"
        And I click on the element "dropdown options" that contains the text "On-Demand/VOD"
        And I expect that element "add content reference content type" above to "add content reference enter media" element is displayed
        And I complete the inputfield "add content reference enter media" with the text "add content reference airing VOD id"
        And I expect that element "add content reference enter media" above to "add content reference create button" element is displayed
        And I wait on element "add content reference create button" for 5000ms to be displayed
        And I click on the element "add content reference create button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        And I expect that element "first created row" contains the text "Test Auto CR - VOD"
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I wait on element "source url column" to be displayed
        And I wait on element "content reference detail tab" to be displayed
        And I wait on element "VOD source url" to be displayed
        Then I wait on element "checkmark fetchable field" to be displayed
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "delete content button" to be displayed
        And I click on the column "delete content button" of the row "content entries row" that contains the text "Test Auto CR - VOD"
        And I wait on element "delete module window" for 8000ms to be displayed 
        And I expect that element "delete button" is displayed
        And I click on the element "delete button"
        Then I expect that element "delete module window" becomes not displayed

    @PENGDEV-43264
    Scenario: Content References - Add CR - Listing (L/U)
    #TODO: Remove Deletion steps WAA-2
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add content reference label" above to "add content reference's name input" element is displayed
        And I complete the inputfield "add content reference's name input" with the text "Test Auto CR - L/U"
        And I expect that element "add content reference's name input" above to "add content reference listings type" element is displayed
        And I click on the element "add content reference listings type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content reference type list"
        And I click on the element "dropdown options" that contains the text "Listings"
        And I expect that element "add content reference listings type" above to "add content reference query type" element is displayed
        And I click on the element "add content reference query type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content query type list"
        And I click on the element "dropdown options" that contains the text "1 - Individual Asset (Enter Media/Airing ID)"
        And I expect that element "add content reference query type" above to "add content reference content type" element is displayed
        And I click on the element "add content reference content type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content reference content type list"
        And I click on the element "dropdown options" that contains the text "Live/Upcoming"
        And I expect that element "add content reference content type" above to "add content reference enter media" element is displayed
        And I complete the inputfield "add content reference enter media" with the text "add content reference live upcoming id"
        And I expect that element "add content reference enter media" above to "add content reference create button" element is displayed
        And I wait on element "add content reference create button" for 5000ms to be displayed
        And I click on the element "add content reference create button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        And I expect that element "first created row" contains the text "Test Auto CR - L/U"
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I wait on element "source url column" to be displayed
        And I wait on element's text "content reference usages tab" to not be empty
        And I wait on element "content reference detail tab" to be displayed
        And I wait on element "live upcoming source url" to be displayed
        Then I wait on element "checkmark fetchable field" to be displayed

    @PENGDEV-43273
    Scenario: Content References - Edit CR
        And I wait on element "search by name or id input field" for 5000ms to be displayed
        And I click on the element "search by name or id input field"
        And I set "Test Auto CR - L/U" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        And I expect the column "name column" from "content reference table" table to contain the text "Test Auto CR - L/U"
        And I click on the column "edit content button" of the row "content entries row" that contains the text "Test Auto CR - L/U"
        And I wait on element "edit content window" for 5000ms to be displayed
        And I expect that element "edit content reference window title" above to "edit content reference name field" element is displayed
        And I wait on element "edit content reference close button" to be displayed
        And I click on the element "edit content reference close button"
        And I expect that element "edit content window" becomes not displayed
        And I click on the column "edit content button" of the row "content entries row" that contains the text "Test Auto CR - L/U"
        And I wait on element "edit content window" for 5000ms to be displayed
        And I expect that element "edit content reference window title" above to "edit content reference name field" element is displayed
        And I set "Test Auto CR - L/U 01" to the inputfield "edit content reference name field"
        And I click on the element "edit content reference close button"
        And I expect that element "edit content window" becomes not displayed
        And I click on the column "edit content button" of the row "content entries row" that contains the text "Test Auto CR - L/U"
        And I wait on element "edit content window" for 5000ms to be displayed
        And I expect that element "edit content reference window title" above to "edit content reference name field" element is displayed
        And I set "Test Auto CR - L/U 01" to the inputfield "edit content reference name field"
        And I wait on element "edit content reference source url" for 5000ms to be displayed
        And I press "Tab"
        And I add "source url endpoint parameter" to the inputfield "edit content reference source url"
        And I wait on element "edit content reference save button" to be displayed
        And I click on the element "edit content reference save button"
        And I expect that element "edit content window" becomes not displayed
        And I wait on element "spinner" to not be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        And I expect that element "first created row" contains the text "Test Auto CR - L/U 01"
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        And I wait on element's text "content reference usages tab" to not be empty
        And I move to element "content reference detail tab"
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I expect that element "source url value" contains the text "source url endpoint parameter"
        #TODO Remove undo steps 
        And I wait on element "first row arrow" for 5000ms to be displayed
        And I click on the element "first row arrow"
        And I wait on element's text "content reference usages tab" to not be empty
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I move to element "content reference detail tab"
        And I click on the column "edit content button" of the row "content entries row" that contains the text "Test Auto CR - L/U 01"
        And I wait on element "edit content window" for 5000ms to be displayed
        And I expect that element "edit content reference window title" above to "edit content reference name field" element is displayed
        And I set "Test Auto CR - L/U" to the inputfield "edit content reference name field"
        And I wait on element "edit content reference source url" for 5000ms to be displayed
        And I press "Tab"
        And I set "source url default endpoint data" to the inputfield "edit content reference source url"
        And I wait on element "edit content reference save button" to be displayed
        And I click on the element "edit content reference save button"
        And I expect that element "edit content window" becomes not displayed
        Then I wait on element "spinner" to not be displayed

    @PENGDEV-43274
    Scenario: Content References - Delete CR
        And I complete the inputfield "search by name or id input field" with the text "Test Auto CR - L/U"
        And I wait on element "search by name or id cross button" to be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        And I expect the column "name column" from "content reference table" table to contain the text "Test Auto CR - L/U"
        And I click on the column "delete content button" of the row "content entries row" that contains the text "Test Auto CR - L/U"
        And I wait on element "delete module window" for 5000ms to be displayed
        And I expect that element "delete module window message" contains the text "You are about to delete Test Auto CR - L/U. Are you sure you want to delete this Content Reference?"
        And I expect that element "delete and cancel buttons section" is displayed
        And I expect that element "cancel button" is displayed
        And I click on the element "cancel button"
        And I expect that element "delete module window" becomes not displayed
        And I click on the column "delete content button" of the row "content entries row" that contains the text "Test Auto CR - L/U"
        And I expect that element "delete module window message" contains the text "You are about to delete Test Auto CR - L/U. Are you sure you want to delete this Content Reference?"
        And I expect that element "delete and cancel buttons section" is displayed
        And I expect that element "delete button" is displayed
        And I click on the element "delete button"
        Then I expect that element "delete module window" becomes not displayed
    
    @PENGDEV-43285
    Scenario: Content References - Query Builder - Add CR (Upcoming)
    #TODO: Remove Deletion steps WAA-2
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add content reference label" above to "add content reference's name input" element is displayed
        And I complete the inputfield "add content reference's name input" with the text "Test Auto CR - QueryB - Upcoming"
        And I expect that element "add content reference's name input" above to "add content reference listings type" element is displayed
        When I click on the element "add content reference listings type"
        And I wait on element "field dropdown" for 8000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        Then I expect the elements list "dropdown options" text to equals a given list "add content reference type list"
        When I click on the element "dropdown options" that contains the text "Listings"
        Then I expect that element "add content reference listings type" above to "add content reference query type" element is displayed
        And I click on the element "add content reference query type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content query type list"
        And I click on the element "dropdown options" that contains the text "2 - Multiple Assets (Query Builder)"
        And I expect that element "launch query builder button" is displayed
        When I click on the element "launch query builder button"
        And I wait on element "query builder window" for 5000ms to be displayed
        Then I expect that element "query builder title" above to "choose category title" element is displayed
        And I wait on element "category search field" to be displayed
        And I click on the element "category search field"
        And I complete the inputfield "category search field" with the text "NFL"
        And I click on the element "first option"
        And I expect that element "choose category add button" is displayed
        And I click on the element "choose category add button"
        And I expect that element "added category data" is displayed
        And I expect that element "choose category add button" above to "added category data" element is displayed
        And I expect that element "select status title" is displayed
        And I expect that element "select status title" above to "select status label" element is displayed
        And I click on the element "select status label"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "Upcoming"
        And I expect that element "apply filters title" is displayed
        Then I expect that element "apply filters title" above to "filter types dropdown" element is displayed
        And I click on the element "filter types dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I click on the element "dropdown options" that contains the text "Only Events"
        And I expect that element "filter types dropdown" above to "filter packages dropdown" element is displayed
        And I click on the element "filter packages dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I click on the element "dropdown options" that contains the text "Only ESPN+"
        And I expect that element "filter languages dropdown" is displayed
        And I click on the element "filter languages dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "Only English"
        Then I expect that element "filter languages dropdown" above to "season number input field" element is displayed
        And I expect that element "sorting and limits title" is displayed
        And I expect that element "sorting and limits title" above to "limit within next n days label" element is displayed
        And I click on the element "limit within next n days label"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "14"
        Then I expect that element "limit within next n days label" above to "results size dropdown" element is displayed
        And I expect that element "default result size" is displayed
        And I wait on element "preview url query box" for 5000ms to be displayed
        And I wait on the element "preview url query box" for 5000ms to contain the text "https://pcc.api."
        When I store the element's "preview url query box" text, as "query upcoming url source"
        And I expect that element "query builder close button" is displayed
        And I expect that element "query builder generate button" is displayed
        When I click on the element "query builder generate button"
        And I expect that element "query builder window" becomes not displayed
        And I wait on element "spinner" to not be displayed
        Then I expect the url to contain "content reference page path"
        And I wait on element "add content reference create button" for 5000ms to be displayed
        When I click on the element "add content reference create button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        Then I expect that element "first created row" contains the text "Test Auto CR - QueryB - Upcoming"
        And I wait on element "first row arrow" for 5000ms to be displayed
        When I click on the element "first row arrow"
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I move to element "content reference detail tab"
        And I wait on element's text "content reference usages tab" to not be empty
        And I wait on element "source url column" to be displayed
        And I wait on element "content reference detail tab" to be displayed
        And I wait on element "query upcoming source url" to be displayed
        Then I wait on element "checkmark fetchable field" to be displayed
        And I wait on element "query source url" for 5000ms to be displayed
        Then I expect that element's "query source url" text contains the stored text, as "query upcoming url source"
        And I expect that element "query source url" contains the text "rows=50"
        And I expect that element "query source url" contains the text "Packages=ESPN_PLUS"
        And I expect that element "query source url" contains the text "contentType=event"
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "delete content button" to be displayed
        And I click on the column "delete content button" of the row "content entries row" that contains the text "Test Auto CR - QueryB - Upcoming"
        And I wait on element "delete module window" for 8000ms to be displayed 
        And I expect that element "delete button" is displayed
        And I click on the element "delete button"
        Then I expect that element "delete module window" becomes not displayed

    @PENGDEV-43284
    Scenario: Content References - Query Builder - Add CR (Live)
    #TODO: Remove Deletion steps WAA-2
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add content reference label" above to "add content reference's name input" element is displayed
        And I complete the inputfield "add content reference's name input" with the text "Test Auto CR - QueryB - Live"
        And I expect that element "add content reference's name input" above to "add content reference listings type" element is displayed
        When I click on the element "add content reference listings type"
        And I wait on element "field dropdown" for 8000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        Then I expect the elements list "dropdown options" text to equals a given list "add content reference type list"
        When I click on the element "dropdown options" that contains the text "Listings"
        Then I expect that element "add content reference listings type" above to "add content reference query type" element is displayed
        And I click on the element "add content reference query type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content query type list"
        And I click on the element "dropdown options" that contains the text "2 - Multiple Assets (Query Builder)"
        And I expect that element "launch query builder button" is displayed
        When I click on the element "launch query builder button"
        And I wait on element "query builder window" for 5000ms to be displayed
        Then I expect that element "query builder title" above to "choose category title" element is displayed
        And I wait on element "category search field" to be displayed
        And I click on the element "category search field"
        And I complete the inputfield "category search field" with the text "NFL"
        And I click on the element "first option"
        And I expect that element "choose category add button" is displayed
        And I click on the element "choose category add button"
        And I expect that element "added category data" is displayed
        And I expect that element "choose category add button" above to "added category data" element is displayed
        And I expect that element "select status title" is displayed
        And I expect that element "select status title" above to "select status label" element is displayed
        And I click on the element "select status label"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "Live"
        And I expect that element "apply filters title" is displayed
        Then I expect that element "apply filters title" above to "filter types dropdown" element is displayed
        And I click on the element "filter types dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I click on the element "dropdown options" that contains the text "Only Events"
        And I expect that element "filter types dropdown" above to "filter packages dropdown" element is displayed
        And I click on the element "filter packages dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I click on the element "dropdown options" that contains the text "Only ESPN+"
        And I expect that element "filter languages dropdown" is displayed
        And I click on the element "filter languages dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "All Languages"
        And I expect that element "filter languages dropdown" above to "season number input field" element is displayed
        Then I expect that element "season number input field" above to "include re-airs checkbox" element is displayed
        And I expect that element "include re-airs checkbox" is displayed
        And I click on the element "include re-airs checkbox"
        And I expect that element "sorting and limits title" is displayed
        And I expect that element "sorting and limits title" above to "results size dropdown" element is displayed
        And I click on the element "results size dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "10"
        And I wait on element "preview url query box" for 5000ms to be displayed
        And I wait on the element "preview url query box" for 5000ms to contain the text "https://pcc.api."
        When I store the element's "preview url query box" text, as "query live source url source"
        And I expect that element "query builder close button" is displayed
        And I expect that element "query builder generate button" is displayed
        And I click on the element "query builder generate button"
        And I expect that element "query builder window" becomes not displayed
        And I wait on element "spinner" to not be displayed
        Then I expect the url to contain "content reference page path"
        And I wait on element "add content reference create button" for 5000ms to be displayed
        When I click on the element "add content reference create button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        Then I expect that element "first created row" contains the text "Test Auto CR - QueryB - Live"
        And I wait on element "first row arrow" for 5000ms to be displayed
        When I click on the element "first row arrow"
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I move to element "content reference detail tab"
        And I wait on element's text "content reference usages tab" to not be empty
        And I wait on element "source url column" to be displayed
        And I wait on element "content reference detail tab" to be displayed
        And I wait on element "query source url" for 5000ms to be displayed
        Then I expect that element's "query source url" text contains the stored text, as "query live source url source"
        And I expect that element "query source url" contains the text "rows=10"
        And I expect that element "query source url" contains the text "Packages=ESPN_PLUS"
        And I expect that element "query source url" contains the text "contentType=event"
        Then I wait on element "checkmark fetchable field" to be displayed
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "delete content button" to be displayed
        And I click on the column "delete content button" of the row "content entries row" that contains the text "Test Auto CR - QueryB - Live"
        And I wait on element "delete module window" for 8000ms to be displayed 
        And I expect that element "delete button" is displayed
        And I click on the element "delete button"
        Then I expect that element "delete module window" becomes not displayed

    @PENGDEV-43279
    Scenario: Content References - Query Builder - Add CR (L/U)
    #TODO: Remove Deletion steps WAA-2
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add content reference label" above to "add content reference's name input" element is displayed
        And I complete the inputfield "add content reference's name input" with the text "Test Auto CR - QueryB - L/U"
        And I expect that element "add content reference's name input" above to "add content reference listings type" element is displayed
        When I click on the element "add content reference listings type"
        And I wait on element "field dropdown" for 8000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        Then I expect the elements list "dropdown options" text to equals a given list "add content reference type list"
        When I click on the element "dropdown options" that contains the text "Listings"
        Then I expect that element "add content reference listings type" above to "add content reference query type" element is displayed
        And I click on the element "add content reference query type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content query type list"
        And I click on the element "dropdown options" that contains the text "2 - Multiple Assets (Query Builder)"
        And I expect that element "launch query builder button" is displayed
        When I click on the element "launch query builder button"
        And I wait on element "query builder window" for 5000ms to be displayed
        Then I expect that element "query builder title" above to "choose category title" element is displayed
        And I wait on element "category search field" to be displayed
        And I click on the element "category search field"
        And I complete the inputfield "category search field" with the text "NFL"
        And I click on the element "first option"
        And I expect that element "choose category add button" is displayed
        And I click on the element "choose category add button"
        And I expect that element "added category data" is displayed
        And I expect that element "choose category add button" above to "added category data" element is displayed
        And I expect that element "select status title" is displayed
        And I expect that element "select status title" above to "select status label" element is displayed
        And I click on the element "select status label"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "Live and Upcoming"
        And I expect that element "apply filters title" is displayed
        Then I expect that element "apply filters title" above to "filter types dropdown" element is displayed
        And I click on the element "filter types dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I click on the element "dropdown options" that contains the text "Only Events"
        And I expect that element "filter types dropdown" above to "filter packages dropdown" element is displayed
        And I click on the element "filter packages dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I click on the element "dropdown options" that contains the text "Only ESPN+"
        And I expect that element "filter languages dropdown" is displayed
        And I click on the element "filter languages dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "Only English"
        And I expect that element "filter languages dropdown" above to "season number input field" element is displayed
        Then I expect that element "season number input field" above to "include re-airs checkbox" element is displayed
        And I expect that element "include re-airs checkbox" is displayed
        And I expect that element "sorting and limits title" is displayed
        And I expect that element "sorting and limits title" above to "limit within next n days label" element is displayed
        And I click on the element "limit within next n days label"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "30"
        And I expect that element "sorting and limits title" above to "results size dropdown" element is displayed
        And I click on the element "results size dropdown"
        Then I expect that element "dropdown options" is displayed
        And I click on the element "dropdown options" that contains the text "50 (default)"
        And I wait on element "preview url query box" for 5000ms to be displayed
        And I wait on the element "preview url query box" for 5000ms to contain the text "https://pcc.api."
        When I store the element's "preview url query box" text, as "query live and upcoming source url"
        And I expect that element "query builder close button" is displayed
        And I expect that element "query builder generate button" is displayed
        When I click on the element "query builder generate button"
        And I expect that element "query builder window" becomes not displayed
        And I wait on element "spinner" to not be displayed
        Then I expect the url to contain "content reference page path"
        And I wait on element "add content reference create button" for 5000ms to be displayed
        When I click on the element "add content reference create button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        Then I expect that element "first created row" contains the text "Test Auto CR - QueryB - L/U"
        And I wait on element "first row arrow" for 5000ms to be displayed
        When I click on the element "first row arrow"
        And I wait on element's text "content reference detail tab" to not be empty
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I wait on element "source url column" to be displayed
        And I wait on element "content reference detail tab" to be displayed
        And I wait on element "query source url" for 5000ms to be displayed
        Then I expect that element's "query source url" text contains the stored text, as "query live and upcoming source url"
        And I expect that element "query source url" contains the text "rows=50"
        And I expect that element "query source url" contains the text "Packages=ESPN_PLUS"
        And I expect that element "query source url" contains the text "contentType=event"
        And I wait on element "checkmark fetchable field" to be displayed
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "delete content button" to be displayed
        And I click on the column "delete content button" of the row "content entries row" that contains the text "Test Auto CR - QueryB - L/U"
        And I wait on element "delete module window" for 8000ms to be displayed 
        And I expect that element "delete button" is displayed
        And I click on the element "delete button"
        Then I expect that element "delete module window" becomes not displayed

    @PENGDEV-43283
    Scenario: Content References - Query Builder - Add CR (On Demand)
    #TODO: Remove Deletion steps WAA-2
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add content reference label" above to "add content reference's name input" element is displayed
        And I complete the inputfield "add content reference's name input" with the text "Test Auto CR - QueryB - On Demand"
        And I expect that element "add content reference's name input" above to "add content reference listings type" element is displayed
        When I click on the element "add content reference listings type"
        And I wait on element "field dropdown" for 8000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        Then I expect the elements list "dropdown options" text to equals a given list "add content reference type list"
        When I click on the element "dropdown options" that contains the text "Listings"
        Then I expect that element "add content reference listings type" above to "add content reference query type" element is displayed
        And I click on the element "add content reference query type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content query type list"
        And I click on the element "dropdown options" that contains the text "2 - Multiple Assets (Query Builder)"
        And I expect that element "launch query builder button" is displayed
        When I click on the element "launch query builder button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "query builder window" for 5000ms to be displayed
        Then I expect that element "query builder title" above to "choose category title" element is displayed
        And I wait on element "category search field" to be displayed
        And I click on the element "category search field"
        And I complete the inputfield "category search field" with the text "NFL"
        And I click on the element "first option"
        And I expect that element "choose category add button" is displayed
        And I click on the element "choose category add button"
        And I expect that element "added category data" is displayed
        And I expect that element "choose category add button" above to "added category data" element is displayed
        And I expect that element "select status title" is displayed
        And I expect that element "select status title" above to "select status label" element is displayed
        And I click on the element "select status label"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "On Demand"
        And I expect that element "apply filters title" is displayed
        Then I expect that element "apply filters title" above to "filter types dropdown" element is displayed
        And I click on the element "filter types dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I click on the element "dropdown options" that contains the text "All Types"
        And I expect that element "filter types dropdown" above to "filter packages dropdown" element is displayed
        And I click on the element "filter packages dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I click on the element "dropdown options" that contains the text "All Packages"
        And I expect that element "filter languages dropdown" is displayed
        And I click on the element "filter languages dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "Only English"
        And I expect that element "filter languages dropdown" above to "season number input field" element is displayed
        And I expect that element "sorting and limits title" above to "sorting title" element is displayed
        And I click on the element "sorting title"
        Then I expect that element "dropdown options" is displayed
        And I click on the element "dropdown options" that contains the text "Chronological: Presented by"
        And I expect that element "sorting title" above to "results size dropdown" element is displayed
        And I click on the element "results size dropdown"
        And I wait on element "dropdown options" for 5000ms to be displayed
        When I click on the element "dropdown options" that contains the text "100"
        And I wait on element "preview url query box" for 5000ms to be displayed
        And I wait on the element "preview url query box" for 5000ms to contain the text "https://pcc.api."
        And I store the element's "preview url query box" text, as "query on demand source url source"
        And I expect that element "query builder close button" is displayed
        And I expect that element "query builder generate button" is displayed
        And I click on the element "query builder generate button"
        And I expect that element "query builder window" becomes not displayed
        And I wait on element "spinner" to not be displayed
        Then I expect the url to contain "content reference page path"
        And I wait on element "add content reference create button" for 5000ms to be displayed
        When I click on the element "add content reference create button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "content reference table" for 5000ms to be displayed
        Then I expect that element "first created row" contains the text "Test Auto CR - QueryB - On Demand"
        And I wait on element "first row arrow" for 5000ms to be displayed
        When I click on the element "first row arrow"
        And I wait on element's text "content reference detail tab" to not be empty
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "content reference detail tab" for 5000ms to be displayed
        And I move to element "content reference detail tab"
        And I wait on element "source url column" to be displayed
        And I wait on element "query source url" for 5000ms to be displayed
        Then I expect that element's "query source url" text contains the stored text, as "query on demand source url source"
        And I expect that element "query source url" contains the text "rows=100"
        And I wait on element "checkmark fetchable field" to be displayed
        And I wait on element "content reference expand content" for 5000ms to be displayed
        And I wait on element "delete content button" to be displayed
        When I click on the column "delete content button" of the row "content entries row" that contains the text "Test Auto CR - QueryB - On Demand"
        And I wait on element "delete module window" for 8000ms to be displayed 
        And I expect that element "delete button" is displayed
        And I click on the element "delete button"
        Then I expect that element "delete module window" becomes not displayed

    @PENGDEV-43280
    Scenario: Content References - Query Builder - Buttons_Add&Preview
        And I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add content reference container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add content reference label" above to "add content reference's name input" element is displayed
        And I expect that element "add content reference's name input" above to "add content reference listings type" element is displayed
        When I click on the element "add content reference listings type"
        And I wait on element "field dropdown" for 8000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        Then I expect the elements list "dropdown options" text to equals a given list "add content reference type list"
        When I click on the element "dropdown options" that contains the text "Listings"
        Then I expect that element "add content reference listings type" above to "add content reference query type" element is displayed
        And I click on the element "add content reference query type"
        And I wait on element "field dropdown" for 5000ms to be displayed
        And I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "add content query type list"
        And I click on the element "dropdown options" that contains the text "2 - Multiple Assets (Query Builder)"
        And I expect that element "launch query builder button" is displayed
        When I click on the element "launch query builder button"
        And I wait on element "spinner" to not be displayed
        And I wait on element "query builder window" for 5000ms to be displayed
        Then I expect that element "query builder title" above to "choose category title" element is displayed
        And I wait on element "category search field" to be displayed
        When I click on the element "category search field"
        And I complete the inputfield "category search field" with the text "NFL"
        And I click on the element "first option"
        And I expect that element "choose category add button" is displayed
        And I click on the element "choose category add button"
        And I expect that element "added category data" is displayed
        And I expect that element "added category cross button" is displayed
        And I click on the element "added category cross button"
        And I wait on element "category search field" to be displayed
        And I click on the element "category search field"
        And I complete the inputfield "category search field" with the text "MLB"
        And I click on the element "first option"
        And I expect that element "choose category add button" is displayed
        And I click on the element "choose category add button"
        And I expect that element "added new category data" is displayed
        And I expect that element "query builder preview button" is displayed
        And I click on the element "query builder preview button"
        Then I expect that element "query builder records items" becomes displayed
        And I expect that element "preview url query box" above to "show or hide details button" element is displayed
        And I expect that element "show or hide details button" is displayed
        And I click on the element "show or hide details button"
        And I expect that element "query builder records items" becomes not displayed
        And I expect that element "show or hide details button" is displayed
        When I click on the element "show or hide details button"
        Then I expect that element "query builder records items" becomes displayed
        And I expect that element "show or hide details button" above to "showing results label" element is displayed
        And I expect that element "showing results label" above to "query builder records items" element is displayed
        And I expect that element "showing results label" contains the text "50"
        And I wait on element "query builder item network label" for 5000ms to be displayed
        And I wait on element "query builder item program title label" for 5000ms to be displayed
        And I wait on element "query builder item id label" for 5000ms to be displayed
