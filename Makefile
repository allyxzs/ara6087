CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6087-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6087 demo
grafico:
	./bin/ara6087 grafico assets/grafico.svg
serve:
	./bin/ara6087 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6087 demo
	./bin/ara6087 grafico /tmp/ara6087-grafico.svg
	diff assets/grafico.svg /tmp/ara6087-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6087-bin
clean:
	rm -f bin/ara6087-bin
