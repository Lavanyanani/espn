@QA
Feature: Platform Managment - Multicast

    @PENGDEV-43289
    Scenario:  Multicast - UI
        Given I am logged in with user "default"
        When I open the watch site with path "event priority path" waiting for "section headers"
        And I select the menu item "Platform Management" and the submenu "Multicast"
        And I wait on element "multicast title" for 5000ms to be displayed
        Then I expect the elements list "table columns labels" text to equals a given list "table columns labels list"
        And I expect that element "add multicast container" is displayed
        And I expect the elements list "input labels" text to equals a given list "input labels list"
        And I expect that element "input checkbox" contains the text "Is Active?"
