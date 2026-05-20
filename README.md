# 🃏 Blackjack em Visual G

> Simulação completa do jogo de Blackjack desenvolvida em VisuAlg (Visual G), com sistema de fichas, apostas e interface interativa no terminal.

---

## 📋 Sobre o Projeto

Este projeto foi desenvolvido como trabalho acadêmico na disciplina de **Algoritmos e Estrutura de Dados** da **Uniube — Universidade de Uberaba**, com orientação do Prof. Maxwell Gomez, e apresentado na **Feira Científica MOSTRATEC 2026**.

O algoritmo simula uma partida completa de Blackjack entre o jogador e o computador (dealer), aplicando as regras oficiais do jogo e conceitos fundamentais de programação como estruturas condicionais, laços de repetição e manipulação de vetores.

---

## 🎯 Funcionalidades

- ✅ Sistema de fichas e apostas configurável pelo jogador
- ✅ Distribuição aleatória de cartas (`randi`)
- ✅ Representação visual das cartas no terminal (ASCII art)
- ✅ Lógica automática do dealer (compra cartas até atingir ≥ 17 pontos)
- ✅ Pagamento 3:2 para vitória com 21 pontos
- ✅ Pagamento 1:1 para vitória normal
- ✅ Detecção de estouro (pontuação > 21), empate (Push) e derrota
- ✅ Menu interativo com opções de jogar, regras, história e créditos
- ✅ Saldo atualizado em tempo real ao longo das rodadas

---

## 🃏 Regras do Jogo

| Situação | Resultado |
|---|---|
| Jogador passa de 21 | Derrota (perde a aposta) |
| Dealer passa de 21 | Vitória do jogador |
| Pontuações iguais | Empate — aposta devolvida |
| Jogador mais próximo de 21 | Vitória normal (1:1) |
| Jogador fecha exatamente 21 | Vitória especial (3:2) |

**Valores das cartas:**
- Cartas numéricas (2–10): valem seu próprio número
- J, Q, K: valem 10 pontos
- Ás (A): vale 1 ponto

---

## 🚀 Como Executar

### Pré-requisitos

- [VisuAlg 3.0](https://visualg3.com.br) instalado

### Passos

1. Clone ou baixe este repositório:
   ```bash
   git clone https://github.com/seu-usuario/blackjack-visualg.git
   ```

2. Abra o VisuAlg.

3. Carregue o arquivo `BLACKJACK_Final.ALG`.

4. Pressione **F9** ou clique em **Executar** para iniciar o jogo.

---

## 🗂️ Estrutura do Código

```
BLACKJACK_Final.ALG
│
├── Variáveis globais
│   ├── carta, totalJogador, totalMesa  → controle de cartas e pontuação
│   └── fichas, aposta, ganho           → sistema financeiro do jogo
│
├── Procedimentos de interface
│   ├── cabecalho          → exibe o título em ASCII art
│   ├── linha / linhaFina  → separadores visuais
│   ├── desenharCarta      → representação ASCII de uma carta
│   ├── mostrarCartaJogador / mostrarCartaDealer
│   └── mostrarMenu        → menu principal com saldo
│
├── Procedimentos de conteúdo
│   ├── mostrarRegras      → regras do jogo
│   ├── mostrarHistoria    → origem do Blackjack
│   └── mostrarCreditos    → equipe e professor orientador
│
├── Procedimentos de lógica
│   ├── escolherFichas     → define o saldo inicial
│   └── jogarRodada        → fluxo completo de uma partida
│
└── Bloco principal
    └── Loop de menu → repita ... ate rodando = falso
```

---

## 📚 Conceitos Aplicados

- Estruturas sequenciais, condicionais (`se/senao`, `escolha`) e de repetição (`repita`, `enquanto`, `para`)
- Vetores e variáveis de controle
- Modularização com procedimentos
- Geração de números aleatórios (`randi`)
- Interface textual com ASCII art

---

## 👥 Autores

| Nome | RA |
|---|---|
| Filipe Antônio Nogueira | 5182698 |
| Fábio Henrique Mescua Estevão | 5181921 |
| Pyetro Tiago Almeida Miola | 5178737 |

**Orientador:** Prof. Maxwell Gomez — Algoritmos e Estrutura de Dados  
**Instituição:** Uniube — Universidade de Uberaba, 4ª C  
**Evento:** Feira Científica MOSTRATEC 2026

---

## 📄 Licença

Este projeto foi desenvolvido para fins acadêmicos e científicos.
