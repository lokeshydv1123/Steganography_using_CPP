CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -O2
TARGET := steganography
SOURCES := main.cpp encode.cpp decode.cpp

all: $(TARGET)

$(TARGET): $(SOURCES) encode.h decode.h common.h types.h
	$(CXX) $(CXXFLAGS) $(SOURCES) -o $(TARGET)

clean:
	rm -f $(TARGET) default.bmp output.txt output.c output.sh

.PHONY: all clean
