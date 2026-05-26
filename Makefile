CXX = g++
CPPFLAGS = -Wall -ggdb

MAIN = test
OBJ = $(MAIN).o HStack.o

$(MAIN).exe: $(OBJ)
	$(CXX) $(CPPFLAGS) $(OBJ) -o $(MAIN).exe

$(OBJ): HStack.hpp

clean:
	rm -f $(OBJ) $(MAIN).exe

run: $(MAIN).exe
	./$(MAIN).exe

.PHONY: clean run