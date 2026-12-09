# Documentação do Corpus — Mini-Chat-H

## 1. Introdução

O corpus do projecto Mini-Chat-H é um conjunto de textos em língua portuguesa, organizado para servir de base ao treino de um modelo de geração automática de texto utilizando a abordagem de n-gramas.

O corpus foi organizado em diferentes áreas temáticas, procurando proporcionar diversidade vocabular e contextual ao modelo.

## 2. Caracterização do corpus

- **Ficheiro:** `dados/corpus.txt`
- **Idioma:** Português
- **Quantidade de palavras:** 20 905
- **Quantidade total de tokens:** 23 780
- **Vocabulário distinto:** 2 743 tokens
- **Formato:** Texto simples (.txt)

O conjunto ultrapassa o requisito mínimo de 20 000 palavras estabelecido no enunciado do projecto.

## 3. Áreas temáticas

O corpus contempla os seguintes temas:

1. Língua portuguesa, cultura e sociedade;
2. Educação e aprendizagem;
3. Fundamentos da informática;
4. Redes de computadores e Internet;
5. Cibersegurança e protecção de dados;
6. Programação e desenvolvimento de software;
7. Algoritmos e estruturas de dados;
8. Bases de dados e sistemas de informação;
9. Matemática e ciência;
10. Sistemas operativos e arquitectura de computadores.

## 4. Palavras-chave

Entre as principais palavras-chave presentes no corpus encontram-se:

Computador, hardware, software, algoritmo, programação, linguagem, variável, função, dados, informação, rede, Internet, protocolo, endereço IP, servidor, cliente, router, segurança, ameaça, vulnerabilidade, autenticação, encriptação, base de dados, tabela, consulta, sistema operativo, processo, thread, memória, processador, ficheiro e Linux.

## 5. Origem e elaboração do conteúdo

O corpus foi seleccionado, elaborado e organizado pelo grupo, com base nos temas definidos para o projecto.

Na preparação dos conteúdos foi utilizada assistência de inteligência artificial, como ferramenta de apoio à elaboração textual, organização temática e desenvolvimento de conteúdos em língua portuguesa.

Foram também consideradas referências bibliográficas e documentais especializadas para a fundamentação e validação dos conceitos técnicos abordados.

## 6. Referências bibliográficas e documentais

As seguintes obras e documentos foram seleccionados como referências de apoio para os diferentes domínios temáticos do corpus:

- KUROSE, James F.; ROSS, Keith W. *Computer Networking: A Top-Down Approach*. Pearson.
- SILBERSCHATZ, Abraham; GALVIN, Peter B.; GAGNE, Greg. *Operating System Concepts*. Wiley.
- ELMASRI, Ramez; NAVATHE, Shamkant B. *Fundamentals of Database Systems*. Pearson.
- TANENBAUM, Andrew S.; AUSTIN, Todd. *Structured Computer Organization*. Pearson.
- IEEE COMPUTER SOCIETY. *Guide to the Software Engineering Body of Knowledge (SWEBOK)*.
- NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY. *The NIST Cybersecurity Framework (CSF) 2.0*. 2024.
- OPENSTAX. *Introduction to Computer Science*.

**Nota bibliográfica:** estas referências constituem fontes de apoio para consulta e fundamentação dos conceitos. A sua inclusão como fontes efectivamente consultadas deverá ser confirmada pelo grupo, com verificação dos dados editoriais e dos conteúdos utilizados.

## 7. Processamento e tokenização

O processamento do corpus foi realizado através do módulo `Tokenizador.hs`, responsável pela transformação do texto em tokens.

O módulo executa as seguintes operações:

- Conversão dos caracteres para minúsculas;
- Separação de determinados sinais de pontuação;
- Identificação das palavras;
- Construção do vocabulário de tokens distintos;
- Preparação dos dados para a geração de n-gramas.

## 8. Resultados da verificação

Após a execução dos testes no ambiente GHCi, foram obtidos os seguintes resultados:

| Indicador          | Resultado |
| ------------------ | --------: |
| Palavras no corpus |    20 905 |
| Tokens extraídos   |    23 780 |
| Tokens distintos   |     2 743 |

Os resultados demonstram que o ficheiro foi carregado e processado correctamente pelo módulo de tokenização.

## 9. Conclusão

O corpus do Mini-Chat-H apresenta uma diversidade temática que permite trabalhar diferentes contextos linguísticos e vocabulares.

Com 20 905 palavras, cumpre o requisito quantitativo mínimo estabelecido para o projecto. A sua tokenização foi executada com sucesso, permitindo preparar os dados para as etapas seguintes de treino do modelo e geração de texto.
