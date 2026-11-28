# Comparação de Algoritmos de Ordenação em C

Projeto acadêmico desenvolvido na disciplina de Estruturas de Dados, com o objetivo de implementar, executar e comparar o desempenho dos algoritmos **Insertion Sort** e **Heap Sort**, utilizando a linguagem C.

O projeto utiliza um conjunto de 100.000 números inteiros e realiza testes com diferentes quantidades de elementos, permitindo observar na prática como a complexidade dos algoritmos influencia o tempo de execução.

## Objetivos

- Implementar os algoritmos Insertion Sort e Heap Sort em C.
- Aplicar modularização por meio de arquivos `.c` e `.h`.
- Trabalhar com alocação dinâmica de memória.
- Realizar benchmarks com diferentes tamanhos de entrada.
- Medir e comparar o tempo de execução dos algoritmos.
- Validar os resultados das ordenações.
- Exportar os resultados para um arquivo CSV.

## Tecnologias e recursos utilizados

- Linguagem C (padrão C11).
- GCC (GNU Compiler Collection).
- Visual Studio Code.
- Bibliotecas padrão de C:
  - `stdio.h`: entrada, saída e manipulação de arquivos.
  - `stdlib.h`: alocação e liberação dinâmica de memória.
  - `string.h`: operações de cópia e comparação de memória.
  - `time.h`: medição do tempo de execução.
  - `ctype.h`: classificação de caracteres.

## Estrutura do projeto

```text
Projeto-wesley/
│
├── main.c
├── dados.c
├── dados.h
├── insertion_sort.c
├── heap_sort.c
├── ordenacao.h
├── benchmark.c
├── benchmark.h
│
├── dados/
│   └── numeros.txt
│
└── resultados/
    └── benchmark.csv
```

### Responsabilidade dos arquivos

| Arquivo | Responsabilidade |
|---|---|
| `main.c` | Menu principal, inicialização e controle do programa. |
| `dados.c` | Leitura e validação dos dados do arquivo TXT. |
| `dados.h` | Declaração da função de leitura. |
| `insertion_sort.c` | Implementação do Insertion Sort. |
| `heap_sort.c` | Implementação do Heap Sort. |
| `ordenacao.h` | Declarações das funções de ordenação. |
| `benchmark.c` | Execução dos testes, medição de tempo e validação. |
| `benchmark.h` | Estrutura dos resultados e declarações das funções do benchmark. |

## Funcionamento do projeto

### 1. Leitura dos dados

O programa carrega os números inteiros armazenados em `dados/numeros.txt`.

São esperados exatamente 100.000 números inteiros.

A função `ler_dados()` realiza:

- Abertura do arquivo para leitura.
- Alocação dinâmica de memória com `malloc()`.
- Leitura dos números utilizando `fscanf()`.
- Verificação de dados inválidos ou insuficientes.
- Verificação de conteúdo extra após os números.
- Liberação de memória em caso de erro.
- Retorno do vetor contendo os dados.

### 2. Preparação dos testes

O benchmark realiza 10 testes, aumentando progressivamente a quantidade de elementos:

| Teste | Quantidade |
|---|---:|
| 1 | 10.000 |
| 2 | 20.000 |
| 3 | 30.000 |
| 4 | 40.000 |
| 5 | 50.000 |
| 6 | 60.000 |
| 7 | 70.000 |
| 8 | 80.000 |
| 9 | 90.000 |
| 10 | 100.000 |

Para cada teste, são criados dois vetores independentes:

- Um para o Insertion Sort.
- Outro para o Heap Sort.

Ambos recebem cópias idênticas do mesmo prefixo do vetor original.

As cópias são preparadas antes da medição de tempo, garantindo que o tempo de preparação dos dados não interfira na medição dos algoritmos.

### 3. Medição de desempenho

A medição é realizada utilizando `clock()` e `CLOCKS_PER_SEC`, disponíveis em `time.h`.

O programa registra o início e o fim da execução de cada algoritmo e calcula o tempo em segundos.

A fórmula utilizada é:

```c
tempo = (double)(fim - inicio) / CLOCKS_PER_SEC;
```

A medição considera somente a execução da função de ordenação. A preparação dos vetores e as validações são realizadas fora do intervalo medido.

**Observação:** `clock()` mede tempo de CPU, não necessariamente o tempo real decorrido no relógio.

### 4. Validação das ordenações

O projeto utiliza duas verificações para cada algoritmo.

**`esta_ordenado()`**

Verifica se os elementos estão organizados em ordem crescente, comparando cada elemento com o anterior.

**`mesmos_elementos()`**

Verifica se o algoritmo preservou todos os valores originais.

Para isso, são criadas cópias dos vetores, que são ordenadas e posteriormente comparadas utilizando `memcmp()`.

Dessa forma, o projeto verifica duas propriedades:

- Os números estão em ordem crescente?
- Todos os elementos originais foram preservados?

Uma ordenação somente é considerada válida quando as duas condições são verdadeiras.

### 5. Armazenamento dos resultados

Os resultados são armazenados na estrutura `ResultadoBenchmark`, que contém:

- Quantidade de elementos.
- Tempo de execução do Insertion Sort.
- Tempo de execução do Heap Sort.
- Indicador de validade do Insertion Sort.
- Indicador de validade do Heap Sort.

Os resultados podem ser apresentados no terminal e exportados para um arquivo CSV.

O arquivo de saída utilizado é:

```text
resultados/benchmark.csv
```

## Complexidade dos algoritmos

### Insertion Sort

Algoritmo que organiza os elementos por inserção, construindo progressivamente uma sequência ordenada.

- Melhor caso: O(n).
- Caso médio: O(n²).
- Pior caso: O(n²).

Seu desempenho tende a piorar significativamente conforme o tamanho da entrada aumenta.

### Heap Sort

Algoritmo baseado na estrutura de dados Heap, utilizando as propriedades de uma árvore binária representada em vetor.

- Melhor caso: O(n log n).
- Caso médio: O(n log n).
- Pior caso: O(n log n).

Apresenta desempenho mais eficiente para conjuntos maiores de dados, considerando as complexidades assintóticas.

## Resultados experimentais

A tabela apresenta os tempos médios registrados nos testes controlados, em segundos.

| Elementos | Insertion Sort | Heap Sort |
|---:|---:|---:|
| 10.000 | 0,006422 | 0,000543 |
| 20.000 | 0,025634 | 0,001157 |
| 30.000 | 0,062327 | 0,001810 |
| 40.000 | 0,102570 | 0,002444 |
| 50.000 | 0,159577 | 0,003119 |
| 60.000 | 0,235887 | 0,003819 |
| 70.000 | 0,315736 | 0,004504 |
| 80.000 | 0,427235 | 0,005244 |
| 90.000 | 0,543434 | 0,006070 |
| 100.000 | 0,653370 | 0,006625 |

### Análise dos resultados

Os resultados demonstram uma diferença significativa de desempenho entre os dois algoritmos.

Com 100.000 elementos:

- Insertion Sort: aproximadamente 0,653370 segundos.
- Heap Sort: aproximadamente 0,006625 segundos.

O Heap Sort apresentou desempenho aproximadamente 98,6 vezes mais rápido nessa execução de referência.

O crescimento do tempo do Insertion Sort é compatível com sua complexidade quadrática O(n²), enquanto o Heap Sort apresenta crescimento compatível com O(n log n).

Os tempos podem variar de acordo com o hardware, sistema operacional e condições de execução.

## Compilação e execução

O projeto utiliza o GCC para compilar todos os arquivos-fonte.

No terminal, dentro da pasta raiz do projeto, execute:

**Compilar:**

```bash
gcc -std=c11 -Wall -Wextra -O2 main.c dados.c insertion_sort.c heap_sort.c benchmark.c -o ordenacao
```

**Executar:**

```bash
./ordenacao
```

### Opções de execução

Ao iniciar, o programa apresenta um menu para executar o benchmark ou encerrar a aplicação.

Após a execução dos testes, os resultados são apresentados no terminal, com a opção de exportação para CSV.

**Pré-requisitos:**
- GCC instalado.
- Arquivo `dados/numeros.txt` disponível.
- Diretório `resultados/` criado para receber o CSV.

## Conceitos de C trabalhados

Durante o desenvolvimento, foram aplicados conceitos importantes da linguagem:

- Modularização com arquivos `.c` e `.h`.
- Ponteiros e passagem de vetores para funções.
- `const` e proteção contra modificações indevidas.
- Alocação dinâmica com `malloc()`.
- Liberação de memória com `free()`.
- Manipulação de arquivos com `fopen()`, `fscanf()`, `fgetc()` e `fclose()`.
- Cópia e comparação de memória com `memcpy()` e `memcmp()`.
- Estruturas (`struct`).
- Laços de repetição e condições.
- Medição de tempo com `clock()`.
- Validação de dados e tratamento de erros.

## Status do desenvolvimento

- [x] Implementação do Insertion Sort.
- [x] Implementação do Heap Sort.
- [x] Modularização do projeto.
- [x] Leitura e validação dos dados em TXT.
- [x] Alocação dinâmica dos vetores.
- [x] Preparação dos testes de 10.000 a 100.000 elementos.
- [x] Medição do tempo de execução.
- [x] Validação dos resultados das ordenações.
- [x] Apresentação dos resultados no terminal.
- [x] Exportação dos resultados para CSV.
- [x] Execução de testes controlados e análise dos resultados.

---

**Projeto acadêmico — Estruturas de Dados**

Desenvolvido em linguagem C com foco na implementação, modularização, análise de complexidade e comparação experimental de algoritmos de ordenação.