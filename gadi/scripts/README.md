# Gadi scripts from the Mt Robin project

Scripts taken from `1_Mt_Robin.ipynb` and saved as files that can be copied to Gadi.
They go with the Gadi tutorial in the folder above ([../README.md](../README.md)).

## What is in here

| File | What it does | Runs where |
| --- | --- | --- |
| `00_template.pbs` | Blank job script to copy for any new job | Gadi |
| `containers/select_setup.def` | Container recipe for stages 1 and 2 (matrixStats, snpStats, reshape2, stringi) | Own computer |
| `containers/main_function.def` | Container recipe for stage 3 (nloptr, lme4, data.table) | Own computer |
| `containers/p_values.def` | Container recipe for stage 4 (nloptr, lme4, mvtnorm, data.table) | Own computer |
| `containers/build_containers.sh` | The three build commands | Own computer |
| `prepare_data/01_check_rsids_eqtl.pbs` | Finds eQTL rsIDs missing from the Ensembl 110 VCF files | Gadi, normal queue |
| `prepare_data/02_check_rsids_gwas.pbs` | Same check for the four GWAS files | Gadi, normal queue |
| `prepare_data/03_plink_chrid_to_rsid.pbs` | Renames GTEx WGS variants to rsIDs with PLINK | Gadi, normal queue |
| `mtrobin_fs_gwas1/04_select_ivs.pbs` + `select_function_fs_1.R` | Stage 1, select instrumental variables | Gadi, hugemem |
| `mtrobin_fs_gwas1/05_setup.pbs` + `setup_function_fs_1.R` | Stage 2, build the Mt Robin input | Gadi, hugemem |
| `mtrobin_fs_gwas1/06_main.pbs` + `main_function_fs_1.R` | Stage 3, main Mt Robin model | Gadi, hugemem |
| `mtrobin_fs_gwas1/07_p_values.pbs` + `p_values_fs_1.R` | Stage 4, resampling p values and FDR | Gadi, hugemem |
| `mtrobin_fs_gwas1/submit_chain.sh` | Optional helper that chains stages 1 to 3 | Gadi |

Only the forward selection run for GWAS1 is included. The notebook repeats the same four stages
for GWAS2, GWAS3, GWAS4 and for backward selection: copy the folder and change `fs_1` in the
file names and inside the R scripts (backward selection also used `select_setup_bs.sif`).

## Before you use them

1. Replace the placeholder project code `ab12` and username `abc123` with your own. From this folder:
   `grep -rl 'ab12' . | xargs sed -i 's/ab12/YOURPROJECT/g; s/abc123/YOURUSER/g'`
2. Replace `your.email@example.edu` in every `.pbs` file.
3. `containers/select_setup.def` copies a file `libicu60_60.2-3ubuntu3_amd64.deb` from `/path/to/`.
   Download that .deb and change the path to where you saved it.
4. `p_values_fs_1.R` reads and writes under `/scratch/ab12/abc123/p_values/`, while the other three
   R scripts use `/data` (the submit folder). Copy `long_covid_main_fs_1.rds` there before stage 4.

## Order of work

1. Own computer: `bash containers/build_containers.sh`
2. Own computer: copy scripts, containers and data to Gadi, for example
   `scp -r mtrobin_fs_gwas1 containers/*.sif YOURUSER@gadi-dm.nci.org.au:/scratch/YOURPROJECT/YOURUSER/Mt_Robin/`
3. Gadi: `cd` into the folder that holds the script and its input files, then `qsub 04_select_ivs.pbs`
4. Gadi: `qstat -u $USER` to watch, then read the `.o<jobid>` file when it ends
5. Repeat for stages 2, 3 and 4

## What changed from the notebook

The R scripts and the container recipes are copied exactly. The job script headers were tidied:

- `#!/bin/bash` is now the first line.
- All `#PBS` lines are now at the top. In the notebook the email lines (`#PBS -M`, `#PBS -m`) came
  after the first commands, and PBS ignores directives placed after a command, so those emails
  were probably never sent.
- The test lines (`date > test1_out_...`, `sleep 60`) were removed. They added one minute to every job.
- The email, project code and username were replaced by placeholders.

The commands under "Work to be done" are unchanged. None of these files has been run again on Gadi
since they were tidied, so run `prepare_data/01_check_rsids_eqtl.pbs` or the template first as a test.
