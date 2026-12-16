# Mini-Chat-H
### Sistema de geração de texto baseado em modelos de N-gramas, desenvolvido em Haskell.

## 1. Sobre o projecto

O Mini-Chat-H é um projecto académico desenvolvido na linguagem Haskell, cujo objectivo é implementar um sistema de geração automática de texto através de modelos estatísticos de linguagem baseados em N-gramas.

O sistema analisa um corpus textual, identifica padrões e frequências de palavras, constrói modelos probabilísticos e utiliza esses modelos para gerar sequências de texto.

A aplicação disponibiliza uma interface de conversação através da linha de comandos, permitindo ao utilizador interagir com o modelo treinado e controlar determinados parâmetros de geração.

## 2. Objectivos

### Objectivo geral

Desenvolver um sistema de geração de texto em Haskell, aplicando conceitos de programação funcional, processamento de texto, modelação estatística e avaliação de modelos de linguagem.

### Objectivos específicos

- Implementar um tokenizador para processamento de texto.
- Construir modelos estatísticos de linguagem baseados em N-gramas.
- Implementar mecanismos de treino e cálculo de probabilidades.
- Avaliar os modelos através da métrica de perplexidade.
- Desenvolver um gerador pseudoaleatório funcional.
- Implementar a geração de texto através de amostragem probabilística.
- Criar mecanismos de persistência para guardar e recuperar modelos.
- Desenvolver uma interface de conversação através do terminal.

## 3. Tecnologias utilizadas

| Tecnologia | Finalidade |
|---|---|
| Haskell | Linguagem de programação |
| GHC | Compilador Haskell |
| GHCi | Ambiente interactivo |
| Data.Map | Estruturas de dados associativas |
| Data.Set | Gestão de conjuntos de palavras |
| Git | Controlo de versões |
| GitHub | Hospedagem e colaboração no projecto |

## 4. Arquitectura do projecto

O projecto encontra-se organizado em módulos, de acordo com as responsabilidades de cada componente.

```text
minichat-h-04/
│
├── src/
│   ├── Main.hs
│   ├── Chat.hs
│   ├── Tokenizador.hs
│   ├── Modelo.hs
│   ├── Treino.hs
│   ├── Geracao.hs
│   └── Persistencia.hs
│
├── dados/
│   └── corpus.txt
│
├── modelos/
│   └── modelo.txt
│
├── docs/
│   └── relatorio.pdf
│
└── README.md
```

### Descrição dos módulos

| Módulo | Responsabilidade |
|---|---|
| `Main.hs` | Ponto de entrada da aplicação e gestão dos modos de utilização. |
| `Tokenizador.hs` | Processamento do texto, divisão em tokens e construção de N-gramas. |
| `Modelo.hs` | Definição da estrutura de dados do modelo de linguagem. |
| `Treino.hs` | Treino dos modelos, cálculo de probabilidades, distribuição e perplexidade. |
| `Geracao.hs` | Geração pseudoaleatória e produção de texto através de amostragem probabilística. |
| `Persistencia.hs` | Gravação e carregamento dos modelos. |
| `Chat.hs` | Gestão da interface de conversação e interpretação dos comandos. |

## 5. Funcionamento do sistema

O funcionamento do Mini-Chat-H compreende as seguintes etapas:

1. **Leitura do corpus:** carregamento do ficheiro de texto utilizado como fonte de dados.
2. **Tokenização:** transformação do conteúdo textual numa sequência de tokens.
3. **Divisão dos dados:** separação dos dados em conjuntos de treino e teste.
4. **Treino:** construção dos modelos de linguagem, nomeadamente bigramas e trigramas.
5. **Avaliação:** cálculo da perplexidade para comparar o desempenho dos modelos.
6. **Persistência:** armazenamento do modelo seleccionado.
7. **Geração:** produção de novas sequências de texto através de amostragem probabilística.
8. **Conversação:** interacção com o utilizador através da linha de comandos.

## 6. Funcionalidades

O sistema disponibiliza as seguintes funcionalidades:

- Tokenização e processamento de texto.
- Construção de modelos de bigramas e trigramas.
- Estimação de probabilidades com suavização de Laplace.
- Cálculo de perplexidade.
- Comparação e selecção de modelos.
- Geração pseudoaleatória de números.
- Amostragem probabilística com controlo de temperatura.
- Geração automática de sequências de palavras.
- Paragem da geração mediante determinadas condições.
- Gravação e carregamento de modelos.
- Interface interactiva através do terminal.

## 7. Requisitos

Para executar o projecto, é necessário ter instalado:

- GHC (Glasgow Haskell Compiler).
- Cabal ou ambiente equivalente para gestão de dependências, quando necessário.
- Pacotes Haskell `base` e `containers`.
- Sistema operativo compatível com o ambiente de desenvolvimento Haskell.

## 8. Instalação e execução

### 8.1. Clonar o repositório

```bash
git clone https://github.com/ernestonematabula34/minichat-h-04.git
```

### 8.2. Entrar na pasta do projecto

```bash
cd minichat-h-04
```

### 8.3. Compilar a aplicação

```bash
ghc -Wall -isrc src/Main.hs -o minichat
```

### 8.4. Consultar os modos de utilização

```bash
./minichat
```

A aplicação apresenta os seguintes modos:

```text
Mini-Chat-H

Modos de utilizacao:
  treinar <corpus> [modelo]
  chat [modelo]
```

### 8.5. Treinar um modelo

Para treinar os modelos a partir do corpus disponibilizado:

```bash
./minichat treinar dados/corpus.txt modelos/modelo.txt
```

Durante o processo, a aplicação efectua o treino dos modelos de bigramas e trigramas, calcula as respectivas perplexidades e selecciona o modelo com melhor resultado.

### 8.6. Iniciar uma conversação

Depois de existir um modelo guardado, executar:

```bash
./minichat chat modelos/modelo.txt
```

O sistema inicia a interface interactiva:

```text
Mini-Chat-H. Escreva /sair para terminar.
Utilizador>
```

## 9. Comandos disponíveis no chat

| Comando | Descrição |
|---|---|
| `/info` | Apresenta informações e estatísticas do modelo. |
| `/temperatura valor` | Altera a temperatura utilizada na geração. |
| `/sair` | Termina a sessão de conversação. |

Exemplo:

```text
Utilizador> /info
Modelo> Modelo de bigramas | vocabulario: 2718 palavras | contextos: 2718

Utilizador> /temperatura 0.7

Utilizador> /sair
Ate a proxima!
```

## 10. Conceitos técnicos aplicados

O desenvolvimento do Mini-Chat-H envolve conceitos fundamentais de programação funcional e processamento de linguagem natural.

**Modelos de N-gramas:** representam sequências de palavras utilizadas para estimar a probabilidade de ocorrência de uma palavra seguinte, considerando o contexto anterior.

**Suavização de Laplace:** técnica utilizada para evitar probabilidades nulas em situações em que determinadas palavras não foram observadas num contexto de treino.

**Perplexidade:** métrica utilizada para avaliar a capacidade preditiva de um modelo de linguagem. Em termos gerais, valores menores indicam melhor desempenho sobre os dados de avaliação.

**Gerador congruencial linear (LCG):** algoritmo utilizado para produzir sequências pseudoaleatórias a partir de uma semente.

**Temperatura:** parâmetro que modifica a distribuição probabilística utilizada na selecção dos tokens, influenciando a diversidade da geração.

**Avaliação preguiçosa:** característica de Haskell que permite trabalhar com estruturas potencialmente infinitas, como a sequência de números pseudoaleatórios, sem calcular antecipadamente todos os seus elementos.

## 11. Limitações conhecidas

O Mini-Chat-H utiliza modelos estatísticos de N-gramas, pelo que apresenta algumas limitações:

- A geração depende das frequências e dos padrões encontrados no corpus.
- Não possui compreensão semântica profunda do texto.
- Pode produzir sequências gramaticalmente incorrectas ou sem coerência contextual.
- A qualidade da geração depende da dimensão e diversidade do corpus utilizado.
- O contexto considerado é limitado pela ordem do modelo.

Estas limitações são inerentes à abordagem estatística adoptada e constituem oportunidades para futuras melhorias.

## 12. Possíveis melhorias futuras

- Implementação de modelos de ordem superior.
- Melhoria dos mecanismos de avaliação.
- Introdução de estratégias mais robustas de divisão dos dados.
- Desenvolvimento de uma interface gráfica.
- Experimentação com corpora de diferentes domínios.
- Comparação com outras abordagens de modelação de linguagem.

## 13. Contexto académico

**Instituição:** Universidade Agostinho Neto (UAN)  
**Faculdade:** Faculdade de Ciências Naturais  
**Curso:** Ciências da Computação  
**Disciplina:** Programação Não Procedimental  
**Projecto:** Mini-Chat-H  
**Linguagem:** Haskell

## 14. Autoria e colaboração

Projecto desenvolvido em grupo, no âmbito da disciplina de Programação Não Procedimental.

O desenvolvimento encontra-se organizado por módulos e responsabilidades individuais, com integração através do Git e GitHub.

## 15. Licença

Projecto desenvolvido para fins académicos. A sua utilização, distribuição ou adaptação deve respeitar as orientações definidas pelos autores e pela instituição de ensino.

## Equipa

António Mfitu

Ernesto Nematabula 

Honório Zola 

