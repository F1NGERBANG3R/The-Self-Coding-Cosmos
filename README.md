# The-Self-Coding-Cosmos

cd "$HOME/Downloads/The-Self-Coding-Cosmos"

# Make sure GitHub CLI is authenticated as F1NGERBANG3R
gh auth status || gh auth login

# Initialize git if needed
if [ ! -d .git ]; then
  git init
fi

# Set main branch
git branch -M main

# Create private GitHub repo if it does not already exist
if ! gh repo view F1NGERBANG3R/The-Self-Coding-Cosmos >/dev/null 2>&1; then
  gh repo create F1NGERBANG3R/The-Self-Coding-Cosmos --private --source=. --remote=origin --push
else
  git remote remove origin 2>/dev/null || true
  git remote add origin git@github.com:F1NGERBANG3R/The-Self-Coding-Cosmos.git
fi

# Commit and push
printf "# The Self-Coding Cosmos\n" > /tmp/self_coding_push_check.txt

git add .
git commit -m "Initial commit: Self-Coding Cosmos proposal package" || echo "Nothing new to commit."
git push -u origin main

echo "Push complete: F1NGERBANG3R/The-Self-Coding-Cosmos"

cd "$HOME/Downloads/The-Self-Coding-Cosmos"

# Make sure GitHub CLI is authenticated as F1NGERBANG3R
gh auth status || gh auth login

# Initialize git if needed
if [ ! -d .git ]; then
  git init
fi

# Set main branch
git branch -M main

# Create private GitHub repo if it does not already exist
if ! gh repo view F1NGERBANG3R/The-Self-Coding-Cosmos >/dev/null 2>&1; then
  gh repo create F1NGERBANG3R/The-Self-Coding-Cosmos --private --source=. --remote=origin --push
else
  git remote remove origin 2>/dev/null || true
  git remote add origin git@github.com:F1NGERBANG3R/The-Self-Coding-Cosmos.git
fi

# Commit and push
printf "# The Self-Coding Cosmos\n" > /tmp/self_coding_push_check.txt

git add .
git commit -m "Initial commit: Self-Coding Cosmos proposal package" || echo "Nothing new to commit."
git push -u origin main

echo "Push complete: F1NGERBANG3R/The-Self-Coding-Cosmos"

~/Downloads/The-Self-Coding-Cosmos


#The-Self-Coding-Cosmos/
├── README.md
├── README.txt
├── manifest.json
├── manuscript/
│ ├── 00-title-page.md
│ ├── 01-dedication.md
│ ├── 02-epigraph.md
│ ├── 03-authors-note.md
│ ├── 04-introduction.md
│ ├── book-01-awakening-of-the-code.md
│ ├── book-02-descent-engine.md
│ ├── ...
│ └── book-16-final-gates.md
├── proposal/
│ ├── subtitle-options.md
│ ├── back-cover-copy.md
│ ├── authors-note.md
│ ├── chapter-pitch.md
│ ├── publisher-synopsis.md
│ └── full-proposal.md
├── structure/
│ ├── sixteen-book-architecture.md
│ ├── final-arc-chapters-131-160.md
│ └── chapter-template.md
├── metadata/
│ ├── book-description.md
│ ├── keywords.md
│ ├── categories.md
│ ├── copyright-page.md
│ └── isbn-notes.md
├── export/
│ ├── PDF-EXPORT-GUIDE.md
│ ├── EPUB-EXPORT-GUIDE.md
│ └── PRINT-EXPORT-GUIDE.md
└── release/
├── The-Self-Coding-Cosmos_Proposal.pdf
├── The-Self-Coding-Cosmos_Manuscript.pdf
├── The-Self-Coding-Cosmos.epub
└── The-Self-Coding-Cosmos_README.txt#
