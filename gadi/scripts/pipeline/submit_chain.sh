#!/bin/bash
# OPTIONAL helper, not tested on Gadi.
# Submits the pipeline stages so each one starts only if the one before finished without error.
# In the original run each stage was submitted by hand after checking the previous output.
# Note: 07_stage4_pvalues.pbs reads its input from /scratch/ab12/abc123/stage4/, so stage 3 output
# must be copied there first. Use this chain for stages 1 to 3 unless you change that path.

J1=$(qsub 04_stage1_select.pbs)
J2=$(qsub -W depend=afterok:$J1 05_stage2_setup.pbs)
J3=$(qsub -W depend=afterok:$J2 06_stage3_model.pbs)
echo "Submitted: $J1 -> $J2 -> $J3"
echo "Check with: qstat -u \$USER"
