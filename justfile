# List all root recipes and submodules
list:
    @just --list

# Load ./atm_simulator/justfile as a submodule
mod atm_sim 'atm_simulator/justfile'
