# Projeto Wesley — comparação de algoritmos de ordenação

## Apresentação

Este projeto acadêmico implementa e compara os algoritmos **Insertion Sort** e **Heap Sort** em C. O benchmark executa as duas ordenações sobre conjuntos com diferentes quantidades de elementos, mede o tempo de cada algoritmo e verifica se as saídas estão ordenadas e preservam os valores de entrada.

O propósito é observar experimentalmente o comportamento dos algoritmos estudados em Estruturas de Dados. Os tempos são medidos durante cada execução e podem variar conforme o hardware, o sistema operacional e o compilador.

## Tecnologias utilizadas

- Linguagem C, padrão C11;
- GCC no Linux e MinGW GCC no Windows;
- GNU Make, incluindo GNU Make compatível com MinGW no Windows;
- Code::Blocks;
- Visual Studio Code com a extensão C/C++ da Microsoft para IntelliSense e depuração.

## Estrutura do projeto

```text
Projeto-wesley/
├── .gitignore
├── .vscode/
│   ├── c_cpp_properties.json
│   ├── launch.json
│   └── tasks.json
├── Projeto_Ordenacao.cbp
├── README.md
├── benchmark.c
├── benchmark.h
├── dados.c
├── dados.h
├── dados/
│   └── numeros.txt
├── heap_sort.c
├── insertion_sort.c
├── makefile
├── main.c
└── ordenacao.h
```

O executável (`ordenacao` no Linux ou `ordenacao.exe` no Windows) é gerado durante a compilação e não faz parte da estrutura de fontes.

| Arquivo | Responsabilidade |
|---|---|
| `main.c` | Apresenta o menu, carrega os dados e inicia o benchmark selecionado. |
| `dados.c` | Implementa a leitura e validação dos inteiros do arquivo de entrada. |
| `dados.h` | Define a quantidade de dados esperada e declara `ler_dados()`. |
| `insertion_sort.c` | Implementa o Insertion Sort. |
| `heap_sort.c` | Implementa o Heap Sort. |
| `ordenacao.h` | Declara as funções dos algoritmos de ordenação. |
| `benchmark.c` | Executa os dez casos, mede os tempos e valida as ordenações. |
| `benchmark.h` | Define os resultados do benchmark e declara suas funções. |
| `dados/numeros.txt` | Contém os 100.000 inteiros usados como entrada. |
| `makefile` | Define a compilação, execução e limpeza para Linux e Windows com GNU Make. |
| `Projeto_Ordenacao.cbp` | Projeto do Code::Blocks, com alvos Debug e Release. |
| `.vscode/tasks.json` | Define as tarefas de compilação e execução do VS Code. |
| `.vscode/launch.json` | Define as configurações de depuração do VS Code para Linux e Windows MinGW. |
| `.vscode/c_cpp_properties.json` | Define os caminhos do compilador e as configurações de IntelliSense. |
| `.gitignore` | Lista executáveis e arquivos temporários ignorados pelo Git. |

## Pré-requisitos

### Linux

Instale e disponibilize no `PATH`:

- GCC;
- GNU Make;
- GDB, caso queira usar a depuração do VS Code.

A configuração de IntelliSense fornecida usa `/usr/bin/gcc`. A depuração do VS Code usa `/usr/bin/gdb`.

### Windows

Instale e disponibilize no `PATH`:

- MinGW GCC;
- MinGW GDB, para depuração;
- GNU Make compatível com MinGW. A tarefa do VS Code chama `mingw32-make` no Windows.

O VS Code espera duas variáveis de ambiente para as configurações Windows:

- `MINGW_GCC`: caminho completo para o executável `gcc.exe` do MinGW, utilizado em `.vscode/c_cpp_properties.json`;
- `MINGW_GDB`: caminho completo para o executável `gdb.exe` do MinGW, utilizado em `.vscode/launch.json`.

Configure essas variáveis no ambiente do Windows com os caminhos da instalação existente e reinicie o VS Code para que ele as reconheça. O executável do GNU Make também precisa estar acessível pelo `PATH` para que a tarefa `mingw32-make` seja localizada.

## Como compilar e executar pelo terminal

Execute os comandos a partir da raiz do repositório, onde está o arquivo `makefile`. O programa abre `dados/numeros.txt` usando um caminho relativo à pasta de trabalho atual.

### Linux

```bash
make
make run
make clean
```

`make` compila com `gcc -std=c11 -Wall -Wextra -O2` e gera `ordenacao`. `make run` compila se necessário e executa o programa. `make clean` remove o executável Linux.

### Windows com GNU Make/MinGW

No prompt ou terminal em que `mingw32-make` e MinGW GCC estejam disponíveis no `PATH`, execute:

```text
mingw32-make
mingw32-make run
mingw32-make clean
```

O Makefile detecta o ambiente Windows por `OS=Windows_NT`, gera `ordenacao.exe`, executa esse arquivo pelo alvo `run` e o remove pelo alvo `clean`.

## Como utilizar no Visual Studio Code

1. Abra a pasta raiz do repositório no VS Code; não abra somente um arquivo-fonte.
2. Instale a extensão **C/C++** da Microsoft.
3. No Linux, selecione a configuração de IntelliSense **Linux GCC**. No Windows, selecione **Windows MinGW GCC** e configure `MINGW_GCC` conforme os pré-requisitos.
4. Para compilar, use a tarefa padrão **C: build (debug)** (por exemplo, com `Ctrl+Shift+B`). Ela chama `make` no Linux e `mingw32-make` no Windows, a partir da pasta do projeto. A tarefa passa `-B` e `CFLAGS=-std=c11 -Wall -Wextra -O2 -g` para forçar a compilação com símbolos de depuração.
5. Para compilar e executar pela tarefa, selecione **C: run** em *Terminal > Run Task*. Ela depende de **C: build (debug)** e chama `make run` ou `mingw32-make run`.
6. Para depurar, escolha **C: debug (Linux)** ou **C: debug (Windows MinGW)** na área *Run and Debug*. A configuração chama a tarefa **C: build (debug)** antes de iniciar. A configuração Windows usa `MINGW_GDB`; a configuração Linux aponta para `/usr/bin/gdb`.

As configurações de lançamento usam a raiz do projeto como diretório de trabalho, necessária para a localização relativa de `dados/numeros.txt`.

## Como utilizar no Code::Blocks

1. Abra `Projeto_Ordenacao.cbp`.
2. Selecione ou configure uma instalação do compilador GCC adequada ao sistema. No Windows, use uma instalação MinGW GCC.
3. Compile com **Build** ou pressione **F9**. O projeto define os alvos **Debug** e **Release**, ambos com C11, `-Wall`, `-Wextra` e `-O2`.
4. Execute o programa pelo comando **Run** do Code::Blocks.
5. Mantenha o diretório de trabalho do alvo como a pasta do projeto (`$(PROJECT_DIR)`). Essa configuração permite ao programa localizar `dados/numeros.txt`.

## Dados de entrada e benchmark

O arquivo `dados/numeros.txt` fornece os 100.000 números inteiros utilizados pelo programa. Ao escolher a opção `1` no menu, `main.c` chama `ler_dados()` com esse caminho e com a quantidade `QUANTIDADE_DADOS`. A função em `dados.c` lê exatamente essa quantidade; se os dados forem insuficientes, inválidos ou tiverem conteúdo não branco extra, informa erro e retorna falha. O caminho é relativo à pasta de trabalho, por isso execute o programa a partir da raiz do projeto.

O benchmark executa dez casos, usando prefixos do mesmo vetor de entrada:

| Caso | Elementos |
|---:|---:|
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

Para cada tamanho, o programa prepara cópias idênticas para os algoritmos, mede separadamente a ordenação com `clock()` e apresenta os tempos em segundos no terminal. Também verifica se cada vetor está em ordem crescente e contém os mesmos valores do prefixo original. O tempo observado depende do hardware, sistema operacional, compilador e condições da execução; por isso, os valores devem ser interpretados como resultados da execução local.
