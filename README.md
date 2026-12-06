# Deepanshu Sharma · DeveloperPortfolio

B.Tech CSE (Robotics & AI) · Roll 2601630029 · K.R. Mangalam University

CS Fundamentals (CSE103) capstone. The four exercises cover a Linux workstation, Bash automation, public APIs and a technical portfolio.

| Question | Work |
| --- | --- |
| 1. Linux | [System profile and binary arithmetic](Linux/system_profile.md) · [Command output](Linux/commands_output.txt) |
| 2. Shell scripting | [System report](ShellScripts/sysinfo.sh) · [Saved output](ShellScripts/sysinfo_output.txt) · [Backup](ShellScripts/backup.sh) · [Backup log](ShellScripts/backup.log) |
| 3. APIs and Git | [API notes](API/api_summary.md) · [GitHub profile response](API/github_profile.json) · [Public posts](API/sample_posts.json) · [Python summary](API/profile_summary.py) |
| 4. Portfolio | [Technical résumé](Portfolio/resume.pdf) · [Semester roadmap](Portfolio/learning_roadmap.md) · [Website source](index.html) |

**Run the Linux exercises** on Ubuntu or WSL, from the repository root:

```bash
./Linux/capture.sh
./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh "$PWD"
python3 API/profile_summary.py
git log --oneline
```

The included readings were recorded on Ubuntu 26.04.1 LTS under WSL2. Running the first command again captures the current workstation. The backup archive and full log are saved in `~/DeveloperPortfolio_Backups/`.

Screenshots of saved Ubuntu output: [Linux workstation](Screenshots/linux_demo.png) · [System report](Screenshots/sysinfo_demo.png) · [Backup](Screenshots/backup_demo.png) · [API](Screenshots/api_demo.png)

[GitHub profile screenshot](Screenshots/github_profile.png) · [LinkedIn profile screenshot](Screenshots/linkedin_profile.png)

[GitHub](https://github.com/deepanshush2616-git) · [LinkedIn](https://www.linkedin.com/in/deepanshu-sharma-a56893432/) · [Portfolio website](https://deepanshush2616-git.github.io/DeveloperPortfolio/)
