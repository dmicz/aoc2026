all: day1p1 day1p2

day1p1: day1p1.o
	ld -o day1p1 day1p1.o -lSystem -syslibroot `xcrun -sdk macosx --show-sdk-path` -e _start -arch arm64

day1p1.o: day1p1.s
	as -arch arm64 -o day1p1.o day1p1.s

day1p2: day1p2.o
	ld -o day1p2 day1p2.o -lSystem -syslibroot `xcrun -sdk macosx --show-sdk-path` -e _start -arch arm64

day1p2.o: day1p2.s
	as -arch arm64 -o day1p2.o day1p2.s

.PHONY: all
