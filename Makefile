.PHONY: doc check install clean ctan

doc:
	l3build doc

check:
	l3build check

install:
	l3build install

clean:
	l3build clean
	rm -rf build

ctan:
	l3build ctan
