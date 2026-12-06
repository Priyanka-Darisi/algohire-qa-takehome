
*** Settings ***
Library    SeleniumLibrary



*** Variables ***
${BASE_URL}       https://automationintesting.online/
${BROWSER}        Edge

*** Test Cases ***
TC01 - Verify Home Page Loads
    Open Browser    ${BASE_URL}    ${BROWSER}
    maximize browser window
    Title Should Be    Restful-booker-platform demo
    sleep    2s

TC02 - Verify Room Details Are Displayed

    scroll element into view    xpath:(//a[contains(normalize-space(),'Rooms')])[1]
    Click Element    xpath:(//a[contains(normalize-space(),'Rooms')])[1]
    sleep    2s
    Wait Until Element Is Visible    //h2[text()='Our Rooms']
    Page Should Contain Element    xpath://*[contains(text(),'Single')]
    Page Should Contain Element    xpath://*[contains(text(),'Double')]
    Page Should Contain Element    xpath://*[contains(text(),'Suite')]
    sleep    2s
    

TC03 - Verify Location Navigation
    Click Element    xpath://a[contains(normalize-space(),'Location')]
    sleep    2s
    Wait Until Element Is Visible    //h2[text()='Our Location']
