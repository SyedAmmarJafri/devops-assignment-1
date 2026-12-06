# DevOps Assignment 1 - Answers

Name: SyedAmmarJafri

## Part 3, Task 1

```
git config user.name
```
```
SyedAmmarJafri
```

```
git config user.email
```
```
ammarjaffri38@gmail.com
```


## Part 3, Task 2

```
cat .gitignore
```
```
*.log
tmp/
.env
```

```
git status
```
```
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	.gitignore
	README.md
	answers.md

nothing added to commit but untracked files present (use "git add" to track)
```

```
git add .
```
```
```

```
git commit -m "Part 3: initial commit with README, answers and .gitignore"
```
```
[main (root-commit) 64ef274] Part 3: initial commit with README, answers and .gitignore
 3 files changed, 57 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 README.md
 create mode 100644 answers.md
```


Explanation:
I made a .gitignore file with *.log, tmp/ and .env. When I ran git status, server.log, tmp/ and .env were not shown, so Git is ignoring them. Then I used git add . to stage the other files and git commit to save them with a clear message.


## Part 1

### Q1
Problem 1: Developers and operations work in separate teams and blame each other. DevOps fixes this by making one team with shared goals and shared responsibility.
Problem 2: Releases are big and happen only every three months. DevOps fixes this with automation (CI/CD) so small changes go live often.

### Q2
1. Plan - GitHub Issues
2. Code - Git
3. Build - Maven
4. Test - JUnit
5. Release - GitHub Releases
6. Deploy - Ansible
7. Operate - systemd
8. Monitor - Prometheus

### Q3
- Culture: hold a short blameless team meeting after each problem.
- Automation: use bash scripts and cron to do backups and checks.
- Lean: make small commits and small tasks instead of one big change.
- Measurement: count how often the team commits and merges each week.
- Sharing: share notes and tips with the team using README files and pull requests.

### Q4
(a) The four DORA metrics are deployment frequency, lead time for changes, change failure rate and time to restore service. The first two measure speed and the last two measure stability.
(b) An automated test that fails a push in minutes is Feedback. A blameless review after an outage is Continual learning. Releasing small changes every day is Flow.
