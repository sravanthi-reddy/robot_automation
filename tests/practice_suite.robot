*** Settings ***
Documentation     A working practice suite for Wikipedia Automation.
Library           SeleniumLibrary

*** Variables ***
${URL}            https://wikipedia.org
${BROWSER}        Chrome
${SEARCH_TERM}    Robot Framework

*** Test Cases ***
Verify Wikipedia Search Functionality
    [Documentation]    Opens Wikipedia, searches for a term, and verifies the results page.
    Open Browser To Wikipedia
    Execute Search Query
    Verify Results Page Title
    [Teardown]    Close Browser

*** Keywords ***
Open Browser To Wikipedia
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=searchInput    timeout=5s

Execute Search Query
    Input Text      id=searchInput    ${SEARCH_TERM}
    Click Button    css:button[type="submit"]

Verify Results Page Title
    # Wait for the heading on the new page to appear
    Wait Until Element Is Visible    id=firstHeading    timeout=5s
    Element Text Should Be           id=firstHeading    Robot Framework
