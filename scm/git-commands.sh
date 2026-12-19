#!/bin/bash
# ==========================================
# 1. REPO SETUP & GIT IDENTITY
# ==========================================

# Clone a GitHub repository to local machine:
git clone https://github.com/<username>/<repo-name>.git

# Configure global Git username (required before committing):
git config --global user.name "Your Name"

# Configure global Git email (required before committing):
git config --global user.email "your-email@example.com"

# Save Git credentials (PAT token) locally so you don't have to re-enter it:
git config --global credential.helper store

# View saved GitHub Personal Access Token (stored in plain text):
cat ~/.git-credentials

# Remove saved GitHub credentials/token from the machine:
rm -f ~/.git-credentials


# ==========================================
# 2. CHECK BRANCHES & FILES
# ==========================================

# List only local branches:
git branch

# List all branches (both local and remote):
git branch -a

# List local branches along with their latest commit message:
git branch -v

# Fetch latest branches and updates from remote without merging:
git fetch origin

# Switch to an existing branch:
git checkout <branch-name>

# List all files and folders in the current directory (including hidden files):
ls -la

# View full folder structure with subfolders:
tree

# List all files tracked by Git in the current branch:
git ls-files

# View files inside another branch without switching to it:
git ls-tree -r --name-only <branch-name>


# ==========================================
# 3. COPY, ADD, COMMIT & PUSH
# ==========================================

# Copy a file into the cloned repository folder:
cp /path/to/source-file /path/to/repo-folder/

# Stage a specific file for commit:
git add <filename>

# Commit staged changes with a message:
git commit -m "Your commit message"

# Push a branch to GitHub (use PAT token instead of password):
git push origin <branch-name>


# ==========================================
# 4. PULL & MERGE ACROSS BRANCHES
# ==========================================

# Pull latest changes from remote branch before merging:
git pull origin <branch-name>

# Merge changes from 'config' branch into 'release' branch:
git checkout release
git pull origin release
git merge config
git push origin release

# Merge changes from 'release' branch into 'master' branch:
git checkout master
git pull origin master
git merge release
git push origin master

# View the latest commit summary to verify a merge:
git log -n 1 --oneline
