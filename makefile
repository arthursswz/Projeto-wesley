CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -O2

# Execute o Makefile a partir da raiz do projeto.
FONTES = main.c dados.c insertion_sort.c heap_sort.c benchmark.c

ifeq ($(OS),Windows_NT)
EXECUTAVEL = ordenacao.exe
EXECUTAR = $(EXECUTAVEL)
LIMPAR = cmd.exe /C "if exist $(EXECUTAVEL) del /Q $(EXECUTAVEL)"
else
EXECUTAVEL = ordenacao
EXECUTAR = ./$(EXECUTAVEL)
LIMPAR = rm -f $(EXECUTAVEL)
endif

.PHONY: all run clean

all: $(EXECUTAVEL)

$(EXECUTAVEL): $(FONTES) benchmark.h dados.h ordenacao.h
	$(CC) $(CFLAGS) $(FONTES) -o $(EXECUTAVEL)

run: $(EXECUTAVEL)
	$(EXECUTAR)

clean:
	$(LIMPAR)
