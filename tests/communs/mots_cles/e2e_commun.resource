Language: French

*** Paramètres ***
Documentation    Mots-clés communs aux suites E2E (session navigateur).

Ressource        ../../config/e2e_config.resource


*** Mots-Clés ***
Ouvrir Une Session Navigateur
    [Documentation]    Ouvre un navigateur Chromium (headless par défaut,
    ...    affichage avec --variable NAVIGATEUR_HEADLESS:False), un contexte sans état
    ...    avec les traces activées en cas d'échec et une page vierge.
    New Browser    chromium    headless=${NAVIGATEUR_HEADLESS}
    New Context    tracing=True
    New Page

Fermer Le Navigateur
    [Documentation]    Ferme le navigateur et tous ses contextes à la fin du test.
    Close Browser    CURRENT
