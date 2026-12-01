# Gadi tutorial: running a project on the NCI supercomputer

[Back to all tutorials](../). Last updated December 2026.

## Before you start

Gadi runs work as jobs: you write a small script that says what to run and how much computer it needs, submit it, and collect the output when it ends. This tutorial follows a real project (Mt Robin, a Mendelian randomisation analysis of Long COVID), and every script it names is in the [scripts](scripts/) folder.

Throughout, `ab12` stands for your project code and `abc123` for your NCI username. Replace both with your own.

- [ ] **Have an NCI account and a project**

  You need an NCI username (six characters, like `abc123`) and membership of a project with compute time (a code like `ab12`). Both are managed at my.nci.org.au.
- [ ] **Know the three places files live**

  Home (`/home/NNN/username`) is small, for settings and scripts. Scratch (`/scratch/project/username`) is large and fast, for data and results, and is where the whole Mt Robin project ran. Scratch is not backed up and old files are removed, so copy results off it.
- [ ] **Know the two kinds of machine**

  Login nodes are where you land: edit files, submit jobs, nothing heavy. Compute nodes run the jobs and you reach them only through the queue.
- [ ] **Download the scripts and read their README**

  Get the [scripts](scripts/) folder (Download ZIP or `git clone`, see the front page) and replace the project code, username and email as its [README](scripts/README.md) shows before copying anything to Gadi.

## Step 1: Log in and set up folders

- [ ] **Log in from a terminal**

  Access is by SSH to gadi.nci.org.au with the NCI username ([NCI login guide](https://nci900-training-organisation.github.io/learning-resources/Getting-Started/logingadi.html)). On Windows use WSL, MobaXterm or the Gadi Terminal at are.nci.org.au.

  ```bash
  ssh abc123@gadi.nci.org.au
  ```
- [ ] **Check the project and its budget**

  `nci_account` shows the compute time left and `lquota` shows disk use per project ([accounting commands](https://sydney-informatics-hub.github.io/training.gadi.intro/reference.html)).

  ```bash
  nci_account -P ab12
  lquota
  ```
- [ ] **Create one folder per part of the project on scratch**

  The project used one folder per data type and per stage, with each job submitted from the folder that holds its inputs.

  ```bash
  cd /scratch/ab12/abc123
  mkdir -p eQTL GWAS PLINK Mt_Robin p_values
  ```

## Step 2: Move data and scripts to Gadi

Run these on your own computer, not on Gadi.

- [ ] **Copy files through the data mover node**

  Gadi has a separate node for transfers, gadi-dm.nci.org.au ([data transfer notes](https://sydney-informatics-hub.github.io/training.gadi.intro/reference.html)).

  ```bash
  scp eqtl_all_tissues_110.txt abc123@gadi-dm.nci.org.au:/scratch/ab12/abc123/eQTL/
  scp -r mtrobin_fs_gwas1 abc123@gadi-dm.nci.org.au:/scratch/ab12/abc123/Mt_Robin/
  ```
- [ ] **Put each script next to its input files**

  The job scripts mount the submit folder inside the container as `/data`, and the R scripts read `/data/eqtl_all_tissues_110.txt`, `/data/long_covid_gwas_1_subset.txt` and the GTEx `.bed`, `.bim` and `.fam` files. Script, R file and inputs must sit in the same folder.
- [ ] **Bring results back the same way**

  ```bash
  scp abc123@gadi-dm.nci.org.au:/scratch/ab12/abc123/Mt_Robin/long_covid_main_fs_1.rds .
  ```

## Step 3: Build the software container on your own computer

The R packages for Mt Robin were packed into Singularity containers, built on a local computer and copied to Gadi as `.sif` files. This avoids installing R packages on Gadi and gives every job the same software.

- [ ] **Write one recipe (.def file) per set of packages**

  The project used three, all starting from `rocker/r-base:4.2.2`. They are in [scripts/containers](scripts/containers/).

  | Recipe | Packages | Used by |
  | --- | --- | --- |
  | select_setup.def | matrixStats, reshape2, snpStats, stringi | Stages 1 and 2 |
  | main_function.def | nloptr, lme4, data.table | Stage 3 |
  | p_values.def | nloptr, lme4, mvtnorm, data.table | Stage 4 |
- [ ] **Build the .sif files locally**

  Needs Linux or WSL with Singularity installed. Building is done on your own machine and Gadi only runs the result.

  ```bash
  singularity build --fakeroot select_setup.sif select_setup.def
  singularity build --fakeroot main_function.sif main_function.def
  sudo singularity build p_values.sif p_values.def
  ```
- [ ] **Copy the .sif files to Gadi**

  ```bash
  scp *.sif abc123@gadi-dm.nci.org.au:/scratch/ab12/abc123/Mt_Robin/
  ```

  The project kept `p_values.sif` in `/scratch/ab12/abc123/p_values/` and the other two in `Mt_Robin/`.

Note for `select_setup.def`: it copies a file `libicu60_60.2-3ubuntu3_amd64.deb` from a local folder. Download that file and change the path in the recipe before building.

## Step 4: Write the job script

A job script has two parts: the `#PBS` lines that request resources, then the commands to run. Copy [00_template.pbs](scripts/00_template.pbs) and change the marked lines.

- [ ] **Fill in the resource request**

  ```bash
  #!/bin/bash
  #PBS -P ab12                 # project code that pays for the job
  #PBS -q hugemem              # queue
  #PBS -l ncpus=48             # number of CPUs
  #PBS -l mem=500GB            # memory
  #PBS -l jobfs=200GB          # temporary disk on the compute node
  #PBS -l walltime=30:00:00    # maximum run time
  #PBS -l wd                   # start in the folder where qsub was run
  #PBS -M your.email@example.edu
  #PBS -m abe                  # email on abort, begin, end
  ```
- [ ] **Keep every #PBS line above the first command**

  PBS stops reading `#PBS` lines at the first command. A `#PBS -M` line placed after a command is ignored, and the email alerts never arrive.
- [ ] **Add the commands**

  This is the pattern used by every Mt Robin stage: load Singularity, mount the submit folder as `/data`, run the R script inside the container.

  ```bash
  cd "$PBS_O_WORKDIR"
  module load singularity
  singularity exec --bind $PBS_O_WORKDIR:/data /scratch/ab12/abc123/Mt_Robin/select_setup.sif Rscript /data/select_function_fs_1.R
  exit 0
  ```
- [ ] **Match the R script to the request**

  The R scripts run genes in parallel with `mclapply` and `mc.cores`. The number of cores in the R script should equal `ncpus` in the job script (`p_values_fs_1.R` sets `num_cpus = 48` for a 48 CPU job).

## Step 5: Submit, watch and cancel jobs

- [ ] **Submit from the folder that holds the script and its inputs**

  ```bash
  cd /scratch/ab12/abc123/Mt_Robin
  qsub 04_select_ivs.pbs
  ```

  `qsub` prints the job ID, for example `93322355.gadi-pbs`. Keep it.
- [ ] **Watch the job**

  ```bash
  qstat -u $USER          # all your jobs
  qstat -swx 93322355     # one job, with the reason if it is waiting
  ```

  The S column shows Q (queued), R (running), H (held) or F (finished).
- [ ] **Cancel a job that is wrong**

  ```bash
  qdel 93322355
  ```
- [ ] **Read the two output files when it ends**

  PBS writes `scriptname.o93322355` (what the script printed, plus the usage report) and `scriptname.e93322355` (errors) into the submit folder. Check the error file first, then confirm the result file exists, for example `long_covid_IVs_fs_1.rds`.

## Step 6: Read the usage report and size the next job

Every `.o` file ends with a usage report, and it is the best guide for the next request. These are the four reports from the forward selection run on GWAS1, all on the hugemem queue with exit status 0.

| Stage | CPUs | Memory asked | Memory used | Walltime asked | Walltime used | Service units |
| --- | --- | --- | --- | --- | --- | --- |
| 1 Select instruments | 48 | 500 GB | 391.58 GB | 30:00:00 | 05:35:23 | 804.92 |
| 2 Setup | 36 | 300 GB | 77.45 GB | 10:00:00 | 00:43:17 | 77.91 |
| 3 Main model | 36 | 300 GB | 9.67 GB | 10:00:00 | 00:01:31 | 2.73 |
| 4 P values and FDR | 48 | 500 GB | 117.95 GB | 10:00:00 | 04:33:37 | 656.68 |

- [ ] **Check the exit status**

  0 means the script finished. Anything else means read the `.e` file.
- [ ] **Compare memory used with memory asked**

  Ask for about 20 to 30 percent above what was used. Stage 3 used under 10 GB of its 300 GB, so it would fit the normal queue. Stage 1 really needed hugemem.
- [ ] **Understand the cost**

  The charge is the queue rate times the larger of CPUs or memory share, times the hours used ([NCI job cost](https://hands-on-with-gadi.readthedocs.io/en/2026-05/tutorial/jobs.html)). Stage 1 shows it: 48 CPUs for 5.59 hours cost 804.92 units, which is 3 units per CPU hour on hugemem. You pay for walltime used, not walltime asked, but a long request can wait longer in the queue.
- [ ] **Shrink the next request**

  For a rerun, stage 2 could ask for about 100 GB and 2 hours, and stage 3 for about 16 GB and 30 minutes.

## Worked example: the Mt Robin pipeline in order

Seven jobs, each submitted by hand after checking the output of the one before. The first three prepare the data on the normal queue, the last four are the Mt Robin stages on hugemem.

- [ ] **01_check_rsids_eqtl.pbs**

  Lists eQTL rsIDs that are absent from the Ensembl 110 VCF files. Result in the project: 0 rows missing.
- [ ] **02_check_rsids_gwas.pbs**

  Same check for the four Long COVID GWAS files. Result: 0 rows missing.
- [ ] **03_plink_chrid_to_rsid.pbs**

  Uses PLINK to rename the GTEx WGS variants from chromosome IDs to rsIDs and keep those in the eQTL file. Result: 820,792 of 828,935 SNPs kept, 8,143 lost.
- [ ] **04_select_ivs.pbs with select_function_fs_1.R**

  Selects instrumental variables per gene and writes the LD matrices. Output: `long_covid_IVs_fs_1.rds` and the folder `ld_matrix_fs_1`.
- [ ] **05_setup.pbs with setup_function_fs_1.R**

  Builds the Mt Robin input per gene from the eQTL, the GWAS and the LD matrices. Output: `long_covid_setup_fs_1.rds`.
- [ ] **06_main.pbs with main_function_fs_1.R**

  Fits the mixed model per gene. Output: `long_covid_main_fs_1.rds`.
- [ ] **07_p_values.pbs with p_values_fs_1.R**

  Removes genes that returned errors, then estimates p values by resampling and the FDR. This R script reads and writes under `/scratch/ab12/abc123/p_values/`, so copy `long_covid_main_fs_1.rds` there first. Output: `MR_pvalue_FDR_results_fs1.txt`.
- [ ] **Repeat for the other runs**

  The project ran the same four stages for GWAS2, GWAS3 and GWAS4, and again with backward selection (`select_setup_bs.sif`). Copy the folder and change `fs_1` in the file names and inside the R scripts.

## Problems met in the project and how to fix them

| What happened | Why | Fix |
| --- | --- | --- |
| The first job (megamem, 48 CPUs, 2000 GB, 1000 GB jobfs, 30 hours, all GWAS in one loop) entered a held queue | The request was far larger than the work needed | Split the loop into one job per GWAS and move to hugemem with 500 GB. Each then ran in under 6 hours |
| Job killed for exceeded memory allocation | Every parallel R worker holds its own copy of the data, so memory grows with the number of cores | Lower `mc.cores`, or raise `mem`, and clear large objects with `rm()` and `gc()` |
| Job waits a long time | Large memory and long walltime requests are harder to schedule | Ask for what the last usage report shows plus a margin |
| Email alerts never arrive | The `#PBS -M` and `-m` lines sat below the first command | Keep all `#PBS` lines at the top |

NCI lists the queues and their limits on its Queue Limits page (opus.nci.org.au, search "Queue Limits"), and the help desk is help@nci.org.au.

## Script index

All files are in the [scripts](scripts/) folder. The R scripts and container recipes are copied from the original project notebook. The job script headers were tidied (shebang first, `#PBS` lines at the top, test lines removed, placeholders for email, project and username) and have not been rerun on Gadi since, so test with the template first.

| File | Purpose |
| --- | --- |
| [README.md](scripts/README.md) | What to change before use and the order of work |
| [00_template.pbs](scripts/00_template.pbs) | Blank job script to copy |
| [containers/](scripts/containers/) | Three container recipes and the build commands |
| [prepare_data/](scripts/prepare_data/) | rsID checks and the PLINK rename (01 to 03) |
| [mtrobin_fs_gwas1/](scripts/mtrobin_fs_gwas1/) | The four Mt Robin job scripts (04 to 07), the four R scripts they run, and `submit_chain.sh`, an optional untested helper that chains stages 1 to 3 |
