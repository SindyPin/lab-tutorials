# Claude setup guide for researchers

Last updated December 2026. Tick each box as you go: on the tutorials website your ticks are remembered in your browser.

## Before you start

This guide sets up Claude for research work on a new computer: the apps, the connectors and plugins, and a practice run of each common job. Everything is saved to your Claude account, not to the computer, so the setup follows you to any device. Allow about 45 minutes and tick each box as you go.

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

Connectors and plugins added in Steps 2 and 3 carry over, since they are saved to your account.

## Step 2: Switch on the connectors

Connectors let Claude reach your apps and databases. In the desktop app or claude.ai, click "Customize" in the left sidebar, open Connectors, find each one below and connect it ([connectors guide](https://claude.com/docs/connectors)). Connect only the ones you use.

- [ ] **BioRender**, for workflow and methods figures. Needs a BioRender account.
- [ ] **PubMed**, for literature search. No sign in.
- [ ] **bioRxiv**, for bioRxiv and medRxiv preprints. No sign in.
- [ ] **Clinical Trials**, for ClinicalTrials.gov records. No sign in.
- [ ] **Synapse.org**, for search of Synapse datasets. Needs a Synapse account.
- [ ] **Google Drive, Docs, Sheets, Slides**, to read and edit your Google files. Needs a Google account.
- [ ] **Gmail and Google Calendar**, to draft emails and check or book meetings. Needs a Google account.
- [ ] **Hugging Face**, for models and datasets. Needs a Hugging Face account.
- [ ] **Adobe for creativity**, for PDF tools and image edits. Needs an Adobe account.
- [ ] **Claude in Chrome**, so the desktop app can drive your Chrome. Toggle it on under Connectors after Step 1.

If your institution uses Microsoft 365 for email and files, search the connector directory for the Microsoft connectors and use those in place of the Google ones.

Check: start a new chat and ask "Search PubMed for reviews on single cell RNA sequencing from 2026". A list of papers means the connectors work.

## Step 3: Install the plugins

Plugins bundle skills and connectors in one install. Go to Customize, open the Plugins tab, click "Browse plugins", select a plugin and click Add ([plugin steps](https://support.claude.com/en/articles/13837440)). A plugin added there is saved to your account, so it also appears in Claude Code.

- [ ] **Add bio-research.** Literature search, genomics and single cell skills, nf-core pipelines.
- [ ] **Add pdf-viewer.** Open, annotate, fill and sign PDFs, useful for reviews and forms.
- [ ] **Add productivity.** Task list and working memory linked to calendar and email.
- [ ] **Optional, add adobe-for-creativity.** PDF conversion, image and figure edits.
- [ ] **Optional, add desktop-commander.** Terminal and file work on your computer beyond the added folder.

The built in skills for Word, Excel, PowerPoint, PDF and deep research come with the app and need no install.

Check: in a new chat type / and the plugin commands, for example the bio-research start command, should appear in the list.

## Step 4: Preferences, memory and projects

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
