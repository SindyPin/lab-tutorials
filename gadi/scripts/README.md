# Gadi scripts: an example four stage pipeline

Example scripts for the Gadi tutorial in the folder above ([../README.md](../README.md)). They come from a real analysis and were renamed to neutral names, so you can copy them as a pattern for your own work.

## What is in here

| File | What it does | Runs where |
| --- | --- | --- |
| `00_template.pbs` | Blank job script to copy for any new job | Gadi |
| `containers/stage12_env.def` | Container recipe for stages 1 and 2 (matrixStats, snpStats, reshape2, stringi) | Own computer |
| `containers/stage3_env.def` | Container recipe for stage 3 (nloptr, lme4, data.table) | Own computer |
| `containers/stage4_env.def` | Container recipe for stage 4 (nloptr, lme4, mvtnorm, data.table) | Own computer |
| `containers/build_containers.sh` | The three build commands | Own computer |
| `prepare_data/01_check_ids_exposure.pbs` | Finds variant IDs in the exposure file that are missing from the reference VCF files | Gadi, normal queue |
| `prepare_data/02_check_ids_outcome.pbs` | Same check for the outcome files | Gadi, normal queue |
| `prepare_data/03_rename_variant_ids.pbs` | Renames variants in the reference panel with PLINK | Gadi, normal queue |
| `pipeline/04_stage1_select.pbs` + `stage1_select.R` | Stage 1, select the variables each model will use | Gadi, hugemem |
| `pipeline/05_stage2_setup.pbs` + `stage2_setup.R` | Stage 2, build the model input | Gadi, hugemem |
| `pipeline/06_stage3_model.pbs` + `stage3_model.R` | Stage 3, fit the model | Gadi, hugemem |
| `pipeline/07_stage4_pvalues.pbs` + `stage4_pvalues.R` | Stage 4, resampling p values and FDR | Gadi, hugemem |
| `pipeline/submit_chain.sh` | Optional helper that chains stages 1 to 3 | Gadi |

The pipeline folder holds one run on one outcome dataset (`outcome_1.txt`). To run another dataset, copy the folder and change the input and output file names inside the R scripts.

## Before you use them

1. Replace the placeholder project code `ab12` and username `abc123` with your own. From this folder:
   `grep -rl 'ab12' . | xargs sed -i 's/ab12/YOURPROJECT/g; s/abc123/YOURUSER/g'`
2. Replace `your.email@example.edu` in every `.pbs` file.
3. `containers/stage12_env.def` copies a file `libicu60_60.2-3ubuntu3_amd64.deb` from `/path/to/`.
   Download that .deb and change the path to where you saved it.
4. `stage4_pvalues.R` reads and writes under `/scratch/ab12/abc123/stage4/`, while the other three
   R scripts use `/data` (the submit folder). Copy `stage3_results.rds` there before stage 4.

## Order of work

1. Own computer: `bash containers/build_containers.sh`
2. Own computer: copy scripts, containers and data to Gadi, for example
   `scp -r pipeline containers/*.sif YOURUSER@gadi-dm.nci.org.au:/scratch/YOURPROJECT/YOURUSER/analysis/`
3. Gadi: `cd` into the folder that holds the script and its input files, then `qsub 04_stage1_select.pbs`
4. Gadi: `qstat -u $USER` to watch, then read the `.o<jobid>` file when it ends
5. Repeat for stages 2, 3 and 4

## Notes on these scripts

- `#!/bin/bash` is the first line and all `#PBS` lines sit above the first command. PBS ignores any `#PBS` line placed after a command, which is a common reason email alerts never arrive.
- File, folder, container and function names were changed to neutral names after the original run, and the scripts have not been run again on Gadi since. Run `00_template.pbs` or `prepare_data/01_check_ids_exposure.pbs` first as a test.
