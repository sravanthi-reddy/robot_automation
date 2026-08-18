*** Settings ***
Documentation     Page Object for the Wikipedia Main Homepage.
Library           SeleniumLibrary

*** Variables ***
# Locators stored safely as variables at the top
${WIKI_URL}          https://wikipedia.org
${SEARCH_INPUT}      id=searchInput
${SUBMIT_BUTTON}     css:button[type="submit"]

*** Keywords ***
Navigate To Wikipedia Homepage
    Open Browser    ${WIKI_URL}    Chrome
    Maximize Browser Window
    Wait Until Element Is Visible    ${SEARCH_INPUT}    timeout=5s

Type Search Term
    [Arguments]    ${term}
    Input Text     ${SEARCH_INPUT}    ${term}

Click Search Button
    Click Button    ${SUBMIT_BUTTON}
