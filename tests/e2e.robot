*** Settings ***
Documentation    e2e parcours
Resource    ../pages/inscription.resource
Library    SeleniumLibrary


*** Test Cases ***
parcours e2e
    # visiter le site
    Open Browser    https://thrundrz.fr/gestion    chrome
    Maximize Browser Window

    # aller sur la création de compte
    clique creationCompte

    # remplir le formulaire
    remplir nom email siret

    Sleep    3s
    [Teardown]    Close Browser