CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4168-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4168 demo
grafico:
	./bin/ara4168 grafico assets/grafico.svg
serve:
	./bin/ara4168 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4168 demo
	./bin/ara4168 grafico /tmp/ara4168-grafico.svg
	diff assets/grafico.svg /tmp/ara4168-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4168-bin
clean:
	rm -f bin/ara4168-bin
