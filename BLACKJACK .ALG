algoritmo "BlackJack"



var
   carta, totalJogador, totalMesa : inteiro
   fichas, aposta, ganho           : inteiro
   opcaoMenu                      : inteiro
   opcao, continuar, pause        : caractere
   jogando, rodando               : logico

procedimento linha
inicio
   escreval("  ========================================================================================================================================================================")
fimprocedimento

procedimento linhaFina
inicio
   escreval("  ----------------------------------------------------------------------------------------------------------------")
fimprocedimento

procedimento desenharCarta(valor: inteiro)
inicio
   escreval("      _ _ _ ")
   escreval("    |      |")

   escolha valor

      caso 1
         escreval("    |  A   |")

      caso 11
         escreval("    |  J   |")

      caso 12
         escreval("    |  Q   |")

      caso 13
         escreval("    |  K   |")

      caso 10
         escreval("    | 10   |")

      outrocaso
         escreval("    |  ", valor, "  |")

   fimescolha

   escreval("    |_ _ _ |")
fimprocedimento

procedimento mostrarCartaJogador(valor: inteiro)
inicio
   escreval("")

   escolha valor

      caso 1
         escreval("  Voce recebeu a carta A, equivalente a 1.")

      caso 11
         escreval("  Voce recebeu a carta J, equivalente a 10.")

      caso 12
         escreval("  Voce recebeu a carta Q, equivalente a 10.")

      caso 13
         escreval("  Voce recebeu a carta K, equivalente a 10.")

      outrocaso
         escreval("  Voce recebeu a carta ", valor, ", equivalente a ", valor, ".")

   fimescolha

   escreval("")
   desenharCarta(valor)
fimprocedimento

procedimento mostrarCartaDealer(valor: inteiro)
inicio
   escreval("")

   escolha valor

      caso 1
         escreval("  Dealer recebeu a carta A, equivalente a 1.")

      caso 11
         escreval("  Dealer recebeu a carta J, equivalente a 10.")

      caso 12
         escreval("  Dealer recebeu a carta Q, equivalente a 10.")

      caso 13
         escreval("  Dealer recebeu a carta K, equivalente a 10.")

      outrocaso
         escreval("  Dealer recebeu a carta ", valor, ", equivalente a ", valor, ".")

   fimescolha

   escreval("")
   desenharCarta(valor)
fimprocedimento

procedimento cabecalho
inicio
   limpatela

   escreval("")
   escreval("")
   escreval("")
   escreval("")
   escreval("                             ########    ####            ####      ############  ####    ##MM                  ####    ::####      ############  ####    ## ")
   escreval("                             ##@@@@##    ####            ####      ############  ####  @@##                    ####    ######      ############  ####  #### ")
   escreval("                             ##    ##    ####          ######++    ####    ####  ####  ####                    ####    ######      ##--    ####  ####  ##   ")
   escreval("                             ##    ##    ####          ########    ####    ####  ####--##                      ####    ######MM    ##@@    ####  ########   ")
   escreval("                             ##    ##    ####          ########    ####    ####  ########                      ####    ########    ####    ####  ########   ")
   escreval("                             ##########  ####          ####  ##    ####          ########                      ####    ##  ####    ####          ########   ")
   escreval("                             ##MM++  ##  ####          ##    ##    ####      ::  ########            mm--      ####  ++##    ##    ####      MM  ########   ")
   escreval("                             ##      ##  ####          ########++  ####    ####  ####  ####          ####      ####  ##########    ####    ####  ####  ##mm ")
   escreval("                             ##      ##  ####        ############  ####    @@##  ####  @@##          ####      ####  ##########--  ####    ####  ####  #### ")
   escreval("                             ##++--++##  ########### ####    ####  ############  ####    ##          ##############  ##MM    ####  ############  ####  ::## ")
   escreval("                             ##########  ########### ####      ##  ############  @@##    ####        ##############  ##      ####  ############  ####    ## ")
   escreval("")
   escreval("                                                                              B L A C K                  J A C K  ")
   linha
fimprocedimento

procedimento mostrarCreditos
inicio
   cabecalho
   escreval("")
   escreval("  +--------------------------------------------------------------+")
   escreval("  |                          CREDITOS                            |")
   escreval("  +--------------------------------------------------------------+")
   escreval("  | Projeto desenvolvido em Portugol / VisualG                   |")
   escreval("  | Nome do projeto: Blackjack                                   |")
   escreval("  | Desenvolvido pelos alunos da Instituto UNIUBE - Campus     |")
   escreval("  | Uberlandia                                                   |")
   escreval("  |Filipe Ant nio Nogueira, RA: 5182698                          |")
   escreval("  |Fábio Henrique Mescua Estv o, RA: 5181921                     |")
   escreval("  |Pyetro Tiago Almeida Miola, RA: 5178737                       |")                             |")
   escreval("  |                                                              |")
   escreval("  |Com auxilio do Professor: Maxwell Gomez                       |")
   escreval("  |Professor de Algoritmos e Estrutura de Dados                  |")
   escreval("  |                                                              |")
   escreval("  | Recursos do jogo:                                            |")
   escreval("  | - Sistema de fichas e apostas                                |")
   escreval("  | - Pagamentos conforme as regras do Blackjack                 |")
   escreval("  | - Menu interativo                                            |")
   escreval("  | - Historia e regras organizadas                              |")
   escreval("  +--------------------------------------------------------------+")
   escreval("")
   escreva("  Pressione ENTER para voltar ao menu: ")
   leia(pause)
fimprocedimento

procedimento mostrarHistoria
inicio
   cabecalho
   escreval("")
   escreval("  +--------------------------------------------------------------+")
   escreval("  |                    HISTORIA DO BLACKJACK                     |")
   escreval("  +--------------------------------------------------------------+")
   escreval("  | O Blackjack e um dos jogos de cartas mais conhecidos do      |")
   escreval("  | mundo. Sua origem e associada a jogos europeus antigos,      |")
   escreval("  | principalmente ao jogo Vingt-et-Un, que significa vinte e um.|")
   escreval("  |                                                              |")
   escreval("  | Com o tempo, o jogo ficou popular em cassinos por misturar   |")
   escreval("  | sorte, risco, estrategia e tomada de decisao.                |")
   escreval("  |                                                              |")
   escreval("  | Neste projeto, a ideia e representar essa logica em VisualG, |")
   escreval("  | mostrando como algoritmos podem simular regras de um jogo.   |")
   escreval("  +--------------------------------------------------------------+")
   escreval("")
   escreva("  Pressione ENTER para voltar ao menu: ")
   leia(pause)
fimprocedimento

procedimento mostrarRegras
inicio
   cabecalho
   escreval("")
   escreval("  +--------------------------------------------------------------+")
   escreval("  |                       REGRAS DO JOGO                         |")
   escreval("  +--------------------------------------------------------------+")
   escreval("  | OBJETIVO                                                     |")
   escreval("  | - Chegar o mais perto possivel de 21 sem estourar.           |")
   escreval("  |                                                              |")
   escreval("  | RODADA                                                       |")
   escreval("  | - O jogador compra cartas ou decide parar.                   |")
   escreval("  | - Se o jogador passar de 21, perde a aposta.                 |")
   escreval("  | - O dealer compra cartas ate chegar em 17 ou mais.           |")
   escreval("  | - Se o dealer passar de 21, o jogador vence.                 |")
   escreval("  | - Se os dois empatarem, a aposta volta para o jogador.       |")
   escreval("  |                                                              |")
   escreval("  | FICHAS E PAGAMENTOS                                          |")
   escreval("  | - Voce escolhe com quantas fichas quer iniciar.              |")
   escreval("  | - Aposta minima: 1 ficha.                                    |")
   escreval("  | - Aposta maxima: o valor do seu saldo atual.                 |")
   escreval("  | - Vitoria normal: pagamento 1:1.                             |")
   escreval("  | - Vitoria com 21: pagamento 3:2.                             |")
   escreval("  | - Derrota: perde o valor apostado.                           |")
   escreval("  +--------------------------------------------------------------+")
   escreval("")
   escreva("  Pressione ENTER para voltar ao menu: ")
   leia(pause)
fimprocedimento

procedimento jogarRodada
inicio

   totalJogador <- 0
   totalMesa <- 0
   jogando <- verdadeiro
   ganho <- 0
   cabecalho

   escreval("")
   escreval("  +--------------------------------------------------------------+")
   escreval("  |                         NOVA RODADA                          |")
   escreval("  +--------------------------------------------------------------+")

   se fichas <= 0 entao
      escreval("  | Voce esta sem fichas para apostar.                           |")
      escreval("  +--------------------------------------------------------------+")
      escreval("")
      escreva("  Pressione ENTER para voltar ao menu: ")
      leia(pause)
   senao

      escreval("  | Saldo atual: ", fichas, " fichas                             |")
      escreval("  | Aposta minima: 1 ficha                                       |")
      escreval("  +--------------------------------------------------------------+")
      escreval("")
      escreva("  Quanto deseja apostar? ")
      leia(aposta)

      enquanto (aposta < 1) ou (aposta > fichas) faca

         escreval("")
         escreval("  APOSTA INVALIDA!")
         escreval("  A aposta deve ser de no minimo 1 ficha e nao pode passar do seu saldo.")
         escreva("  Digite novamente: ")
         leia(aposta)

      fimenquanto

      cabecalho
      escreval("")
      escreval("  +--------------------------------------------------------------+")
      escreval("  |                         MESA DO JOGO                         |")
      escreval("  +--------------------------------------------------------------+")
      escreval("  | Saldo: ", fichas, " fichas                                   |")
      escreval("  | Aposta da rodada: ", aposta, " fichas                        |")
      escreval("  +--------------------------------------------------------------+")
      escreval("")
      escreval("  Distribuindo cartas...")
      escreval("")

      carta <- randi(13) + 1

      se carta > 10 entao
         totalJogador <- totalJogador + 10
      senao
         totalJogador <- totalJogador + carta
      fimse

      mostrarCartaJogador(carta)
      escreval("")
      escreval("  Total atual: ", totalJogador)

      repita

         escreval("")
         linhaFina
         escreval("  [C] Comprar carta")
         escreval("  [P] Parar")
         escreva("  Sua escolha: ")
         leia(opcao)

         se (opcao = "c") ou (opcao = "C") entao

            carta <- randi(13) + 1

            se carta > 10 entao
               totalJogador <- totalJogador + 10
            senao
               totalJogador <- totalJogador + carta
            fimse

            escreval("")
            mostrarCartaJogador(carta)
            escreval("")
            escreval("  Total do jogador: ", totalJogador)

            se totalJogador > 21 entao

               escreval("")
               escreval("  *** VOCE ESTOUROU! ***")

               jogando <- falso

            fimse

         senao

            jogando <- falso

         fimse

      ate jogando = falso

      se totalJogador <= 21 entao

         escreval("")
         linhaFina
         escreval("  VEZ DO DEALER")
         linhaFina

         enquanto totalMesa < 17 faca

            carta <- randi(13) + 1

            se carta > 10 entao
               totalMesa <- totalMesa + 10
            senao
               totalMesa <- totalMesa + carta
            fimse

            mostrarCartaDealer(carta)
            escreval("")
            escreval("  Total dealer: ", totalMesa)

         fimenquanto

         escreval("")
         escreval("  +--------------------------------------------------------------+")
         escreval("  |                         RESULTADO                            |")
         escreval("  +--------------------------------------------------------------+")
         escreval("  | Total do jogador: ", totalJogador)
         escreval("  | Total do dealer:  ", totalMesa)
         escreval("  +--------------------------------------------------------------+")

         se (totalMesa > 21) ou (totalJogador > totalMesa) entao

            escreval("  >>> VOCE VENCEU! <<<")

            se totalJogador = 21 entao
               ganho <- (aposta * 3) div 2
               escreval("  Pagamento 3:2 pela vitoria com 21.")
               escreval("  Voce ganhou ", ganho, " fichas.")
               fichas <- fichas + ganho
            senao
               ganho <- aposta
               escreval("  Pagamento 1:1 pela vitoria normal.")
               escreval("  Voce ganhou ", ganho, " fichas.")
               fichas <- fichas + ganho
            fimse

         senao

            se totalJogador = totalMesa entao

               escreval("  >>> EMPATE! <<<")
               escreval("  Aposta devolvida. Seu saldo nao mudou.")

            senao

               escreval("  >>> VOCE PERDEU! <<<")
               escreval("  Voce perdeu ", aposta, " fichas.")

               fichas <- fichas - aposta

            fimse

         fimse

      senao

         escreval("")
         escreval("  +--------------------------------------------------------------+")
         escreval("  |                         RESULTADO                            |")
         escreval("  +--------------------------------------------------------------+")
         escreval("  >>> VOCE PERDEU! <<<")
         escreval("  Voce perdeu ", aposta, " fichas.")
         fichas <- fichas - aposta

      fimse

      escreval("")
      linhaFina
      escreval("  Saldo atual: ", fichas, " fichas")
      linhaFina
      escreval("")
      escreva("  Pressione ENTER para continuar: ")

      leia(pause)

   fimse

fimprocedimento

procedimento escolherFichas
inicio
   cabecalho
   escreval("")
   escreval("  +--------------------------------------------------------------+")
   escreval("  |                      SALDO INICIAL                           |")
   escreval("  +--------------------------------------------------------------+")
   escreval("  | Antes de comecar, escolha com quantas fichas deseja jogar.   |")
   escreval("  | A aposta minima durante o jogo sera de 1 ficha.              |")
   escreval("  +--------------------------------------------------------------+")
   escreval("")
   escreval("  Quantas fichas voce quer iniciar?")
   escreval("")
   escreva("  >>> ")
   leia(fichas)

   enquanto fichas < 1 faca
      escreval("")
      escreval("  Valor invalido! Comece com pelo menos 1 ficha.")
      escreval("  Quantas fichas voce quer iniciar?")
      escreval("")
      escreva("  >>> ")
      leia(fichas)
   fimenquanto
fimprocedimento

procedimento mostrarMenu
inicio
   cabecalho
   escreval("")
   escreval("  +--------------------------------------------------------------+")
   escreval("  |                         MENU PRINCIPAL                       |")
   escreval("  +--------------------------------------------------------------+")
   escreval("  | Saldo atual: ", fichas, " fichas")
   escreval("  +--------------------------------------------------------------+")
   escreval("  | [1] Jogar rodada                                             |")
   escreval("  | [2] Ler regras                                               |")
   escreval("  | [3] Ler historia do jogo                                     |")
   escreval("  | [4] Ver creditos                                             |")
   escreval("  | [5] Sair do jogo                                             |")
   escreval("  +--------------------------------------------------------------+")
   escreval("")
   escreva("  Opcao escolhida: ")
fimprocedimento

inicio

   escolherFichas
   rodando <- verdadeiro

   repita

      mostrarMenu
      leia(opcaoMenu)

      escolha opcaoMenu

      caso 1
         jogarRodada

      caso 2
         mostrarRegras

      caso 3
         mostrarHistoria

      caso 4
         mostrarCreditos

      caso 5
         rodando <- falso

      outrocaso

         escreval("")
         escreval("  Opcao invalida!")
         escreva("  Pressione ENTER para tentar novamente: ")

         leia(pause)

      fimescolha

   ate rodando = falso

   cabecalho
   escreval("")
   escreval("  +--------------------------------------------------------------+")
   escreval("  |                    OBRIGADO POR JOGAR!                      |")
   escreval("  +--------------------------------------------------------------+")
   escreval("  | Saldo final: ", fichas, " fichas")
   escreval("  +--------------------------------------------------------------+")
   escreval("")

fimalgoritmo