*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/swaglabs_variables.robot

*** Keywords ***
Open Swag Labs
    # Chrome password-leak popup blocks clicks with the demo password, so turn it off
    Open Browser    ${URL}    ${BROWSER}    options=add_experimental_option("prefs", {"credentials_enable_service": False, "profile.password_manager_enabled": False, "profile.password_manager_leak_detection": False})
    Maximize Browser Window

Login As Standard User
    Input Text        id:user-name      ${VALID_USER}
    Input Password    id:password       ${PASSWORD}
    Click Button      id:login-button
    Wait Until Page Contains Element    css:.inventory_list

Open Swag Labs And Login
    Open Swag Labs
    Login As Standard User