#!/bin/bash
# OPTIONAL helper, not in the original notebook and not tested on Gadi.
# Submits the four Mt Robin stages so each one starts only if the one before finished without error.
# In the original project each stage was submitted by hand after checking the previous output.
# Note: 07_p_values.pbs reads its input from /scratch/ab12/abc123/p_values/, so stage 3 output
# must be copied there first. Use this chain for stages 1 to 3 unless you change that path.

J1=$(qsub 04_select_ivs.pbs)
J2=$(qsub -W depend=afterok:$J1 05_setup.pbs)
J3=$(qsub -W depend=afterok:$J2 06_main.pbs)
echo "Submitted: $J1 -> $J2 -> $J3"
echo "Check with: qstat -u \$USER"
