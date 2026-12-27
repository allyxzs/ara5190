CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5190-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5190 demo
grafico:
	./bin/ara5190 grafico assets/grafico.svg
serve:
	./bin/ara5190 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5190 demo
	./bin/ara5190 grafico /tmp/ara5190-grafico.svg
	diff assets/grafico.svg /tmp/ara5190-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5190-bin
clean:
	rm -f bin/ara5190-bin
