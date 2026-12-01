# Projeto de Ordenação em C

Projeto acadêmico de comparação entre os algoritmos Insertion Sort e Heap Sort, desenvolvido em C.

## Requisitos

- Windows.
- Code::Blocks com compilador GCC/MinGW.
- Arquivo `dados/numeros.txt`.

## Como executar

1. Abra o arquivo `Projeto_Ordenacao.cbp` no Code::Blocks.
2. Aguarde o carregamento dos arquivos do projeto.
3. Clique em **Build and Run** ou pressione `F9`.
4. Utilize o menu apresentado para executar o benchmark.

## Estrutura do projeto

```text
Projeto-wesley/
├── Projeto_Ordenacao.cbp
├── main.c
├── dados.c
├── dados.h
├── insertion_sort.c
├── heap_sort.c
├── ordenacao.h
├── benchmark.c
├── benchmark.h
├── dados/
│   └── numeros.txt
└── resultados/
    └── benchmark.csv
```

## Dados e resultados

- `dados/numeros.txt`: arquivo com os 100.000 números utilizados nos testes.
- `resultados/benchmark.csv`: arquivo onde os resultados do benchmark são exportados.

**Importante:** mantenha a estrutura de pastas original para evitar erros na localização dos arquivos.

---

**Projeto acadêmico — Disciplina de Estruturas de Dados.**