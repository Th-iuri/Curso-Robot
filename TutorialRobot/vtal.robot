*** Settings ***
Library     SeleniumLibrary


*** Variables ***
${input_user}           //input[@id="user"]
${input_pass}           //input[@id="pass"]
${button_submit}        //button[@id="submit"]



*** Keywords ***
abrir navegador e acessar site
    Open Browser        https://portaloperacional-reg.vtal.intra/portal/#/      chrome



Preencher campos
    Input text      ${input_user}           thiago.iuri.oliveira@cc9999.com
    Input text      ${input_pass}           @7H!ag@0802!
    

clicar em signup
    Click Element   ${button_submit}


    
*** Test Cases ***
Cenário 1: Teste de abrir site
    abrir navegador e acessar site
    Preencher campos
    clicar em signup