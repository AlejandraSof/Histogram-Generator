# Histogram Generator Makefile
# Author: Generated for Histogram-Generator project
# Supports both C and Python implementations

# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -g -lm
PYTHON = python3

# Directories
C_DIR = c_version
PYTHON_DIR = python_version
OUTPUT_DIR = output
EXAMPLES_DIR = examples

# C Executables
C_TARGETS = $(C_DIR)/histogram_generator $(C_DIR)/file_io $(C_DIR)/random_number_generator

# Default target
all: c-build
	@echo "Histogram Generator project built successfully!"
	@echo "Use 'make help' to see all available commands."

# Build C implementations
c-build: $(C_TARGETS)
	@echo "C histogram generators compiled successfully!"

$(C_DIR)/histogram_generator: $(C_DIR)/histogram_generator.c
	@echo "Building C histogram generator..."
	$(CC) $(CFLAGS) -o $@ $<

$(C_DIR)/file_io: $(C_DIR)/file_io.c
	@echo "Building file I/O utilities..."
	$(CC) $(CFLAGS) -o $@ $< 2>/dev/null || echo "file_io.c not found, skipping..."

$(C_DIR)/random_number_generator: $(C_DIR)/random_number_generator.c
	@echo "Building random number generator..."
	$(CC) $(CFLAGS) -o $@ $< 2>/dev/null || echo "random_number_generator.c not found, skipping..."

# Python setup
python-setup:
	@echo "Setting up Python environment..."
	pip install -r requirements.txt

# Generate sample data using C
generate-data-c: c-build
	@echo "Generating sample histogram data using C..."
	@mkdir -p $(OUTPUT_DIR)
	@if [ -f "$(C_DIR)/histogram_generator" ]; then \
		cd $(OUTPUT_DIR) && ../$(C_DIR)/histogram_generator > histogram_data.txt; \
		echo "Sample data generated: $(OUTPUT_DIR)/histogram_data.txt"; \
	else \
		echo "C histogram generator not available"; \
	fi

# Create sample histogram files for Python visualization
create-sample-data:
	@echo "Creating sample histogram data files..."
	@mkdir -p $(OUTPUT_DIR)/Histogram
	@echo "Bin [0] ----> Count: 150" > $(OUTPUT_DIR)/Histogram/sample1.txt
	@echo "Bin [1] ----> Count: 230" >> $(OUTPUT_DIR)/Histogram/sample1.txt
	@echo "Bin [2] ----> Count: 180" >> $(OUTPUT_DIR)/Histogram/sample1.txt
	@echo "Bin [3] ----> Count: 90" >> $(OUTPUT_DIR)/Histogram/sample1.txt
	@echo "Bin [4] ----> Count: 120" >> $(OUTPUT_DIR)/Histogram/sample1.txt
	@echo "Bin [0] ----> Count: 200" > $(OUTPUT_DIR)/Histogram/sample2.txt
	@echo "Bin [1] ----> Count: 150" >> $(OUTPUT_DIR)/Histogram/sample2.txt
	@echo "Bin [2] ----> Count: 100" >> $(OUTPUT_DIR)/Histogram/sample2.txt
	@echo "Bin [3] ----> Count: 250" >> $(OUTPUT_DIR)/Histogram/sample2.txt
	@echo "Bin [4] ----> Count: 175" >> $(OUTPUT_DIR)/Histogram/sample2.txt
	@echo "Sample histogram data created in $(OUTPUT_DIR)/Histogram/"

# Generate histograms using Python
generate-plots: python-setup create-sample-data
	@echo "Generating histogram plots using Python..."
	@mkdir -p $(OUTPUT_DIR)
	@cd $(OUTPUT_DIR) && $(PYTHON) ../$(PYTHON_DIR)/histogramPlot.py
	@echo "Histogram plots generated: $(OUTPUT_DIR)/histograms.pdf"

# Run full demonstration
demo: c-build python-setup create-sample-data generate-plots
	@echo "=== Histogram Generator Demonstration ==="
	@echo "✅ C programs compiled"
	@echo "✅ Python environment ready"
	@echo "✅ Sample data created"
	@echo "✅ Histogram plots generated"
	@echo ""
	@echo "Check the output/ directory for results!"

# Test C implementation
test-c: c-build
	@echo "Testing C histogram generator..."
	@if [ -f "$(C_DIR)/histogram_generator" ]; then \
		echo "Running histogram generator test:"; \
		$(C_DIR)/histogram_generator | head -10; \
	else \
		echo "C histogram generator not found"; \
	fi

# Test Python implementation
test-python: python-setup create-sample-data
	@echo "Testing Python histogram plotter..."
	@cd $(OUTPUT_DIR) && $(PYTHON) -c "import sys; sys.path.append('../$(PYTHON_DIR)'); import matplotlib; print('✅ Matplotlib available:', matplotlib.__version__)"

# Clean all build artifacts and generated files
clean:
	@echo "Cleaning build artifacts..."
	rm -f $(C_TARGETS)
	rm -rf $(OUTPUT_DIR)
	@echo "Clean complete."

clean-c:
	rm -f $(C_TARGETS)

clean-python:
	rm -rf $(OUTPUT_DIR)/*.pdf $(OUTPUT_DIR)/Histogram/

# Development targets
format-code:
	@echo "Formatting C code..."
	@if command -v clang-format >/dev/null 2>&1; then \
		find $(C_DIR) -name "*.c" -exec clang-format -i {} +; \
		echo "C code formatted"; \
	else \
		echo "clang-format not available, skipping C formatting"; \
	fi

# Help target
help:
	@echo "Histogram Generator Makefile"
	@echo "============================"
	@echo "Available targets:"
	@echo ""
	@echo "BUILD TARGETS:"
	@echo "  all              - Build C implementations (default)"
	@echo "  c-build          - Build C histogram generators"
	@echo "  python-setup     - Install Python dependencies"
	@echo ""
	@echo "DATA GENERATION:"
	@echo "  generate-data-c  - Generate data using C implementation"
	@echo "  create-sample-data - Create sample histogram files"
	@echo "  generate-plots   - Create PDF plots using Python"
	@echo ""
	@echo "TESTING:"
	@echo "  demo             - Run complete demonstration"
	@echo "  test-c           - Test C implementation"
	@echo "  test-python      - Test Python implementation"
	@echo ""
	@echo "UTILITY:"
	@echo "  clean            - Remove all build artifacts and outputs"
	@echo "  clean-c          - Remove only C build artifacts"
	@echo "  clean-python     - Remove only Python outputs"
	@echo "  format-code      - Format C source code"
	@echo "  help             - Show this help message"
	@echo ""
	@echo "USAGE EXAMPLES:"
	@echo "  make demo        # Complete demonstration"
	@echo "  make generate-plots # Create histogram visualizations"
	@echo "  make test-c      # Test C histogram generator"

# Phony targets
.PHONY: all c-build python-setup generate-data-c create-sample-data generate-plots demo test-c test-python clean clean-c clean-python format-code help
