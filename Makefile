CXX = g++
CPPFLAGS = -Wall -gdb

MAIN = test
OBJ = $(MAIN).o HStack.o

$(MAIN).exe: $(OBJ)
	$(CXX) $(CPPFLAGS) $(OBJ) -o $(MAIN).exe

$(MAIN).o: $(MAIN).cpp
	$(CXX) $(CPPFLAGS) -c $(MAIN).cpp

HStack.o: HStack.cpp
	$(CXX) $(CPPFLAGS) -c HStack.cpp

run:
	./$(MAIN).exe

clean:
	RM *.o *.exe

all: $(MAIN).exe run clean

PHONY: all clean
