BUILD_DIR = generated # Variable for the output directory
LANGUAGES = en
SEPARATOR = "---------------------------------------------------------"

clean:
	rm -Rf $(BUILD_DIR)

setup:
	pip3 install --upgrade pip && \
	pip3 install --force-reinstall -r requirements.txt && \
	pip3 install --upgrade --force-reinstall properdocs && \
	pip3 install --upgrade --force-reinstall mkdocs-materialx

serve:
	make clean
	@echo "Serving ProperDocs site..."
	@trap 'echo "Stopping ProperDocs server..."; pkill -f "properdocs serve"' SIGINT SIGTERM; \
	properdocs serve --dev-addr 127.0.0.1:8000 --config-file config/en/properdocs.yml & \
	wait

build:
	@echo ""
	@echo "Preparing to build..."
	make clean
	mkdir -p $(BUILD_DIR)
	@echo ""
	@echo "$(SEPARATOR)"
	@echo "Building ProperDocs sites..."
	$(foreach lang, $(LANGUAGES), \
	    echo ""; \
	    echo "$(SEPARATOR)"; \
		echo "Building $(lang)..."; \
		properdocs build -f config/$(lang)/properdocs.yml --clean; \
	)

killserve:
	pkill -f "properdocs serve"