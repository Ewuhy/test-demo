*** Settings ***
Library    Browser

*** Test Cases ***
Get Started Opens Installation Page
    New Browser    chromium    headless=True
    New Page       https://playwright.dev/
    Click          role=link[name="Get started"]
    Get Text       h1    ==    Installation
    [Teardown]     Close Browser