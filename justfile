# Development tasks for the ESPHome fancoil controller configurations.
# Requires just and ESPHome CLI (`pip install esphome`).

set shell := ["bash", "-cu"]

default:
    @just --list

# Validate both controller configurations without building firmware.
validate:
    esphome config example-instance.yaml

# Compile firmware for both controller configurations.
compile:
    esphome compile example-instance.yaml

# Remove ESPHome build artifacts.
clean:
    esphome clean example-instance.yaml
