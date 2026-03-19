@QA
Feature: Platform Management - Catalog

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        And I select the menu item "Platform Management" and the submenu "Catalog"
        And I wait on element "managed catalog entities header" to be displayed
        And I wait on element "catalog entities row" to be displayed

    @PENGDEV-43408
    Scenario: Edit Contents
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        And I expect that element "managed properties panel" above to "headers panel" element is displayed
        And I expect that element "headers panel" above to "contents panel" element is displayed
        Then I expect the elements list "{contents panel} {table columns}" text to equals a given list "catalog labels"
        And I click on the element "{contents panel} {table's edit row button}"
        And I wait on element "edit content modal window" to be displayed
        And I wait on element "{edit content modal window} {form field's label}" to be displayed
        And I expect the elements list "{edit content modal window} {form field's label}, {edit content modal window} {checkbox label}" text to equals a given list "edit content labels"
        When I store the element's "{edit content modal window} {layout field dropdown}" text, as "initial selected layout"
        And I click on the element "{edit content modal window} {layout field dropdown}"
        And I wait on element "dropdown option" to be displayed
        And I click on the element "dropdown option" that contains the text "SixteenNineLarge"
        And I scroll to element "{edit content modal window} {multicast feed field checkbox}"
        And I click on the element "{edit content modal window} {multicast feed field checkbox}"
        And I expect that element "save button" is displayed
        And I expect that element "cancel button" is displayed
        When I click on the element "cancel button"
        Then I expect that element "{edit content modal window}" becomes not displayed
        When I click on the element "{contents panel} {table's edit row button}"
        And I wait on element "edit content modal window" to be displayed
        And I wait on element "spinner" to not be displayed
        Then I expect that element's "{edit content modal window} {layout field dropdown}" text to equal the stored text, as "initial selected layout"
    # TODO -- this second part of the scenario is going to be completed once CSEAUTO-42390 is ready
    # And I click on the element "{edit content modal window} {layout field dropdown}"
    # And I wait on element "dropdown option" to be displayed
    # And I click on the element "dropdown option" that contains the text "SixteenNineLarge"
    # And I scroll to element "{edit content modal window} {multicast feed field checkbox}"
    # And I click on the element "{edit content modal window} {multicast feed field checkbox}"
    # When I click on the element "save button"
    # Then I expect that element "{edit content modal window}" becomes not displayed
    # When I click on the element "{contents panel} {table's edit row button}"
    # And I wait on element "edit content modal window" to be displayed
    # And I wait on element "spinner" to not be displayed
    # Then I expect that element "{edit content modal window} {layout field dropdown}" contains the text "SixteenNineLarge"

    @PENGDEV-43396
    Scenario: Header UI
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        And I expect that element "managed properties panel" above to "headers panel" element is displayed
        Then I expect the elements list "{headers panel} {table columns}" text to equals a given list "catalog headers list"
        And I wait on element "{headers panel} {collapse and expansion arrow}" to be displayed
        And I click on the element "{headers panel} {collapse and expansion arrow}"
        And I wait on element "{headers panel} {expansion panel content}" to not be displayed
        And I click on the element "{headers panel} {collapse and expansion arrow}"
        And I wait on element "{headers panel} {expansion panel content}" for 5000ms to be displayed

    @PENGDEV-43391
    Scenario: Catalog Item Details
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        Then I expect the elements list "{catalog item details panel} {catalog item details elements}" text to equals a given list "catalog item details text"
        And I wait on element "{catalog item details panel} {collapse and expansion arrow}" to be displayed
        And I click on the element "{catalog item details panel} {collapse and expansion arrow}"
        And I wait on element "{catalog item details panel} {expansion panel content}" to not be displayed
        And I click on the element "{catalog item details panel} {collapse and expansion arrow}"
        And I wait on element "{catalog item details panel} {expansion panel content}" to be displayed

    @PENGDEV-43407
    Scenario: Catalog Contents No Item Matched
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I wait on element "content header title" to be displayed
        And I wait on element "add content label" to be displayed
        And I wait on element "content search row" to be displayed
        When I click on the element "content search row"
        And I set "QAx" to the inputfield "content search row"
        And I wait on element "no item matched text" to be displayed

    @PENGDEV-43392
    Scenario: Catalog Managed Properties UI
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I wait on element "return to catalog listing button" to be displayed
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        And I expect that element "managed properties panel" above to "headers panel" element is displayed
        Then I expect the elements list "{managed properties panel} {catalog item details elements}" text to equals a given list "managed properties item details text"
        And I wait on element "{managed properties panel} {collapse and expansion arrow}" to be displayed
        And I click on the element "{managed properties panel} {collapse and expansion arrow}"
        And I wait on element "{managed properties panel} {expansion panel content}" to not be displayed
        And I click on the element "{managed properties panel} {collapse and expansion arrow}"
        And I wait on element "{managed properties panel} {expansion panel content}" to be displayed
        And I wait on element "managed properties edit details button" to be displayed

    @PENGDEV-43395
    Scenario: Catalog UI Right Panel Header
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        And I expect that element "managed properties panel" above to "headers panel" element is displayed
        And I wait on element "header title" to be displayed
        When I click on the element "header title"
        And I wait on element "add header" to be displayed
        And I wait on element "search header field" to be displayed
        And I wait on element "priority field" to be displayed
        And I wait on element "add header button" to be displayed
        And I wait on element "package entitlement field" to be displayed
        When I click on the element "package entitlement field"
        Then I expect the elements "package entitlement dropdown element" to match the entitlement packages from the API

    @PENGDEV-43416
    Scenario: Catalog Item Details Preview Page
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        Then I expect the elements list "{catalog item details panel} {catalog item details elements}" text to equals a given list "catalog item details text"
        When I click on the element "preview curated page link"
        And I expect the page to load successfully
        When  I focus the last opened window
        Then I expect the url to match the regular expression "/watch/catalog"
        And I close the last opened window
        And I focus the last opened window

    @PENGDEV-43403
    Scenario: Catalog - Contents - UI
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        And I expect that element "managed properties panel" above to "headers panel" element is displayed
        Then I expect the elements list "{headers panel} {table columns}" text to equals a given list "catalog headers list"
        Then I expect the elements list "{catalog item details panel} {catalog item details elements}" text to equals a given list "catalog item details text"
        Then I expect the elements list "{contents panel} {table columns}" text to equals a given list "catalog labels"
        And I wait on element "{catalog item details panel} {collapse and expansion arrow}" to be displayed
        And I click on the element "{catalog item details panel} {collapse and expansion arrow}"
        And I wait on element "{catalog item details panel} {expansion panel content}" to not be displayed
        And I click on the element "{catalog item details panel} {collapse and expansion arrow}"
        And I wait on element "{catalog item details panel} {expansion panel content}" to be displayed
        And I expect that element "clear curation button" is displayed

    @PENGDEV-43398
    Scenario: Catalog Header No headers matched
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I wait on element "content header title" to be displayed
        When I click on the element "header title"
        And I wait on element "search header field" to be displayed
        When I click on the element "search header field"
        And I set "30mfor" to the inputfield "search header field"
        And I wait on element "no header matched text" to be displayed

    @PENGDEV-43380
    Scenario:  Catalog - UI
        Then I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add category container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "page slicer text" contains the text "Items per page: 20"
        And I expect that the element "slicer records" matches the regular expression "^1 - \d+ of \d+$"
        And I expect that element "slicer arrows" is displayed

    @PENGDEV-43406
    Scenario:  Catalog - Contents - Already Exists
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        And I expect that element "managed properties panel" above to "headers panel" element is displayed
        And I expect that element "headers panel" above to "contents panel" element is displayed
        And I wait on element "add content label" to be displayed
        And I wait on element "content search row" to be displayed
        When I click on the element "content search row"
        And I set "QA Test Bucket" to the inputfield "content search row"
        And I wait on element "search autocomplete list"
        And I click on the element "search autocomplete list" that contains the text "QA Test Bucket"
        And I expect that element "ratio dropdown" is displayed
        And I click on the element "ratio dropdown"
        And I click on the element "dropdown option" that contains the text "16x9"
        And I expect that element "size dropdown" is displayed
        And I click on the element "size dropdown"
        And I wait on element "medium option" for 5000ms to be displayed
        And I click on the element "medium option"
        And I expect that element "layout dropdown" is displayed
        And I expect that element "container tags dropdown" is displayed
        And I expect that element "image traits dropdown" is displayed
        And I expect that element "entitlement dropdown" is displayed
        And I expect that element "display limit input" is displayed
        And I move to element "display limit input"
        And I set "10" to the inputfield "display limit input"
        And I expect that element "display minimum input" is displayed
        And I expect that element "see all checkbox" is displayed
        And I expect that element "see all checkbox" has the class "mat-checkbox-checked"
        And I expect that element "navigation destination dropdown" is displayed
        And I expect that element "shift input" is displayed
        And I expect that element "multifeed checkbox" is displayed
        And I expect that element "add content to screen button" is displayed
        And I click on the element "add content to screen button"
        And I wait on element "error message" for 5000ms to be displayed
        And I expect that element "error message" contains the text "QA Test Bucket"
        And I expect that the element "error message" matches the regular expression "Bucket .* is already assigned to Category."

    @PENGDEV-43387
    Scenario: Catalog - Already Exists
        Then I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add category container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add category container" is displayed
        And I set "0654ef9b-fadf-4bb1-b5c5-bb572c9cc89e" to the inputfield "add category input field"
        And I wait on element "ncaa womens dropdown value" for 5000ms to be displayed
        When I store the element's "ncaa womens dropdown value" text, as "Ncaa womens dropdown value"
        And I click on the element "ncaa womens dropdown value"
        And I click on the element "add category button"
        Then I expect that element's "ncaa womens message" text contains the stored text, as "Ncaa womens dropdown value"
        And I expect that element "ncaa womens message" contains the text "already exists"
        And I click on the element "close message box"
        And I expect that element "ncaa womens message" is not displayed

    @PENGDEV-43401
    Scenario:  Catalog - Header - Already Exists
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        And I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        And I expect that element "managed properties panel" above to "headers panel" element is displayed
        And I expect that element "headers panel" above to "contents panel" element is displayed
        When I click on the element "header title"
        And I wait on element "add header" to be displayed
        And I expect that element "search header field" is displayed
        When I complete the inputfield "search header field" with the text "30 for"
        Then I wait on element "search text" to be displayed
        When I click on the element "search text"
        And I expect that element "search text" is not displayed
        And I expect that element "priority field" is displayed
        And I expect that element "add header button" is displayed
        And I expect that element "package entitlement field" is displayed
        And I click on the element "package entitlement field"
        And I wait on element "dropdown option" for 500ms to be displayed
        And I click on the element "dropdown option" that contains the text "Default"
        And I click on the element "add header button"
        Then I wait on element "error message" for 5000ms to be displayed
        And I expect that element "error message" contains the text "Header is already programmed on this page."
        And I click on the element "close message box"
        And I expect that element "error message" is not displayed

    @PENGDEV-43381
    Scenario:  Catalog - Search by Name or ID
        And I wait on element "search by name or id input field" for 5000ms to be displayed
        And I click on the element "search by name or id input field"
        And I set "30" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" to be displayed
        And I expect that element "catalog entities name column" contains the text "30"
        And I expect that element "catalog entities display name column" contains the text "30"
        And I click on the element "search by name or id cross button"
        And I wait on element "clear filters button" for 5000ms to be displayed
        And I set "Test" to the inputfield "search by name or id input field"
        And I wait on element "search by name or id cross button" for 5000ms to be displayed
        Then I expect that element "catalog entities display name column" contains the text "Test"
        And I expect that element "catalog entities name column" contains the text "Test"
        And I click on the element "search by name or id cross button"

    @PENGDEV-43397
    Scenario:  Catalog - Add Header
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        And I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "catalog item details panel" above to "managed properties panel" element is displayed
        And I expect that element "managed properties panel" above to "headers panel" element is displayed
        And I expect that element "headers panel" above to "contents panel" element is displayed
        And I wait on element "content and header section" to be displayed
        And I wait on element "header section" to be displayed
        And I click on the element "header section"
        And I expect that element "content and header section" above to "add header" element is displayed
        And I expect that element "add header" above to "search header field" element is displayed
        And I click on the element "search header field"
        And I complete the inputfield "search header field" with the text "30 for"
        Then I wait on element "search text" to be displayed
        When I click on the element "search text"
        And I expect that element "search header field" above to "package entitlement field" element is displayed
        And I expect that element "package entitlement field" above to "priority field" element is displayed
        And I click on the element "package entitlement field"
        And I wait on element "dropdown option" for 500ms to be displayed
        And I click on the element "dropdown option" that contains the text "Default"
        And I expect that element "priority field" above to "add header button" element is displayed
        And I click on the element "add header button"
        And I expect that the column elements "headers entities for display name column" contains the text "30 for 30"
        And I clear the inputfield "search header field"
        And I wait on element "search header field" for 5000ms to be displayed
        And I click on the element "search header field"
        And I complete the inputfield "search header field" with the text "test"
        And I wait on element "search text" for 5000ms to be displayed
        And I click on the element "search text"
        And I wait on element "priority field" for 5000ms to be displayed
        And I click on the element "priority field"
        And I press "ArrowUp"
        And I expect that element "priority field" above to "add header button" element is displayed
        And I click on the element "add header button"
        Then I expect that the column elements "headers entities for display name column" contains the text "Test"

    @PENGDEV-43404
    Scenario: Catalog - UI Right Panel-Content
        And I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144"
        And I expect the url to contain "catalog platforms path"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element "right panel" is displayed
        And I expect that the element "right panel" contains the element "content tab"
        And I expect that the element "right panel" contains the element "header tab"
        And I wait on element "add content label" to be displayed
        And I expect that element "add content label" above to "content search row" element is displayed
        And I expect that element "content search row" above to "ratio dropdown" element is displayed
        And I click on the element "ratio dropdown"
        And I wait on element "ratio dropdown labels" to be displayed
        And I expect the elements list "ratio dropdown labels" text to equals a given list "ratio dropdown list"
        And I press "Tab"
        And I expect that element "ratio dropdown" above to "size dropdown" element is displayed
        And I click on the element "size dropdown"
        And I wait on element "size dropdown labels" to be displayed
        And I expect the elements list "size dropdown labels" text to equals a given list "size dropdown list"
        And I press "Tab"
        And I expect that element "size dropdown" above to "layout dropdown" element is displayed
        And I click on the element "layout dropdown"
        And I wait on element "layout dropdown labels" to be displayed
        And I expect the elements list "layout dropdown labels" text to equals a given list "layout dropdown list" in any order
        And I press "Tab"
        And I expect that element "layout dropdown" above to "container tags dropdown" element is displayed
        And I click on the element "container tags dropdown"
        And I wait on element "container tags dropdown labels" to be displayed
        And I expect the elements list "container tags dropdown labels" text to equals a given list "container tags dropdown list"
        And I press "Tab"
        And I expect that element "container tags dropdown" above to "image traits dropdown" element is displayed
        And I click on the element "image traits dropdown"
        And I wait on element "image traits dropdown labels" to be displayed
        And I expect the elements list "image traits dropdown labels" text to equals a given list "image traits dropdown list"
        And I press "Tab"
        And I expect that element "image traits dropdown" above to "entitlement dropdown" element is displayed
        And I click on the element "entitlement dropdown"
        And I wait on element "entitlement dropdown labels" to be displayed
        And I expect the elements "entitlement dropdown labels" to match the entitlement packages from the API
        And I press "Tab"
        And I expect that element "entitlement dropdown" above to "display limit input" element is displayed
        And I expect that element "display limit input" above to "display minimum input" element is displayed
        And I expect that element "display minimum input" above to "see all checkbox" element is displayed
        And I expect that element "see all checkbox" above to "navigation destination dropdown" element is displayed
        And I click on the element "navigation destination dropdown"
        And I wait on element "navigation destination dropdown labels" to be displayed
        And I expect the elements list "navigation destination dropdown labels" text to equals a given list "navigation destination dropdown list"
        When I press "Tab"
        Then I expect that element "navigation destination dropdown" above to "shift input" element is displayed
        And I expect that element "shift input" above to "multifeed checkbox" element is displayed
        And I expect that element "multifeed checkbox" above to "add content to screen button" element is displayed

    @PENGDEV-43388
    Scenario: Catalog - Id_Manage
        When I click on the column "catalog entities id column" of the row "catalog entities row" that contains the text "144" and store the column element's text, as "manged catalog id"
        And I wait on element "entity name label" to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect the url to match the regular expression "platform catalog manage regex path"
        And I wait on element "return to catalog listing button" to be displayed
        And I click on the element "return to catalog listing button"
        Then I expect the url to contain "catalog platforms path"
        And I wait on element "catalog entities row" for 5000ms to be displayed
        When I click on the column "manage button" of the row "catalog entities row" that contains the text "144"
        And I wait on element "entity name label" for 5000ms to be displayed
        And I expect that element "entity name label" contains the text "144"
        And I expect that element's "catalog id" text contains the stored text, as "manged catalog id"
        And I expect the url to match the regular expression "platform catalog manage regex path"
        And I wait on element "return to catalog listing button" to be displayed
        And I click on the element "return to catalog listing button"
        Then I expect the url to contain "catalog platforms path"

    @PENGDEV-43385
    Scenario:  Catalog - All Types
        And I wait on element "search by name or id input field" for 5000ms to be displayed
        And I wait on element "all types multiselect container" to be displayed
        And I click on the element "all types multiselect container"
        And I wait on element "all types field expand" for 5000ms to be displayed
        And I expect the elements list "all types dropdown label" text to equals a given list "all types dropdown list"
        And I wait on element "all types compilation checkbox" to be displayed
        And I click on the element "all types compilation checkbox"
        And I wait on element "catalog entities table" for 5000ms to be displayed
        And I wait on element "all types series checkbox" for 5000ms to be displayed
        And I click on the element "all types series checkbox"
        And I wait on element "catalog entities table" for 5000ms to be displayed
        And I wait on element "search by name or id input field" to be displayed
        And I click on the element "search by name or id input field"
        And I wait on element "label 2 types selected container" for 5000ms to be displayed
        And I wait on element "compilation entry in table" for 5000ms to be displayed
        And I wait on element "series entry in table" for 5000ms to be displayed
        And I wait on element "clear filters button" to be displayed
        And I click on the element "clear filters button"
        And I wait on element "all types multiselect container" for 5000ms to be displayed
        Then I expect that element "label 2 types selected container" becomes not displayed
