*** Settings ***
Library     SeleniumLibrary


*** Variables ***
#Dados do teste
${NomeDaMusica}     renan oliveira

#Variáveis de configuração
${URL}          https://www.youtube.com/
${Browser}      chrome


#Elementos
${Input_Pesquisa}       //Input[@name="search_query"]
${button_Pesquisa}      //button[@aria-label="Search"]
${Primeiro}             (//yt-formatted-string[@class="style-scope ytd-video-renderer"])[1]
${Prova}                (//yt-touch-feedback-shape[@class="yt-spec-touch-feedback-shape yt-spec-touch-feedback-shape--touch-response-inverse"])[1]


*** Keywords ***
Dado que eu acesso o site do youtube
        Open Browser    ${URL}  ${Browser}
        Maximize Browser Window

Quando digito o nome da música
        Input Text      ${Input_Pesquisa}       ${NomeDaMusica}

E clico no botão buscar
        Click Element   ${button_Pesquisa}

E clico na primeira opção da lista
        Wait Until Element Is Visible   ${Primeiro}     10
        Click Element   ${Primeiro}

Então o vídeo é executado
        Wait Until Element Is Visible   ${Prova}    10
        Element Should Be Visible      ${Prova}
        Sleep   2s
        Close Browser

*** Test Cases ***
Cenário 1: Executar vídeo no site do youtube
    Dado que eu acesso o site do youtube
    Quando digito o nome da música
    E clico no botão buscar
    E clico na primeira opção da lista 
    Então o vídeo é executado