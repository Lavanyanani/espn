@QA
Feature: Platform Managment - Platforms

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "platform title"
        And I select the menu item "Platform Management" and the submenu "Platforms"
        And I wait on element "platform title" for 5000ms to be displayed
        And I wait on the element "platform title" to match the text "Platforms"

    @PENGDEV-43185
    Scenario:  Platforms - UI
        And I expect that element "collapse all button" is displayed
        And I expect that element "expand all button" is displayed
        And I expect that element "add page container" is displayed
        And I expect that element "platform dropdown" is displayed
        And I click on the element "platform dropdown"
        Then I wait on element "dropdown options" to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "platform list" in any order
        And I press "Tab"
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "page attributes dropdown" is displayed
        And I click on the element "page attributes dropdown"
        Then I wait on element "dropdown options" for 5000ms to be displayed
        And I expect the elements list "dropdown options" text to equals a given list "page attributes list" in any order
        And I press "Tab"
        And I expect that element "is override checkbox" is displayed
        And I expect that element "add page to platform button" is displayed

    @PENGDEV-43235
    Scenario:  Platforms - Management - UI - Back to Platforms
        And I wait on element "watchespn websection" for 5000ms to be displayed
        And I click on the element "watchespn websection"
        And I wait on element "automation testing 01 display name" for 5000ms to be displayed
        And I click on the element "automation testing 01 display name"
        And I wait on element "back to platforms" for 5000ms to be displayed
        Then I expect the url to contain "platform management page"
        And I click on the element "back to platforms"
        Then I expect the url to contain "platform page"
        And I wait on element "watchespn websection" for 5000ms to be displayed

    @PENGDEV-43237
    Scenario: Platforms - Management - UI - Headers
        And I wait on element "watchespn websection" for 5000ms to be displayed
        And I click on the element "watchespn websection"
        And I wait on element "watchespn web display name" for 5000ms to be displayed
        And I click on the element "watchespn web display name" that matches the text "Automation Testing 01"
        And I wait on element "back to platforms" for 5000ms to be displayed
        And I expect the url to contain "platform management page"
        And I expect that element "watchespn web label" is displayed
        And I expect that element "page data panel" above to "headers panel" element is displayed
        And I click on the element "{headers panel} {collapse and expansion arrow}"
        And I wait on element "platforms headers panel" to be displayed
        Then I expect the elements list "{headers panel} {table columns}" text to equals a given list "platforms headers list"
        And I click on the element "{headers panel} {collapse and expansion arrow}"
        And I wait on element "platforms headers panel" to not be displayed

    @PENGDEV-43236
    Scenario:  Platforms - Platforms - Management - UI - Page Data
        And I wait on element "watchespn websection" for 5000ms to be displayed
        And I click on the element "watchespn websection"
        And I wait on element "watchespn web display name" for 5000ms to be displayed
        And I click on the element "watchespn web display name" that matches the text "Automation Testing 01"
        And I wait on element "back to platforms" for 5000ms to be displayed
        Then I expect the url to contain "platform management page"
        And I expect that element "watchespn web label" is displayed
        And I expect that element "{page data panel}  {expansion panel content}" is displayed
        And I expect that element "page data platform" is displayed
        And I expect that element "page data page" is displayed
        And I expect that element "{page data page} {prop value}" matches the text "AutomationTesting"
        And I expect that element "page data display name" is displayed
        And I expect that element "{page data display name} {prop value}" matches the text "Automation Testing 01"
        And I expect that element "page data version" is displayed
        And I expect that element "{page data version} {prop value}" matches the text "v3"
        And I expect that element "page data page attributes" is displayed
        And I expect that element "page data isoverride" is displayed
        And I expect that element "{page data isoverride} {prop value}" matches the text "false"
        And I wait on element "{page data panel} {collapse and expansion arrow}" for 5000ms to be displayed
        When I click on the element "{page data panel} {collapse and expansion arrow}"
        Then I expect that element "{page data panel}  {expansion panel content}" becomes not displayed
        And I click on the element "{page data panel} {collapse and expansion arrow}"
        And I wait on element "{page data panel}  {expansion panel content}" to be displayed

    @PENGDEV-43238
    Scenario:  Platforms - Management - UI - Containers
        And I wait on element "watchespn websection" for 5000ms to be displayed
        And I click on the element "watchespn websection"
        And I wait on element "watchespn web display name" for 5000ms to be displayed
        And I click on the element "watchespn web display name" that matches the text "Automation Testing 01"
        And I wait on element "back to platforms" for 5000ms to be displayed
        And I expect the url to contain "platform management page"
        And I expect that element "back to platforms" is displayed
        And I expect that element "watchespn web label" is displayed
        And I expect that element "page data panel" is displayed
        And I expect that the element "watchespn web label" contains the element "page data panel"
        And I expect that the element "page data panel" contains the element "headers panel"
        And I expect that the element "headers panel" contains the element "containers panel"
        And I expect that element "containers panel" is displayed
        And I wait on element "{containers panel} {collapse and expansion arrow}" to be displayed
        And I click on the element "{containers panel} {collapse and expansion arrow}"
        And I wait on element "{containers panel}  {expansion panel content}" to not be displayed
        And I click on the element "{containers panel} {collapse and expansion arrow}"
        Then I expect that element "{containers panel}  {expansion panel content}" is displayed
        And I wait on element "{containers panel} {container section table}" for 5000ms to be displayed
        And I expect the elements list "container columns" text to equals a given list "container columns list"

    @PENGDEV-43345
    Scenario:  Platforms - Already Exists (WIP)
        And I wait on element "add page container" for 5000ms to be displayed
        Then I wait on element "platform dropdown" to be displayed
        When I click on the element "platform field"
        And I wait on element "dropdown options" for 5000ms to be displayed
        And I click on the element "watchespn web platform option"
        And I expect that element "platform dropdown" above to "page input field" element is displayed
        And I press "Tab"
        And I set "AutoTestPage" to the inputfield "page input field"
        And I expect that element "page input field" above to "display name input field" element is displayed
        And I set "Automation Testing" to the inputfield "display name input field"
        And I expect that element "display name input field" above to "version input field" element is displayed
        And I set "v3" to the inputfield "version input field"
        And I expect that element "version input field" above to "page attribute field" element is displayed
        And I expect that element "is override checkbox" is displayed
        And I expect that element "add page to platform button" is displayed
        And I click on the element "add page to platform button"
        And I wait on element "error modal window" for 5000ms to be displayed
        And I expect that element "error modal window" contains the text "Status [400]: OK"
        And I expect that element "error modal window" contains the text "The page AutoTestPage is already present in the platform WatchESPN Web with version v3"

    @PENGDEV-43346
    Scenario:  Platforms - Management - Header Already Exists
        And I wait on element "watchespn websection" for 5000ms to be displayed
        And I click on the element "watchespn websection"
        And I wait on element "watchespn web display name" for 5000ms to be displayed
        And I click on the element "watchespn web display name" that matches the text "Automation Testing 01"
        And I wait on element "back to platforms" for 5000ms to be displayed
        And I expect the url to contain "platform management page"
        And I wait on element "right panel tabs" for 5000ms to be displayed
        And I wait on element "right arrow button" for 5000ms to be displayed
        And I click on the element "right arrow button" until "header tab" is displayed and clickable
        And I click on the element "header tab"
        Then I expect that element "right panel tabs" above to "add header title" element is displayed
        And I expect that element "add header title" above to "search header field" element is displayed
        When I complete the inputfield "search header field" with the text "30 for"
        And I wait on element "first entry search header field" for 5000ms to be displayed
        And I click on the element "first entry search header field"
        And I expect that element "search header field" above to "package entitlement field" element is displayed
        And I expect that element "package entitlement field" is displayed
        And I click on the element "package entitlement field"
        And I expect that element "package entitlement default option" is displayed
        And I click on the element "package entitlement default option"
        And I expect that element "package entitlement field" above to "priority field" element is displayed
        And I expect that element "priority field" above to "add header button" element is displayed
        And I expect that element "add header button" is displayed
        And I click on the element "add header button"
        Then I expect that element "message box" contains the text "Header is already programmed on this page."

    @PENGDEV-43347
    Scenario:  Platforms - Management - Rows Already Exists
        And I wait on element "watchespn websection" for 5000ms to be displayed
        And I click on the element "watchespn websection"
        And I wait on element "watchespn web display name" for 5000ms to be displayed
        And I click on the element "watchespn web display name" that matches the text "Automation Testing 01"
        And I wait on element "back to platforms" for 5000ms to be displayed
        And I expect the url to contain "platform management page"
        And I wait on element "right panel tabs" for 5000ms to be displayed
        And I expect that element "right panel tabs" above to "add rows label" element is displayed
        And I expect that element "add rows label" above to "search row field" element is displayed
        And I complete the inputfield "search row field" with the text "QA Test Bucket"
        And I click on the element "search text"
        And I expect that element "search row field" above to "ratio field" element is displayed
        And I click on the element "ratio field"
        And I wait on element "ratio field dropdown" for 5000ms to be displayed
        And I click on the element "ratio field dropdown" that contains the text "16x9"
        And I expect that element "ratio field" above to "size field" element is displayed
        And I click on the element "size field"
        And I wait on element "size field dropdown" for 5000ms to be displayed
        And I click on the element "medium option size field"
        And I wait on element "add rows to screen button" for 5000ms to be displayed
        And I click on the element "add rows to screen button"
        Then I expect that element "message box" contains the text "Bucket QA Test Bucket is already assigned to page"
        And I expect the column "{display name column}" from "containers entities table" table to contain the text "qa test bucket"

    @PENGDEV-43240
    Scenario: Platforms - Management - UI Right Panel Header
        And I wait on element "watchespn websection" for 5000ms to be displayed
        And I click on the element "watchespn websection"
        And I wait on element "watchespn web display name" for 5000ms to be displayed
        And I click on the element "watchespn web display name" that matches the text "Automation Testing 01"
        And I wait on element "back to platforms" for 5000ms to be displayed
        And I expect the url to contain "platform management page"
        And I expect that element "right panel" is displayed
        And I expect that the element "right panel" contains the element "rows tab"
        And I expect that the element "right panel" contains the element "header tab"
        And I expect that the element "right panel" contains the element "inline header tab"
        And I click on the element "right arrow button" until "header tab" is displayed and clickable
        And I click on the element "header tab"
        And I wait on element "add header title" to be displayed
        And I wait on element "search header field" to be displayed
        And I wait on element "priority field" to be displayed
        And I wait on element "package entitlement field" to be displayed
        When I click on the element "package entitlement field"
        Then I expect the elements "package entitlement dropdown element" to match the entitlement packages from the API

    @PENGDEV-43199
    Scenario:  Platforms - UI Platform - Expand_Collaspe
        And I wait on element "watchespn websection" for 5000ms to be displayed
        And I wait on element "expand all button" for 5000ms to be displayed
        And I wait on element "collapse all button" for 5000ms to be displayed
        And I expect that element "collapse all button" is displayed
        And I click on the element "expand all button"
        And I wait on element "expanded panel" for 5000ms to be displayed
        And I expect the elements list "{headers panel} {table columns}" text to equals a given list "watchespn headers list"
        And I click on the element "collapse all button"
        And I expect that element "expanded panel" becomes not displayed
        And I click on the element "{headers panel} {collapse and expansion arrow}"
        And I wait on element "expanded panel" for 5000ms to be displayed
        And I expect the elements list "{headers panel} {table columns}" text to equals a given list "watchespn headers list"
        And I click on the element "{headers panel} {collapse and expansion arrow}"
        Then I expect that element "expanded panel" becomes not displayed
