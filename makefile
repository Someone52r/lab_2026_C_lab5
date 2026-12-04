S = main.c bar.c
OBJ = $(S:.c=.o)
bar: $(OBJ)
	gcc -o bar $(OBJ)
%.o: %.c bar.h
	gcc -c $< -o $@
clean:
	rm -f $(OBJ) bar
.PHONY: clean