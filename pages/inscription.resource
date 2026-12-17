*** Settings ***
Documentation    home page
Library    SeleniumLibrary
Library    String
Library    FakerLibrary    


*** Variables ***
${creation_compte}    xpath://a[@href='/gestion/newcompte']
${nom_complet}        xpath://input[@placeholder='Jean Dupont']
${email}              xpath://input[@placeholder='contact@societe.com']
${tel}                xpath://input[@placeholder='+33 6 12 34 56 78']
${siret}              xpath://input[@placeholder='12345678901234']
${mdp}                xpath://input[@placeholder='********']
${code_promo}         xpath://input[@placeholder='PROMO2025']


*** Keywords ***
clique creationCompte 
    Click Element    ${creation_compte}
    Wait Until Location Is    https://thrundrz.fr/gestion/newcompte    10s   
    
remplir nom email siret
    ${faux_nom}=      FakerLibrary.Name
    ${faux_email}=    FakerLibrary.Email
    ${faux_siret}=    FakerLibrary.Numerify   
    ${faux_siret}=    Remove String    ${faux_siret}    ${SPACE}

    Wait Until Element Is Visible    ${nom_complet}    10s
    Input Text    ${nom_complet}    ${faux_nom}
    Input Text    ${email}          ${faux_email}
    Input Text    ${siret}          ${faux_siret}
    Log    Nom=${faux_nom} | Email=${faux_email} | SIRET=${faux_siret}
