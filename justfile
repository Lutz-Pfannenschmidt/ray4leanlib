set shell := ["bash", "-euo", "pipefail", "-c"]

default: build

# Install project-local elan, Lean 4.36, and static raylib 6.2.
bootstrap:
    ./scripts/bootstrap.sh

# Build the library and every example.
build:
    ./scripts/build.sh

# Build only the example executables.
examples:
    ./scripts/build.sh basicWindow inputDemo textureDemo textDemo modelDemo shaderDemo musicDemo threeD audioDemo

# Run the headless value/collision tests.
test:
    ./scripts/test.sh

# Open a window on the current desktop. Usage: just run basicWindow
run example:
    ./scripts/run-example.sh {{example}}

# Rebuild and capture compositor + raylib screenshots for every example.
screenshots: examples
    ./scripts/capture-all.sh

# Remove Lean build artifacts.
clean:
    rm -rf .lake

# Run the window smoke test under Xvfb when available.
window-test:
    ./scripts/test-window.sh

# Run the headless tests under valgrind when available.
valgrind:
    ./scripts/test-valgrind.sh

# Check checked-in screenshot dimensions.
screenshot-check:
    python3 scripts/check-screenshots.py
