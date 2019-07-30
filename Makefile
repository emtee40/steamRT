PYTHON = python3
export PYTHON

all:

ALL = \
	abi/steam-runtime-abi.json \
	$(NULL)

all: $(ALL)

%.json: %.yaml abi/yaml-to-json.py
	$(PYTHON) abi/yaml-to-json.py $@ < $<

check: all
	prove --exec=bash -v tests/*.sh
	prove --exec=$(PYTHON) -v tests/*.py

clean:
	rm -fr $(ALL)
