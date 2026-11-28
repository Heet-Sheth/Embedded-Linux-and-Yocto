CROSS_COMPILE ?=
CC := $(CROSS_COMPILE)gcc

CFLAGS  := -Wall -Wextra -O2
LDFLAGS := -L. -Wl,-rpath,'$$ORIGIN'
LDLIBS  := -lmessage

TARGET := hello
LIB    := libmessage.so

.PHONY: all clean

all: $(LIB) $(TARGET)

# Compile library source as Position-Independent Code (-fPIC)
message.o: message.c message.h
	$(CC) $(CFLAGS) -fPIC -c $< -o $@

# Link shared library
$(LIB): message.o
	$(CC) -shared $^ -o $@

# Compile main application object
main.o: main.c message.h
	$(CC) $(CFLAGS) -c $< -o $@

# Link executable against libmessage.so with $ORIGIN runtime search path
$(TARGET): main.o $(LIB)
	$(CC) main.o $(LDFLAGS) $(LDLIBS) -o $@

clean:
	rm -f *.o $(TARGET) $(LIB)