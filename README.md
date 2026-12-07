# Homework 2 — TI0111: Estatística para Engenharia

Repositório referente ao segundo trabalho avaliativo (*Homework 2*) da disciplina **TI0111 — Estatística para Engenharia**, do curso de Engenharia de Computação da **Universidade Federal do Ceará (UFC)**, ministrada pela **Professora Michela Mulas**[cite: 1, 14].

## Descrição do Projeto

O trabalho aplica conceitos de probabilidade discreta e contínua, estimação de parâmetros por máxima verossimilhança, aproximação de distribuições, simulação estocástica, análise de correlação e regressão linear simples (OLS) ao cenário de operação de um serviço web[cite: 1, 3, 5, 6, 7]. A resolução combina fundamentação teórica analítica com simulações e visualizações desenvolvidas em **R**, utilizando a matrícula de maior valor da equipe ($M = 582969$, com $M \bmod 100 = 69$ e $p = 0{,}395$) para parametrizar o modelo[cite: 1, 3, 14].

### Conteúdo do Repositório

- `homework_2.pdf`: Relatório final completo contendo o desenvolvimento teórico, os códigos em R, os gráficos interpretados e a conclusão do trabalho[cite: 1, 2, 13].
- Scripts em R (`*.R`): Códigos executáveis referentes às questões do trabalho (incluindo `questao4.R` para a análise de correlação e regressão linear simples entre $X$ e $T$)[cite: 2, 7].
- Figuras (`*.png`): Gráficos gerados em R para compor a análise visual do relatório[cite: 2, 10, 13].
- `README.md`: Documentação do projeto, instruções de execução, dependências e identificação das contribuições individuais dos integrantes[cite: 2].

## Integrantes e Contribuições Individuais

| Integrante | Matrícula | Contribuições no Trabalho |
| :--- | :---: | :--- |
| **Marisa de Fátima Girão Linhares** | `581121` | Participação na estruturação do trabalho, desenvolvimento teórico/computacional e organização do repositório e relatório. |
| **Moisés Barbosa Miranda de Carvalho** | `582969` | Resolução teórica, implementação em R (`questao4.R`), geração/exportação das figuras e redação da **Questão 4** (amostragem emparelhada de $X$ e $T$, correlação de Pearson, regressão linear simples por OLS e análise de resíduos). |
| **Fernanda Silveira Reis** | `582795` | Participação na resolução das questões, revisão técnica do relatório e validação dos resultados. |
| **Vítor Policarpo Caetano** | `579540` | Participação na resolução das questões, implementação/conferência em R e revisão do material entregue. |

*(Nota: Conforme as diretrizes da disciplina, todos os integrantes da equipe estão aptos a explicar e justificar os métodos, cálculos, códigos em R e interpretações apresentados.)*[cite: 2, 3]

## Dependências e Ambiente de Execução

Os scripts em R foram desenvolvidos utilizando exclusivamente os recursos do **R base** e o pacote nativo `stats`, sem necessidade de instalação de pacotes externos[cite: 2, 22].

- **Linguagem:** R (versão 4.x recomendada)
- **IDE recomendada:** RStudio ou VS Code com extensão R
- **Pacotes necessários:** Pacotes padrão do R (`base`, `stats`, `graphics`, `utils`)

## Instruções de Execução

1. Clone ou baixe este repositório para a sua máquina local:
   ```bash
   git clone [https://github.com/marisalinhares/homework_2_estatistica.git](https://github.com/marisalinhares/homework_2_estatistica.git)
