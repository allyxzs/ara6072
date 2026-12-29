CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6072-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6072 demo
grafico:
	./bin/ara6072 grafico assets/grafico.svg
serve:
	./bin/ara6072 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6072 demo
	./bin/ara6072 grafico /tmp/ara6072-grafico.svg
	diff assets/grafico.svg /tmp/ara6072-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6072-bin
clean:
	rm -f bin/ara6072-bin
