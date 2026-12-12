BUILD_DIR ?= build
CMAKE_ARGS ?=
TARGET ?= abocpp
ARGS ?=
MANIFEST := $(BUILD_DIR)/install_manifest.txt

.PHONY: all configure build clean install uninstall run

all: build

configure:
	cmake -S . -B $(BUILD_DIR) $(CMAKE_ARGS)

$(BUILD_DIR)/CMakeCache.txt:
	$(MAKE) configure

build: $(BUILD_DIR)/CMakeCache.txt
	cmake --build $(BUILD_DIR) -j

clean:
	rm -rf $(BUILD_DIR)

install: build
	cmake --install $(BUILD_DIR)

uninstall:
	@if [ ! -f "$(MANIFEST)" ]; then \
		echo "no $(MANIFEST) found"; \
		exit 1; \
	fi
	@if [ -s "$(MANIFEST)" ]; then \
		tr '\n' '\0' < "$(MANIFEST)" | xargs -0 rm -f --; \
	fi

run: build
	./$(BUILD_DIR)/$(TARGET) $(ARGS)
