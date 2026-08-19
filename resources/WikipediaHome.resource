*** Settings ***
Documentation     Page Object for the Wikipedia Main Homepage.
Library           SeleniumLibrary

*** Variables ***
${WIKI_URL}          https://wikipedia.org
# Fix: Establish a default, but allow command-line overrides
${BROWSER}           Chrome
${SEARCH_INPUT}      id=searchInput
${SUBMIT_BUTTON}     css:button[type="submit"]

*** Keywords ***
Navigate To Wikipedia Homepage
    # Fix: Reference the flexible variable instead of a hardcoded string
    Open Browser    ${WIKI_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${SEARCH_INPUT}    timeout=5s

Type Search Term
    [Arguments]    ${term}
    Input Text     ${SEARCH_INPUT}    ${term}

Click Search Button
    Click Button    ${SUBMIT_BUTTON}
