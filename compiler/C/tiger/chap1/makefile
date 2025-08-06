a.out: main.o prog1.o slp.o util.o
	cc -Wall -Wextra -Werror -g main.o prog1.o slp.o util.o

main.o: main.c slp.h util.h
	cc -Wall -Wextra -Werror -g -c main.c

prog1.o: prog1.c slp.h util.h
	cc -Wall -Wextra -Werror -g -c prog1.c

slp.o: slp.c slp.h util.h
	cc -Wall -Wextra -Werror -g -c slp.c

util.o: util.c util.h
	cc -Wall -Wextra -Werror -g -c util.c

clean: 
	rm -f a.out util.o prog1.o slp.o main.o
