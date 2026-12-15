# Publishing this project to GitHub

## Before publishing

1. Extract `Enterprise-IAM-Lab-GitHub-Ready.zip`.
2. Review the screenshots and Markdown files once more.
3. Confirm that no real passwords, private keys, personal files, VM disks, or unrelated host information are present.
4. Create an empty GitHub repository named `Enterprise-IAM-Lab`. Do not initialize it with a README, license, or `.gitignore`, because those files are already in this project.
5. Choose Public only if you are comfortable making the project and its screenshots visible to anyone. Otherwise choose Private.

## Upload with Git from Windows PowerShell

Open PowerShell in the extracted `Enterprise-IAM-Lab` folder and run:

```powershell
git init
git add .
git status --short
```

Review the staged file list. Confirm that it contains the Markdown files, PowerShell scripts, `.gitignore`, and evidence `.jpg` files. It must not contain `.vdi`, `.vbox`, credentials, private keys, or unrelated personal files.

Then commit:

```powershell
git commit -m "Initial commit: Enterprise IAM lab"
git branch -M main
git remote add origin https://github.com/<YOUR_GITHUB_USERNAME>/Enterprise-IAM-Lab.git
git push -u origin main
```

Replace `<YOUR_GITHUB_USERNAME>` with your GitHub username.

If Git asks for identity configuration, set the name and email you want associated with commits:

```powershell
git config --global user.name "Your GitHub Name"
git config --global user.email "your-verified-github-email@example.com"
```

Use a verified email address or GitHub's private noreply address. Never put an access token or password in a command, script, or repository file.

## After publishing

- Open the repository page and confirm that `README.md` renders correctly.
- Open several evidence images to confirm that they display.
- Check that all documentation links work.
- Add a short project description and relevant topics such as `active-directory`, `iam`, `windows-server`, `powershell`, `rbac`, and `mitre-attack`.
