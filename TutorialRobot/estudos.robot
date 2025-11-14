*** Settings ***
Library     SeleniumLibrary


*** Variables ***
${variavel1}      teste 1
${variavel2}      teste 2
${variavel3}      teste 3


*** Keywords ***
abrir site da google
   Open Browser        https://www.google.com/?hl=pt_BR&zx=1760730844153&no_sw_cr=1        chrome 


abrir site da globo
    Open Browser        https://www.globo.com/      chrome

fechar navegador
    Close Browser


    
*** Test Cases ***
Cenário 1: Teste de abrir site google
    abrir site da google
    fechar navegador


Cenário 2: Teste de abrir site globo
    abrir site da globo
    fechar navegador