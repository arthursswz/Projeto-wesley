CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -O2

FONTES = main.c dados.c insertion_sort.c heap_sort.c benchmark.c

all: ordenacao

ordenacao: $(FONTES)
	$(CC) $(CFLAGS) $(FONTES) -o ordenacao

run: ordenacao
	./ordenacao

clean:
	rm -f ordenacao
