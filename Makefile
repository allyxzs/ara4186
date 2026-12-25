CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4186-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4186 demo
grafico:
	./bin/ara4186 grafico assets/grafico.svg
serve:
	./bin/ara4186 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4186 demo
	./bin/ara4186 grafico /tmp/ara4186-grafico.svg
	diff assets/grafico.svg /tmp/ara4186-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4186-bin
clean:
	rm -f bin/ara4186-bin
