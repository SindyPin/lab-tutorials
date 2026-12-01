# Lab tutorials

Step by step tutorials for students and collaborators. Each tutorial is a tick list: work through it from top to bottom and tick each box as you go.

Read them as a website at **https://sindypin.github.io/lab-tutorials/**, where each tutorial has its own tab and your ticks are remembered in your browser.

| Tutorial | What you will be able to do | Time |
| --- | --- | --- |
| [Claude setup guide for researchers](claude-setup/) | Install the Claude apps, connectors and plugins, and run each common research job once (Overleaf papers, GitHub, BioRender figures, grants, literature review) | About 45 minutes |
| [Gadi tutorial: running a project on the NCI supercomputer](gadi/) | Log in to Gadi, build a software container, write and submit job scripts, and read the usage report. Comes with a full set of example [scripts](gadi/scripts/) | About 2 hours |

## Getting the scripts

On GitHub, click the green Code button and choose Download ZIP, or run `git clone https://github.com/SindyPin/lab-tutorials.git`.

## Adding a tutorial

1. Create a new folder with a short name, for example `nextflow/`.
2. Put the tutorial in a file called `README.md` inside it, with one `#` title, `##` sections and `- [ ]` tick boxes. Put any scripts in a `scripts/` subfolder.
3. Add one entry to `_data/tutorials.yml`. The new tab and front page card appear by themselves.
4. Add one row to the table above.

Maintained by Sindy Pinero, Data Analytics Group, Adelaide University. Last updated December 2026.
