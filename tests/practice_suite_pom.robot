*** Settings ***
Documentation     Clean, readable test suite utilizing Page Object Model.
Resource          ../resources/WikipediaHome.resource

*** Variables ***
${SEARCH_QUERY}    Robot Framework

*** Test Cases ***
Verify User Search Journey
    [Documentation]    Business-level test case independent of underlying HTML changes.
    Navigate To Wikipedia Homepage
    Type Search Term       ${SEARCH_QUERY}
    Click Search Button
    [Teardown]    Close Browser
