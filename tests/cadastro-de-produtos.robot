*** Comments ***
Este é um arquivo para desenvolvimento dos testes da funcionalidade de cadastro de produto.

*** Settings ***
Library          SeleniumLibrary
Library          OperatingSystem
resource         ../resources/locators.robot

*** Test Cases ***
scenario: Cadastro de produto realizado com sucesso
   # Cenário de teste para cadastro de produto
   Given Eu estou na página de login do usuário
   And Eu preencho meu nome de usuário
   And Eu preencho minha senha de usuário
   And Eu solicito acesso ao sistema e sou redirecionado para o dashboard
   And Eu clico no menu de cadastro de produto
   And Eu preencho o nome do produto
   And Eu preencho a quantidade do produto
   When Eu confirmo a realização do cadastro do produto
   Then Eu sou informado que o produto foi cadastrado com sucesso

*** Keywords ***   
Eu estou na página de login do usuário
   # Abrir a página inicial de login do usuário no sistema
   Open Browser    ${URL_BASE}    chrome

Eu preencho meu nome de usuário 
   Input Text      ${INPUT_USUARIO}        admin

Eu preencho minha senha de usuário
   Input Text      ${INPUT_SENHA}     123

Eu solicito acesso ao sistema e sou redirecionado para o dashboard    
   Click Button    ${INPUT_BOTAO_LOGIN}

Eu clico no menu de cadastro de produto
   Click Link     ${MENU_CADASTRO} 

Eu preencho o nome do produto
   Input Text     ${INPUT_NOMEPRODUTO}      Produto Teste 

Eu preencho a quantidade do produto
   Input Text     ${INPUT_QUANTIDADE}      10  

Eu confirmo a realização do cadastro do produto
    Click Button    ${BOTAO_CADASTRO}
    Sleep     5s

Eu sou informado que o produto foi cadastrado com sucesso  
   Element Should Contain   ${MENSAGEM_CADASTRO_SUCESSO}    Produto cadastrado com sucesso!
   Capture Page Screenshot    /screensshots/Cadastro-de-produto-realizado-com-sucesso.png

         






