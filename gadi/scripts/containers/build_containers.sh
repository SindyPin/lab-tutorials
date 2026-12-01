#!/bin/bash
# Run this on your OWN computer (Linux or WSL with Singularity installed), not on Gadi.
# Gadi does not let users build containers, it only runs them.
# Source: 1_Mt_Robin.ipynb, cells 74, 76, 78.

singularity build --fakeroot select_setup.sif select_setup.def
singularity build --fakeroot main_function.sif main_function.def
sudo singularity build p_values.sif p_values.def

# Then copy the .sif files to Gadi (see README, "Order of work").
