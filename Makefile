CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4797-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4797 demo
grafico:
	./bin/ara4797 grafico assets/grafico.svg
serve:
	./bin/ara4797 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4797 demo
	./bin/ara4797 grafico /tmp/ara4797-grafico.svg
	diff assets/grafico.svg /tmp/ara4797-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4797-bin
clean:
	rm -f bin/ara4797-bin
