CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5726-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5726 demo
grafico:
	./bin/ara5726 grafico assets/grafico.svg
serve:
	./bin/ara5726 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5726 demo
	./bin/ara5726 grafico /tmp/ara5726-grafico.svg
	diff assets/grafico.svg /tmp/ara5726-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5726-bin
clean:
	rm -f bin/ara5726-bin
