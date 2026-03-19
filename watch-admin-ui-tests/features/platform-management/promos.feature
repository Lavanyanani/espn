@QA
Feature: Platform Managment - Promos

    Background:
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        And I select the menu item "Platform Management" and the submenu "Promos"
        And I wait on element "promos title" for 5000ms to be displayed
        Then I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add promos container" is displayed

    @PENGDEV-43296
    Scenario:  Promos - UI
        And I expect the elements list "input labels" text to equals a given list "input labels list"

    @PENGDEV-43366
    Scenario: Promos - Add Promo - Catalog Item (No Content)
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "add promo title" above to "add promo name input field" element is displayed
        And I set "Promo - Catalog Item02" to the inputfield "add promo name input field"
        And I expect that element "add promo name input field" above to "add promo display name input field" element is displayed
        And I set "Test Promo - Catalog Item02" to the inputfield "add promo display name input field"
        And I expect that element "add promo display name input field" above to "add promo package field" element is displayed
        And I click on the element "add promo package field"
        And I expect that element "add promo dropdown list" is displayed
        And I click on the element "espn package dropdown item"
        And I expect that element "add promo package field" above to "add promo destination type field" element is displayed
        And I click on the element "add promo destination type field"
        And I expect that element "add promo dropdown list" is displayed
        And I click on the element "destination type catalog item"
        And I wait on element "search by id or title input field" for 5000ms to be displayed 
        And I set "The Last Trac" to the inputfield "search by id or title input field"
        And I wait on element "no content message" for 5000ms to be displayed
    
    @PENGDEV-43307
    Scenario: Promos - Delete Promo - External Link
        And I expect that the column elements "promo entries name column" contains the text "will_promo_test"
        And I click on the column "delete promo button" of the row "promo entries row" that contains the text "will_promo_test"
        And I wait on element "delete module window" for 5000ms to be displayed
        And I expect that element "delete module window message" contains the text "You are about to delete will_promo_test."
        And I expect that element "delete module window second message" contains the text "Are you sure you want to delete this promo?"
        And I expect that element "delete and cancel buttons section" is displayed
        And I expect that element "cancel button" is displayed
        When I click on the element "cancel button"
        And I expect that element "delete module window" becomes not displayed
        And I click on the column "delete promo button" of the row "promo entries row" that contains the text "will_promo_test"
        And I wait on element "delete module window" for 5000ms to be displayed
        Then I expect that element "delete module window message" contains the text "You are about to delete will_promo_test."
        And I expect that element "delete module window second message" contains the text "Are you sure you want to delete this promo?"
        And I expect that element "delete and cancel buttons section" is displayed
        And I expect that element "delete button" is displayed
        # And I click on the element "delete button"
        # And I expect that element "delete module window" becomes not displayed
        # And I expect that the column elements "promo entries name column" not contains the text "will_promo_test"

    @PENGDEV-43308
    Scenario:  Promos - Delete Promo - Cannot delete while in use
        And I wait on element "headers entities table" for 5000ms to be displayed
        And I click on the column "delete promo button" of the row "promo entries row" that contains the text "Sign Up Now"
        And I wait on element "delete modal window" for 5000ms to be displayed
        And I expect that element "delete module window message" contains the text "You are about to delete Sign Up Now."
        And I expect that element "delete module window second message" contains the text "Are you sure you want to delete this promo?"
        And I wait on element "delete and cancel buttons section" for 5000ms to be displayed
        And I wait on element "delete button" for 5000ms to be displayed
        And I click on the element "delete button"
        And I wait on element "error message" for 5000ms to be displayed
        And I expect that element "error message" contains the text "error message text"
        And I wait on element "module window close button" for 5000ms to be displayed
        And I click on the element "module window close button"
        Then I expect that element "delete modal window" becomes not displayed
