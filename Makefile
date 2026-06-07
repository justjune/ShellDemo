CXX = g++
CPPFLAGS = -Wall -ggdb

MAIN = test
OBJ = $(MAIN).o HStack.o

$(MAIN).exe: $(OBJ)
	$(CXX) $(CPPFLAGS) $(OBJ) -o $(MAIN).exe

%.o: %.cpp
	$(CXX) $(CPPFLAGS) -c $<

$(MAIN).o: HStack.hpp
HStack.o: HStack.hpp

run:
	./$(MAIN).exe

clean:
	rm -f *.o *.exe

all: $(MAIN).exe run clean

.PHONY: all clean run