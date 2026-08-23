---
ssh:
ssh-keygen:
github:
---

ssh-keygen -t ed25519 -C "your_email@example.com"

copy public:
pbcopy < ~/.ssh/id_ed25519.pub

# Go to github and paste in the new machine:
github.com
settings
ssh and gpg keys
paste
# Test the link:
ssh -T git@github.com
# Point your local repo to GitHub using your SSH URL
git remote add origin git@github.com:your-username/your-repo-name.git

# Rename your default branch to main (GitHub's standard)
git branch -M main

# Push the code!
git push -u origin main
