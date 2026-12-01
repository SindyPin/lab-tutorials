# Claude setup guide for researchers

Last updated December 2026. Tick each box as you go: on the tutorials website your ticks are remembered in your browser.

## Before you start

This guide sets up Claude for research work on a new computer: the apps, the connectors, plugins and skills, and a practice run of each common job. Everything is saved to your Claude account, not to the computer, so the setup follows you to any device. Allow about one hour and tick each box as you go.

- [ ] **Confirm you have a paid Claude plan**

  Plugins need Pro, Max, Ultra, Team or Enterprise ([plugins overview](https://claude.com/docs/plugins/overview)). Claude Science needs Pro, Max, Team or Enterprise, and on Team or Enterprise an Owner must switch it on first ([get started](https://claude.com/docs/claude-science/get-started)).
- [ ] **Sign in to everything yourself**

  Claude, BioRender, Overleaf, Google and GitHub each ask you to sign in. Claude never types passwords for you, and nobody else should sign in on your behalf.
- [ ] **Get these ready**

  Google Chrome installed, your BioRender, Overleaf and GitHub logins, and the folder on your computer where your papers and grants live.

## Step 1: Install the apps

Four installs cover everything in this guide. Do them in this order.

- [ ] **Install the Claude desktop app**

  Download it from claude.com/download, install, and sign in. This is the main app: chat, long tasks, files on your computer and the built in browser.
- [ ] **Add your working folder**

  In a chat in the desktop app, open the + menu and choose "Add folder", then pick the folder with your papers and grants. Claude can then read and save files there.
- [ ] **Install Claude in Chrome**

  Open Google Chrome, find Claude in the Chrome Web Store, click "Add to Chrome", sign in, then pin it with the puzzle piece icon ([install steps](https://support.claude.com/en/articles/12012173-get-started-with-claude-in-chrome)). It only works in Google Chrome on a computer. Read the safety page linked there before first use.
- [ ] **Install Claude Science**

  Download the installer from claude.com/product/claude-science and open it. The first launch takes a few minutes while it builds its Python and R environments, then a setup wizard asks which connectors and skills to enable ([get started](https://claude.com/docs/claude-science/get-started)). On Windows, check the [Windows page](https://claude.com/docs/claude-science/run-on-windows) for requirements.
- [ ] **Find Claude Code**

  No separate install is needed to begin: it is a tab inside the desktop app. Install the terminal version later only if you want it on a cluster or in VS Code.

Check: the desktop app opens and shows your name, the Claude icon sits in the Chrome toolbar, and Claude Science opens a window after sign in.

## Optional: Claude Code in VS Code

Worth adding if you already write code, notebooks or local LaTeX in VS Code. Skip it if your work is prose in the browser, because the desktop app covers that.

What you gain over the desktop app ([VS Code guide](https://code.claude.com/docs/en/vs-code)):

- Every proposed edit opens as a side by side comparison in the editor, and you accept or reject each change.
- Text you select in a file is attached to your prompt, and you can point Claude at a file and line range with @.
- Claude can show you its plan to review and edit before it changes anything.
- Checkpoints let you rewind the files to an earlier point in the conversation.
- In a Jupyter notebook Claude can add and run Python cells, and it asks before each run.

Steps:

- [ ] **Check the requirements**

  VS Code 1.94.0 or later and any paid Claude plan. No API key is needed.
- [ ] **Install the extension**

  In VS Code press Ctrl+Shift+X (Cmd+Shift+X on Mac), search for "Claude Code" and click Install. Sign in with your Claude account when it opens.
- [ ] **Open the project folder and start Claude**

  Open the folder that holds your repository, open any file, and click the Spark icon at the top right of the editor.
- [ ] **Try one reviewed edit**

  Select a function, ask "Add input checks to this function and explain each change", and accept or reject the changes in the comparison view.

Connectors, plugins and skills added in Steps 2 to 4 carry over, since they are saved to your account.

## Connectors, skills and plugins: the difference

Steps 2 to 4 add three kinds of things to your account. Knowing which is which makes the rest of this guide easier to follow.

| | What it is | Example |
| --- | --- | --- |
| **Connector** | The access layer: it lets Claude reach an outside tool or database. | PubMed, Google Drive, Gmail |
| **Skill** | A saved set of instructions for how to do one kind of task, which you can write yourself in Markdown without coding. | "Write manuscripts in my journal register" |
| **Plugin** | One install that gets you a ready set of skills, connectors and sub agents for a role. | Bio Research |

In short, a connector gives Claude access, a skill tells it how to do the task, and a plugin packages both. All three live under "Customize" in the left sidebar. Depending on your app version they appear as separate tabs or together on one Plugins page.

Each step below has two lists: one for any research field, and one for research in bioinformatics. Skill and plugin names are written exactly as they appear in Claude, so some contain hyphens.

## Step 2: Switch on the connectors

Connectors let Claude reach your apps and databases. In the desktop app or claude.ai, click "Customize" in the left sidebar, open Connectors, find each one below and connect it ([connectors guide](https://claude.com/docs/connectors)). Connect only the ones you use. Each person signs in with their own account.

### For any research field

- [ ] **OpenAlex.** More than 250 million papers with citations, authors, institutions and funders. Use it to map a literature, get citation counts and track record figures for grants and a CV, and check a reference list.
- [ ] **Google Drive, Docs, Sheets, Slides.** Find, read and edit your Google files. Needs a Google account.
- [ ] **Gmail and Google Calendar.** Search the inbox, draft emails, check and book meetings. Needs a Google account.
- [ ] **Claude in Chrome.** Lets the desktop app work inside websites in your Chrome, such as Overleaf, a learning management system or a grant portal. Toggle it on after Step 1.
- [ ] **Optional: Hugging Face.** Models, datasets and paper pages, for machine learning work. Needs a Hugging Face account.
- [ ] **Optional: Canva.** Posters, flyers and graphics. Needs a Canva account.
- [ ] **Optional: Adobe for creativity.** PDF conversion and compression, posters, image edits. Needs an Adobe account.
- [ ] **Optional: Consensus or Wiley Scholar Gateway.** Search of scientific papers with full text. Each needs its own sign in.

If your institution uses Microsoft 365 for email and files, search the connector directory for the Microsoft 365 connector and use it in place of the Google ones. Your IT team may need to approve it.

No connector was found for Overleaf, Zotero, GitHub or Canvas when this guide was written. Overleaf and Canvas work through Claude in Chrome, and GitHub works through Claude Code.

### For research in bioinformatics

| Connector | What it gives Claude | Typical use | Sign in |
| --- | --- | --- | --- |
| PubMed | Biomedical literature search, article details, and full text where it is open | Literature review, checking citations | None |
| bioRxiv | bioRxiv and medRxiv preprints by date, subject category or funder. It has no keyword search | Following new preprints in a field | None |
| Open Targets | Evidence linking targets to diseases, with target ranking | Gene and target prioritisation, drug repurposing | None |
| ChEMBL | Compounds, approved drugs, mechanisms of action, bioactivity values and ADMET properties | Drug repurposing, compound lookups | None |
| Clinical Trials | ClinicalTrials.gov records by condition, intervention, sponsor and endpoint | Treatment landscape for a disease, grant background sections | None |
| BioRender | The BioRender icon library and your files, plus figure generation | Workflow and methods figures for papers, grants and slides | BioRender account |
| Synapse.org | Search and metadata for scientific datasets hosted on Synapse | Finding public datasets | Synapse account |

- [ ] Connect the bioinformatics connectors you need from the table above.

Check: start a new chat and ask "Search PubMed for reviews on single cell RNA sequencing from 2026". A list of papers means the connectors work.

## Step 3: Install the plugins

Plugins bundle skills and connectors in one install. Go to Customize, open the Plugins tab, click "Browse plugins", select a plugin and click Add ([plugin steps](https://support.claude.com/en/articles/13837440)). A plugin added there is saved to your account, so it also appears in Claude Code.

### For any research field

| Plugin | What is inside | What it is for |
| --- | --- | --- |
| Research Desk | 7 skills and a reference lookup tool | Checking references, reviewing a draft like a referee, drafting related work, notes on papers, comparing papers, weighing decisions |
| Research Integrity | 1 skill, instructions only | Keeps every claim in a draft tied to its evidence and labels how each claim is known |
| PDF Viewer | 5 skills | Open a PDF in a live viewer, annotate it, fill form fields, place a signature |
| Productivity (optional) | 4 skills | A task list kept in a TASKS.md file and a working memory folder |
| Desktop Commander (optional) | 6 skills and local tools | A terminal on your computer that stays open between turns, long running processes, SSH to a remote server. Claude Code covers most of the same ground |
| Adobe for creativity (optional) | 15 skills on top of the Adobe connector | PDF to Word, Excel or PowerPoint, PDF review with highlights, templates, photo and video edits |

- [ ] **Add Research Desk and Research Integrity.** Both are built by community authors, not by Anthropic, so read their description in the directory before adding.
- [ ] **Add PDF Viewer.**
- [ ] **Decide on the optional plugins** and add only those you will use.

Add only what fits your work. Every plugin loads its skill list into each chat, so plugins written for other fields slow Claude down and add nothing.

### For research in bioinformatics

- [ ] **Add Bio Research.** It is the core plugin for life science work: 6 skills plus the research connectors from Step 2 (PubMed, bioRxiv, Clinical Trials, ChEMBL, Open Targets, Synapse, BioRender and others).

Check: in a new chat type / and the plugin commands, for example the Bio Research start command, should appear in the list.

## Step 4: Know your skills and write your own

Skills load only when a task needs them. Some come with the app, some arrive inside the plugins from Step 3, and the most useful ones are those you write for your own rules.

### Skills for any research field

These come with Claude and need no install.

| Skill | What it does | Typical use |
| --- | --- | --- |
| docx | Create and edit Word files | Grants, applications, reports |
| pdf | Read, merge, split, fill and create PDF files | Papers, forms |
| pptx | Create and edit PowerPoint decks | Talks and teaching slides |
| xlsx | Create and edit Excel and CSV files | Trackers, data tables |
| docs | Create Claude docs that can be shared, commented on and exported | Plans, guides, drafts to share |
| google-workspace | Create or change Google Docs, Sheets and Slides in your Drive | Shared Google files |
| deep-research | Research a topic across many sources and write a report | Literature and background research |
| dataviz | Design rules for any chart, plot or dashboard | Figures for papers and slides |
| frontend-design | Visual design guidance for web pages | Lab website, project pages |
| chrome-browser | Working rules for Claude in Chrome | Overleaf, web forms |
| skill-creator | Write, test and improve your own skills | Building the custom skills below |

These arrive with the plugins from Step 3.

| Plugin | Skill | What it does |
| --- | --- | --- |
| Research Desk | citation-check | Checks that each reference exists and supports the sentence it is attached to |
| Research Desk | paper-critique | Reviews a draft as a referee would, with weaknesses ranked by severity and a fix for each |
| Research Desk | related-work | Drafts a related work section from sources you supply, with every sentence tied to a source |
| Research Desk | research-litnote | A structured note on one paper: takeaway, method, evidence, limits |
| Research Desk | paper-compare | Compares two to five papers side by side |
| Research Desk | decision-matrix | Compares named options with weighted criteria |
| Research Desk | llm-council | Several independent opinions on a hard question, then a judged summary |
| Research Integrity | research-integrity | Keeps each claim within its evidence and labels how the claim is known |
| PDF Viewer | open, view-pdf, annotate, fill-form, sign | Open a PDF in the viewer, mark it up, fill form fields, place a signature |

### Skills for research in bioinformatics

These arrive with the Bio Research plugin.

| Skill | What it does |
| --- | --- |
| start | Checks which research connectors are active and lists the tools |
| scientific-problem-selection | Helps pitch, test and choose research problems, and gives advice when a project is stuck |
| nextflow-development | Runs community Nextflow pipelines (RNA seq, variant calling, ATAC seq) on sequencing data, including public GEO and SRA datasets |
| single-cell-rna-qc | Quality control of single cell RNA data |
| scvi-tools | Deep learning methods for single cell data, including batch correction and data integration |
| instrument-data-to-allotrope | Converts lab instrument files to a standard format |

### Write your own skills

A custom skill holds the rules you would otherwise repeat in every chat. It loads only for the matching task, which works better than one long list of preferences.

- [ ] **Pick one rule set you repeat often.** Good first skills for a researcher:

  | Skill idea | What it would hold |
  | --- | --- |
  | Manuscript register | The style of a published paper of yours: sentence patterns, connectives, how results are hedged, words to avoid |
  | Grant and application writing | Direct academic prose for grants, CV and cover letters, plus the section structure each funder expects |
  | Overleaf workflow | The steps for editing a paper in the Overleaf editor through the browser, and what to check after each edit |
  | Slide deck template | Fonts, sizes, colours and layout rules of your talk or teaching template |
  | Feedback comments | Tone and structure for comments on student work |
- [ ] **Ask Claude to draft it.** In a chat, say "Create a skill for my manuscript style" and paste two or three paragraphs you wrote, plus your rules. Claude uses skill-creator and shows the skill for you to review and save.
- [ ] **Test it on a real task** and ask Claude to improve the skill when the output misses a rule.

## Step 5: Preferences, memory and projects

This step makes Claude write the way you want without being told each time.

- [ ] **Check the settings**

  In Settings, confirm that web search, "Search and reference chats" and "Generate memory from chats" are on. The exact position of these settings differs slightly between the web and desktop apps.
- [ ] **Tell Claude your standing preferences**

  In a new chat say "Remember these preferences" and list them in your own words. Useful ones for researchers: the academic register you want for manuscripts, punctuation and spelling rules, plain direct phrasing, and how you want progress summaries structured.
- [ ] **Create one project per stream of work**

  For example one per paper, one for grants, one for teaching. Upload the key files (template, previous papers, funding guidelines) to each so every chat in that project starts with the right context.
- [ ] **Set the preferred browser**

  In Settings, choose Claude in Chrome as the preferred browser if you want Claude to act in your real Chrome with your own logins.
- [ ] **Connect GitHub**

  Connect your own GitHub account and pick which repositories Claude can touch. The steps are under "Code and supplements on GitHub" below.

## What supports each task

Use this table to find the right connector, plugin or skill once everything is installed.

### For any research field

| Task | What to use |
| --- | --- |
| Literature search and review | OpenAlex connector, Research in the chat box, deep-research, Research Desk skills research-litnote, paper-compare and related-work |
| Research ideas and planning | Research Desk skills decision-matrix and llm-council |
| Papers and thesis prose, Overleaf through the browser | Claude in Chrome, Research Desk skills paper-critique and citation-check, Research Integrity, your own manuscript skill |
| Grants, applications, CV and cover letters | Skills docx, pdf and docs, PDF Viewer fill-form for application forms, OpenAlex for publication and citation figures, your own grant writing skill |
| Software, GitHub and websites | Claude Code, which works with git directly, and frontend-design for web pages |
| Figures and posters | dataviz for plots, Canva or Adobe for posters |
| Slides and course content | Skill pptx, Google Slides connector, Claude in Chrome for work inside a learning management system |
| Spreadsheets, marks and trackers | Skill xlsx, Google Sheets connector |
| Email, calendar and files | Gmail, Google Calendar, Google Drive and Google Docs connectors, or Microsoft 365 |
| PDF forms and paper markup | Skill pdf, PDF Viewer |
| Web forms and online purchases | Claude in Chrome. Claude confirms the item and total with you before any purchase |

### For research in bioinformatics

| Task | What to use |
| --- | --- |
| Biomedical literature | PubMed and bioRxiv connectors, on top of the general list above |
| Choosing a research problem | Bio Research skill scientific-problem-selection, Open Targets for target evidence |
| Gene and target discovery, drug repurposing | Open Targets, ChEMBL, Clinical Trials and PubMed connectors |
| Data analysis and pipelines | Claude Science, Bio Research skills nextflow-development, single-cell-rna-qc and scvi-tools, Hugging Face connector for models |
| Public datasets | Synapse.org connector, and nextflow-development for GEO and SRA data |
| Scientific figures | BioRender connector for workflow figures, dataviz for plots |

## How to do each job

Each job below is a short practice run. Do each one once, ticking as you go, and you will have the prompt pattern to reuse.

### Papers in Overleaf

Claude works on Overleaf through the browser. The connector directory had no Overleaf connector when this guide was written, so Claude in Chrome is all you need.

- [ ] Open overleaf.com in Chrome and sign in.
- [ ] In the desktop app, name the project and the job, for example "Open my Overleaf project Paper 1 in Chrome, read main.tex, and revise the Methods section to match the attached results."
- [ ] Allow Claude on overleaf.com when Chrome asks the first time, then watch Claude read the files and edit in the Overleaf editor.
- [ ] Recompile, read the PDF and check the Overleaf history, which keeps every earlier version if something needs undoing.

Ask for new text in red (or with a changes macro) so coauthors can see what moved.

### Code and supplements on GitHub

- [ ] Sign in to github.com in Chrome.
- [ ] Open the Claude Code tab and pick a GitHub repository. The first time, Claude asks you to connect GitHub and install the Claude GitHub App on your account or your lab organisation.
- [ ] Grant access only to the repositories Claude should touch. More can be added later on GitHub under Settings, Installed GitHub Apps, Claude, Configure.
- [ ] Ask for a change in plain words, for example "Add the new analysis function to the repo, with a test and a README section." Claude commits and pushes, and you review the changes on GitHub.
- [ ] Set your repository rules at the start: participant level data and licensed software never go in a repository, and whether you want a Claude coauthor line on commits.

### Workflow figures in BioRender

- [ ] In a chat, describe a workflow in plain steps: inputs, each analysis stage, outputs.
- [ ] Ask "Create a BioRender figure of this workflow." Claude searches the BioRender library and generates a draft through the connector.
- [ ] Open the draft in BioRender to adjust the layout and export. Licensing for publication follows your BioRender plan.

### Grants

- [ ] Create a project for the scheme and upload the guidelines, assessment criteria, your track record and any earlier applications.
- [ ] First prompt: "Read the guidelines and list every section, its word limit and its assessment criterion."
- [ ] Draft one section per chat turn against that list, then ask for a review as an assessor would score it.
- [ ] Keep the application as a doc so you can comment in place, and export to Word for the submission portal.

### Literature review

- [ ] Turn on Research in the chat box and ask one broad question. It runs many searches and returns a cited report.
- [ ] Run one targeted search: "Search PubMed and bioRxiv for X since 2024, give a table of study, cohort, data type, sample size, main finding, with links."
- [ ] Upload the PDFs that matter to the project and ask for extraction into one table, so every claim traces back to a paper.
- [ ] Open the cited papers for any claim that goes into a manuscript. Claude can misread an abstract.

### Connecting to websites

- [ ] Ask about a public page. Claude searches and fetches by itself, with no browser needed.
- [ ] Pick a site that needs your login or a form (a learning management system, a journal submission system, a grant portal) and ask Claude to do one task there in Chrome.
- [ ] Sign in yourself, then watch Claude click through and fill the fields. Claude asks before it submits anything.

### Buying things online

- [ ] In Chrome, sign in to the shop yourself.
- [ ] Prompt: "Find X under $Y that ships to my city, compare three options, and put the best one in the cart."
- [ ] Check the item and total that Claude shows. Claude waits for your yes before it places an order with a saved payment method.
- [ ] Enter any card number or password the shop asks for yourself. Claude does not type them.

## Which product when

Start in the main Claude app for writing and thinking, move to Claude Code when files of code must change, and to Claude Science when data must be analysed.

| Product | Use it when | Examples |
| --- | --- | --- |
| Claude app, chat | Writing, planning, reading, quick questions | Manuscript and thesis prose, grant sections, emails, reviewer responses, literature review with Research |
| Claude app, long tasks with files | A finished file is needed from several steps | Slide decks, course content, spreadsheets, a report from a folder of PDFs |
| Claude Code | Code in a repository must be written, run or fixed | Software packages, pipelines and experiments, GitHub commits, lab website. Use it inside VS Code if that is your editor |
| Claude Science | Your own data must be explored or analysed | Omics analysis in Python or R, figures from results, checks against scientific databases |
| Claude in Chrome | The task lives inside a website with your login | Overleaf editor, learning management systems, submission and grant portals, online orders |

A simple test: if the output is words, use chat. If the output is code that must run again later, use Claude Code. If the output is a result or figure from data, use Claude Science. One paper often uses all three: coordinate in chat, run pipelines in Claude Code, analyse in Claude Science.

## Which model and effort when

Use the strongest model at high effort for writing that will be published or assessed, and a lighter setting for routine work. The table is a suggested starting map, and you can change the model in the model picker at any time, even mid conversation.

| Task | Model | Effort | Where |
| --- | --- | --- | --- |
| Manuscript and thesis prose | Fable | High | Chat |
| Grants, applications, CV, cover letters | Fable | High | Chat |
| Literature review | Fable | High | Chat with Research on |
| Analysis of your own data | Fable | High | Claude Science |
| Writing or maintaining software packages | Fable | High | Claude Code |
| Course content and slide decks | Fable | Medium | Claude app, long tasks |
| Student feedback, spreadsheets | Opus | Medium | Chat |
| Small code edits, website updates | Opus | Medium | Claude Code |
| Tasks inside web forms | Opus | Medium | Claude in Chrome |
| Emails, quick questions, file tidying | Opus | Low | Chat |

Two habits save usage: start a new chat when the topic changes, and drop to Opus at low effort for anything you would answer in under a minute yourself.

## Final checklist

Every box above ticked means the setup is done. These four live tests confirm it works end to end.

- [ ] Test 1: a PubMed search returns papers
- [ ] Test 2: a BioRender draft figure is created from a three step workflow
- [ ] Test 3: Claude opens your Overleaf project in Chrome and reads main.tex
- [ ] Test 4: Claude reads a file from your working folder and saves a summary next to it
