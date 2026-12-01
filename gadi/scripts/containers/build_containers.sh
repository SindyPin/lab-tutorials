#!/bin/bash
# Run this on your OWN computer (Linux or WSL with Singularity installed), not on Gadi.
# Gadi does not let users build containers, it only runs them.

singularity build --fakeroot stage12_env.sif stage12_env.def
singularity build --fakeroot stage3_env.sif stage3_env.def
sudo singularity build stage4_env.sif stage4_env.def

# Then copy the .sif files to Gadi (see README, "Order of work").
