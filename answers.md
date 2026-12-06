# DevOps Assignment 1 - Answers

- Name: Syed Muhammad Ammar Hussain
- Roll number: 65539
- Section: BS CS
- GitHub repository: https://github.com/SyedAmmarJafri/devops-assignment-1
- Partner: Omerullah Ansari (GitHub: omerullahansari)
- My pull request to my partner: https://github.com/omerullahansari/devops-assignment-1/pull/2
- My partner's pull request to me: https://github.com/SyedAmmarJafri/devops-assignment-1/pull/3

## Part 3, Task 1

Setup commands I ran first (they print nothing):
```
mkdir ~/devops-assignment-1
cd ~/devops-assignment-1
git init -b main
git config user.name "SyedAmmarJafri"
git config user.email "ammarjaffri38@gmail.com"
```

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

Setup commands I ran first (they print nothing):
```
echo "# DevOps Assignment 1" > README.md
printf '*.log\ntmp/\n.env\n' > .gitignore
touch server.log .env
mkdir tmp
touch tmp/test.txt
mkdir screenshots scripts
```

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
2. Code - Git, VS Code
3. Build - GitHub Actions
4. Test - pytest
5. Release - Docker images
6. Deploy - Kubernetes
7. Operate - Terraform, Ansible
8. Monitor - Prometheus, Grafana

### Q3
- Culture: hold a short blameless team meeting after each problem.
- Automation: use bash scripts and cron to do backups and checks.
- Lean: make small commits and small tasks instead of one big change.
- Measurement: count how often the team commits and merges each week.
- Sharing: share notes and tips with the team using README files and pull requests.

### Q4
(a) The four DORA metrics are deployment frequency, lead time for changes, change failure rate and time to restore service. The first two measure speed and the last two measure stability.
(b) An automated test that fails a push in minutes is Feedback. A blameless review after an outage is Continual learning. Releasing small changes every day is Flow.

## Part 2, Task 1

```
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
```
```
```

```
ls -R ~/assignment/linux
```
```
/home/ammar/assignment/linux:
data

/home/ammar/assignment/linux/data:
archive
reports

/home/ammar/assignment/linux/data/archive:

/home/ammar/assignment/linux/data/reports:
```

Explanation:
mkdir -p creates the folders and also any missing parent folders. ls -R lists the folders and everything inside them, so it shows reports and archive inside data.

## Part 2, Task 2

```
touch report.txt run.sh
```
```
```

```
chmod 640 report.txt
```
```
```

```
chmod 754 run.sh
```
```
```

```
ls -l
```
```
total 4
drwxrwxr-x 4 ammar ammar 4096 Dec  6 14:58 data
-rw-r----- 1 ammar ammar    0 Dec  6 14:59 report.txt
-rwxr-xr-- 1 ammar ammar    0 Dec  6 14:59 run.sh
```

Explanation:
report.txt uses 640 (rw-r-----). The owner can read and write, the group can only read, and others have no access.
run.sh uses 754 (rwxr-xr--). The owner can read, write and execute, the group can read and execute, and others can only read.
In the numbers, read = 4, write = 2 and execute = 1. For example 6 = 4+2 (read and write) and 7 = 4+2+1 (all three).

![Part 2 Task 2](screenshots/p2t2.png)

## Part 2, Task 3

Setup commands I ran first (they print nothing):
```
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
```

```
cat server.log
```
```
INFO start
ERROR disk full
INFO user login
WARN slow response
ERROR timeout
INFO user logout
ERROR disk full
INFO backup done
WARN memory high
ERROR timeout
INFO restart
ERROR disk full
```

```
grep ERROR server.log | wc -l
```
```
5
```

```
grep WARN server.log | wc -l
```
```
2
```

```
grep ERROR server.log | grep disk
```
```
ERROR disk full
ERROR disk full
ERROR disk full
```

Explanation:
There are 5 lines with ERROR and 2 lines with WARN. The last command shows only the lines with both ERROR and disk, which is "ERROR disk full" three times. grep finds the lines, the pipe (|) sends them to the next command, and wc -l counts the lines.

## Part 2, Task 4


```
ammar@ip-172-31-39-242:~/assignment/linux$ sleep 600 &
[1] 2578
ammar@ip-172-31-39-242:~/assignment/linux$ ps aux | grep "sleep 600"
ammar       2578  0.0  0.7  15860  7196 pts/0    S    15:05   0:00 sleep 600
ammar       2589  0.0  0.2   7276  2328 pts/0    S+   15:05   0:00 grep --color=auto sleep 600
ammar@ip-172-31-39-242:~/assignment/linux$ kill 2578
[1]+  Terminated                 sleep 600
ammar@ip-172-31-39-242:~/assignment/linux$ sleep 600 &
[1] 2608
ammar@ip-172-31-39-242:~/assignment/linux$ ps aux | grep "sleep 600"
ammar       2608  0.0  0.7  15860  7404 pts/0    S    15:06   0:00 sleep 600
ammar       2619  0.0  0.2   7276  2376 pts/0    S+   15:06   0:00 grep --color=auto sleep 600
ammar@ip-172-31-39-242:~/assignment/linux$ kill -9 2589
-bash: kill: (2589) - No such process
ammar@ip-172-31-39-242:~/assignment/linux$ kill -9 2608
[1]+  Killed                     sleep 600
ammar@ip-172-31-39-242:~/assignment/linux$ ps aux | grep "sleep 600"
ammar       2648  0.0  0.2   7276  2356 pts/0    S+   15:07   0:00 grep --color=auto sleep 600
```


Explanation:
A plain kill sends SIGTERM, which politely asks the process to stop so it can clean up first, so I use it first. kill -9 sends SIGKILL, which stops the process immediately with no cleanup, so I use it only when a process does not respond to a normal kill.

![Part 2 Task 4](screenshots/p2t4.png)

## Part 2, Task 5

```
whoami
```
```
ammar
```

```
groups
```
```
ammar sudo users
```

```
sudo apt update
```
```

WARNING: apt does not have a stable CLI interface. Use with caution in scripts.

Hit:1 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute InRelease
Get:2 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates InRelease [137 kB]
Get:3 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-backports InRelease [137 kB]
Get:4 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/main amd64v3 Packages [961 kB]
Get:5 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/main Translation-en [213 kB]
Get:6 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/main amd64 Components [110 kB]
Get:7 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/universe amd64v3 Packages [439 kB]
Get:8 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/universe Translation-en [142 kB]
Get:9 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/universe amd64 Components [208 kB]
Get:10 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/restricted amd64v3 Packages [690 kB]
Get:11 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/restricted Translation-en [142 kB]
Get:12 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/multiverse amd64v3 Packages [29.7 kB]
Get:13 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-updates/multiverse Translation-en [4468 B]
Get:14 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu resolute-backports/universe amd64 Components [1056 B]
Get:15 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Get:16 http://security.ubuntu.com/ubuntu resolute-security/main amd64v3 Packages [780 kB]
Get:17 http://security.ubuntu.com/ubuntu resolute-security/main Translation-en [170 kB]
Get:18 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Components [46.7 kB]
Get:19 http://security.ubuntu.com/ubuntu resolute-security/universe amd64v3 Packages [250 kB]
Get:20 http://security.ubuntu.com/ubuntu resolute-security/universe Translation-en [83.9 kB]
Get:21 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Components [62.7 kB]
Get:22 http://security.ubuntu.com/ubuntu resolute-security/restricted amd64v3 Packages [647 kB]
Get:23 http://security.ubuntu.com/ubuntu resolute-security/restricted Translation-en [134 kB]
Get:24 http://security.ubuntu.com/ubuntu resolute-security/multiverse amd64v3 Packages [28.7 kB]
Get:25 http://security.ubuntu.com/ubuntu resolute-security/multiverse Translation-en [4024 B]
Fetched 5559 kB in 3s (2150 kB/s)
Reading package lists...
Building dependency tree...
Reading state information...
143 packages can be upgraded. Run 'apt list --upgradable' to see them.
```

Explanation:
whoami shows my user name (ammar) and groups shows the groups I belong to. Using sudo only for single commands is safer than staying logged in as root because I have normal rights most of the time, so one wrong command cannot damage the whole system. It also keeps a log of which commands used sudo.

## Part 3, Task 3

Setup commands I ran first (they print nothing):
```
echo "This repository holds my DevOps Assignment 1 work." >> README.md
```

```
git status
```
```
On branch main
Your branch is up to date with 'origin/main'.

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   README.md

no changes added to commit (use "git add" and/or "git commit -a")
```

Area: the change is in the working directory (modified, but not staged yet).

```
git add README.md
```
```
```

```
git status
```
```
On branch main
Your branch is up to date with 'origin/main'.

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   README.md

```

Area: the change is in the staging area (ready to be committed).

```
git commit -m "Part 3: update README"
```
```
[main d7c7f69] Part 3: update README
 1 file changed, 1 insertion(+)
```

Area: the change is saved in the repository (the local commit history).

## Part 3, Task 4

```
git remote -v
```
```
origin	git@github.com:SyedAmmarJafri/devops-assignment-1.git (fetch)
origin	git@github.com:SyedAmmarJafri/devops-assignment-1.git (push)
```

```
git log --oneline
```
```
4cf4fae Part 3: staging area answers
d7c7f69 Part 3: update README
f8831c3 Part 2: Linux command line answers
c92bbf8 Part 1: DevOps concepts answers
cb2481a Part 3: tidy Task 2 answer
be9ca09 Part 3: initial commit with README, answers and .gitignore
64ef274 Part 3: initial commit with README, answers and .gitignore
```

Explanation:
I created an empty public repository on GitHub, added it as origin using the SSH URL, and pushed main with git push -u origin main. git remote -v shows the SSH URL for fetch and push, and git log --oneline shows my commits so far.

GitHub repository link: https://github.com/SyedAmmarJafri/devops-assignment-1

## Part 4, Task 1

Setup commands I ran first (they print nothing):
```
echo "# Notes" > notes.md
echo "These are my DevOps notes." >> notes.md
```

Note: I ran these steps in my real repository (the commits are in my history). I did not save the terminal output the first time, so the output below comes from running the same commands again in a practice repository. Only the commit IDs are different.

```
git switch -c add-notes
```
```
Switched to a new branch 'add-notes'
```

```
git add notes.md
```
```
```

```
git commit -m "Add notes.md"
```
```
[add-notes 77491d8] Add notes.md
 1 file changed, 1 insertion(+)
 create mode 100644 notes.md
```

```
git commit -am "Edit notes.md"
```
```
[add-notes 33ac1e6] Edit notes.md
 1 file changed, 1 insertion(+)
```

```
git switch main
```
```
Switched to branch 'main'
```

```
git merge add-notes
```
```
Updating 5509f22..33ac1e6
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 notes.md
```

```
git branch -d add-notes
```
```
Deleted branch add-notes (was 33ac1e6).
```

```
git log --oneline --graph
```
```
* 33ac1e6 Edit notes.md
* 77491d8 Add notes.md
* 5509f22 Start
```

Explanation:
Yes, the merge was a fast-forward. While the add-notes branch existed, nobody added any new commit to main, so main was still the starting point of the branch. Git only had to move the main pointer forward to the last commit of add-notes, and no new merge commit was needed.

## Part 4, Task 2

Setup commands I ran first (they print nothing):
```
echo "Hello from main" > greeting.txt
echo "Hello from A" > greeting.txt   # on branch-a
echo "Hello from B" > greeting.txt   # on branch-b
printf 'Hello from A\nHello from B\n' > greeting.txt   # resolving the conflict
```

Note: same as Task 1. The real merge commit is in my repository history (see the log at the end of Task 4).

```
git add greeting.txt
```
```
```

```
git commit -m "Add greeting.txt"
```
```
[main b9572a6] Add greeting.txt
 1 file changed, 1 insertion(+)
 create mode 100644 greeting.txt
```

```
git switch -c branch-a
```
```
Switched to a new branch 'branch-a'
```

```
git commit -am "Change greeting to A"
```
```
[branch-a c6516a9] Change greeting to A
 1 file changed, 1 insertion(+), 1 deletion(-)
```

```
git switch main
```
```
Switched to branch 'main'
```

```
git switch -c branch-b
```
```
Switched to a new branch 'branch-b'
```

```
git commit -am "Change greeting to B"
```
```
[branch-b 8a050df] Change greeting to B
 1 file changed, 1 insertion(+), 1 deletion(-)
```

```
git switch main
```
```
Switched to branch 'main'
```

```
git merge branch-a
```
```
Updating b9572a6..c6516a9
Fast-forward
 greeting.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```

```
git merge branch-b
```
```
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
```

```
cat greeting.txt
```
```
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```

```
cat greeting.txt
```
```
Hello from A
Hello from B
```

```
git add greeting.txt
```
```
```

```
git commit -m "Resolve merge conflict: keep both greetings"
```
```
[main ae07827] Resolve merge conflict: keep both greetings
```

```
git log --oneline --graph
```
```
*   ae07827 Resolve merge conflict: keep both greetings
|\  
| * 8a050df Change greeting to B
* | c6516a9 Change greeting to A
|/  
* b9572a6 Add greeting.txt
* 33ac1e6 Edit notes.md
* 77491d8 Add notes.md
* 5509f22 Start
```

Explanation:
<<<<<<< HEAD marks the start of the change from the current branch (main, which already had "Hello from A"). ======= separates the two versions. >>>>>>> branch-b marks the end of the change that comes from branch-b ("Hello from B").
Git could not resolve it by itself because both branches changed the same line of the same file in different ways, and Git cannot know which one is correct. I fixed it by hand, kept both greetings, then used git add and git commit to finish the merge.

## Part 4, Task 3

```
git clone git@github.com:SyedAmmarJafri/omer-devops-assignment-1.git partner-fork
```
```
Cloning into 'partner-fork'...
```

```
git remote -v
```
```
origin	git@github.com:SyedAmmarJafri/omer-devops-assignment-1.git (fetch)
origin	git@github.com:SyedAmmarJafri/omer-devops-assignment-1.git (push)
```

```
git switch -c add-ammar-tip
```
```
Switched to a new branch 'add-ammar-tip'
```

```
mkdir tips
```
```
mkdir: tips: File exists
```

```
printf "...\n...\n...\n" > tips/ammar.md
```
```
```

```
cat tips/ammar.md
```
```
...
...
...
```

```
git add tips
```
```
```

```
git commit -m "Add DevOps tips from Ammar"
```
```
[add-ammar-tip 866f495] Add DevOps tips from Ammar
 1 file changed, 3 insertions(+)
 create mode 100644 tips/ammar.md
```

```
git push -u origin add-ammar-tip
```
```
remote: 
remote: Create a pull request for 'add-ammar-tip' on GitHub by visiting:        
remote:      https://github.com/SyedAmmarJafri/omer-devops-assignment-1/pull/new/add-ammar-tip        
remote: 
To github.com:SyedAmmarJafri/omer-devops-assignment-1.git
 * [new branch]      add-ammar-tip -> add-ammar-tip
branch 'add-ammar-tip' set up to track 'origin/add-ammar-tip'.
```

```
git status --short
```
```
```

```
printf "TIP 1\nTIP 2\nTIP 3\n" > tips/ammar.md
```
```
```

```
cat tips/ammar.md
```
```
TIP 1
TIP 2
TIP 3
```

```
git add tips/ammar.md
```
```
```

```
git commit -m "Replace placeholder text with real DevOps tips"
```
```
[add-ammar-tip 62cad93] Replace placeholder text with real DevOps tips
 1 file changed, 3 insertions(+), 3 deletions(-)
```

```
git push
```
```
To github.com:SyedAmmarJafri/omer-devops-assignment-1.git
   866f495..62cad93  add-ammar-tip -> add-ammar-tip
```

```
printf "Commit small and often with clear messages, so any problem is easy to find and undo.\nAutomate repeated work with scripts and cron, so it runs the same way every time.\nNever commit secrets like passwords or keys, keep them in a .env file and add it to .gitignore.\n" > tips/ammar.md
```
```
```

```
cat tips/ammar.md
```
```
Commit small and often with clear messages, so any problem is easy to find and undo.
Automate repeated work with scripts and cron, so it runs the same way every time.
Never commit secrets like passwords or keys, keep them in a .env file and add it to .gitignore.
```

```
git add tips/ammar.md
```
```
```

```
git commit -m "Replace placeholder text with real DevOps tips"
```
```
[add-ammar-tip d32760f] Replace placeholder text with real DevOps tips
 1 file changed, 3 insertions(+), 3 deletions(-)
```

```
git push
```
```
To github.com:SyedAmmarJafri/omer-devops-assignment-1.git
   62cad93..d32760f  add-ammar-tip -> add-ammar-tip
```

```
git pull origin main
```
```
From github.com:SyedAmmarJafri/devops-assignment-1
 * branch            main       -> FETCH_HEAD
   37377d4..7ca8fc4  main       -> origin/main
Updating 37377d4..7ca8fc4
Fast-forward
 tips/omer.md | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 tips/omer.md
```

```
ls tips
```
```
omer.md
```

```
git log --oneline -5
```
```
7ca8fc4 Merge pull request #3 from omerullahansari/add-omer-tip
37377d4 Part 4: tips fix recorded
e5b4379 Add DevOps tips from Omer
2786227 Part 4: fork and pull request answers
5c3c7f1 Part 5: SSH key setup (localhost)
```


### Explanation (Part 4, Task 3)

I forked my partner's repo, made a branch called add-ammar-tip, and added my own file tips/ammar.md with three DevOps tips. I pushed the branch to my fork and opened a pull request to my partner's original repo. My partner did the same for my repo: he forked it, added tips/omer.md, and opened a pull request to me. I read his change in Files changed, left two comments (one on a single line), approved it, and merged it. Then I ran git pull on my server, and the new tips folder with omer.md showed up in my main branch.

My fork has a different name (omer-devops-assignment-1), because I already had a repo with the same name on my account. After my first push I also made a second commit to replace placeholder text with real tips.

- My pull request to my partner: https://github.com/omerullahansari/devops-assignment-1/pull/2
- My partner's pull request to me: https://github.com/SyedAmmarJafri/devops-assignment-1/pull/3

## Part 4, Task 4

Setup commands I ran first (they print nothing):
```
echo "Part 6 notes: the scripts are in the scripts/ folder." >> README.md
```

```
git show --stat HEAD
```
```
commit 0cf0bbe1a4f1e1891f9dbb85659df5707d96dacc
Author: SyedAmmarJafri <ammarjaffri38@gmail.com>
Date:   Sun Dec 6 15:33:05 2026 +0000

    Add Part 6 notes to README. Closes #1

 README.md | 1 +
 1 file changed, 1 insertion(+)
```

```
git log --oneline --graph --all | head -12
```
```
* 0cf0bbe Add Part 6 notes to README. Closes #1
*   f85e91d Resolve merge conflict: keep both greetings
|\  
| * d288ad9 Change greeting to B
* | e753fc5 Change greeting to A
|/  
* 032988f Add greeting.txt
* 281a729 Edit notes.md
* 52ed2da Add notes.md
* 57c03b9 Part 3: remote and log answers
* 4cf4fae Part 3: staging area answers
* d7c7f69 Part 3: update README
```

Explanation:
I created a GitHub Issue called "Add Part 6 notes" with the label documentation. Then I pushed a commit to main with Closes #1 in the message, so GitHub closed the issue automatically. The log above also shows my real branches and the merge commit from the conflict.

Closed issue link: https://github.com/SyedAmmarJafri/devops-assignment-1/issues/1

## Part 5, Task 1

```
sudo apt install -y apache2
```
```

WARNING: apt does not have a stable CLI interface. Use with caution in scripts.

Reading package lists...
Building dependency tree...
Reading state information...
Solving dependencies...
Installing:
  apache2

Installing dependencies:
  apache2-bin   apache2-utils  libaprutil1-dbd-sqlite3  libaprutil1t64
  apache2-data  libapr1t64     libaprutil1-ldap         liblua5.4-0

Suggested packages:
  apache2-doc  apache2-suexec-pristine  | apache2-suexec-custom  www-browser

Summary:
  Upgrading: 0, Installing: 9, Removing: 0, Not Upgrading: 143
  Download size: 0 B / 2108 kB
  Space needed: 8144 kB / 3821 MB available

Selecting previously unselected package libapr1t64:amd64.
(Reading database ... 
(Reading database ... 5%
(Reading database ... 10%
(Reading database ... 15%
(Reading database ... 20%
(Reading database ... 25%
(Reading database ... 30%
(Reading database ... 35%
(Reading database ... 40%
(Reading database ... 45%
(Reading database ... 50%
(Reading database ... 55%
(Reading database ... 60%
(Reading database ... 65%
(Reading database ... 70%
(Reading database ... 75%
(Reading database ... 80%
(Reading database ... 85%
(Reading database ... 90%
(Reading database ... 95%
(Reading database ... 100%
(Reading database ... 131789 files and directories currently installed.)
Preparing to unpack .../0-libapr1t64_1.7.6-3_amd64v3.deb ...
Unpacking libapr1t64:amd64 (1.7.6-3) ...
Selecting previously unselected package libaprutil1t64:amd64.
Preparing to unpack .../1-libaprutil1t64_1.6.3-3ubuntu3.1_amd64v3.deb ...
Unpacking libaprutil1t64:amd64 (1.6.3-3ubuntu3.1) ...
Selecting previously unselected package libaprutil1-dbd-sqlite3:amd64.
Preparing to unpack .../2-libaprutil1-dbd-sqlite3_1.6.3-3ubuntu3.1_amd64v3.deb ...
Unpacking libaprutil1-dbd-sqlite3:amd64 (1.6.3-3ubuntu3.1) ...
Selecting previously unselected package libaprutil1-ldap:amd64.
Preparing to unpack .../3-libaprutil1-ldap_1.6.3-3ubuntu3.1_amd64v3.deb ...
Unpacking libaprutil1-ldap:amd64 (1.6.3-3ubuntu3.1) ...
Selecting previously unselected package liblua5.4-0:amd64.
Preparing to unpack .../4-liblua5.4-0_5.4.8-1build1_amd64v3.deb ...
Unpacking liblua5.4-0:amd64 (5.4.8-1build1) ...
Selecting previously unselected package apache2-bin.
Preparing to unpack .../5-apache2-bin_2.4.66-2ubuntu2.9_amd64v3.deb ...
Unpacking apache2-bin (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package apache2-data.
Preparing to unpack .../6-apache2-data_2.4.66-2ubuntu2.9_all.deb ...
Unpacking apache2-data (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package apache2-utils.
Preparing to unpack .../7-apache2-utils_2.4.66-2ubuntu2.9_amd64v3.deb ...
Unpacking apache2-utils (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package apache2.
Preparing to unpack .../8-apache2_2.4.66-2ubuntu2.9_amd64v3.deb ...
Unpacking apache2 (2.4.66-2ubuntu2.9) ...
Setting up libapr1t64:amd64 (1.7.6-3) ...
Setting up liblua5.4-0:amd64 (5.4.8-1build1) ...
Setting up apache2-data (2.4.66-2ubuntu2.9) ...
Setting up libaprutil1t64:amd64 (1.6.3-3ubuntu3.1) ...
Setting up libaprutil1-ldap:amd64 (1.6.3-3ubuntu3.1) ...
Setting up libaprutil1-dbd-sqlite3:amd64 (1.6.3-3ubuntu3.1) ...
Setting up apache2-utils (2.4.66-2ubuntu2.9) ...
Setting up apache2-bin (2.4.66-2ubuntu2.9) ...
Setting up apache2 (2.4.66-2ubuntu2.9) ...
Enabling module mpm_event.
Enabling module authz_core.
Enabling module authz_host.
Enabling module authn_core.
Enabling module auth_basic.
Enabling module access_compat.
Enabling module authn_file.
Enabling module authz_user.
Enabling module alias.
Enabling module dir.
Enabling module autoindex.
Enabling module env.
Enabling module mime.
Enabling module negotiation.
Enabling module setenvif.
Enabling module filter.
Enabling module deflate.
Enabling module status.
Enabling module reqtimeout.
Enabling conf charset.
Enabling conf localized-error-pages.
Enabling conf other-vhosts-access-log.
Enabling conf security.
Enabling conf serve-cgi-bin.
Enabling site 000-default.
Created symlink '/etc/systemd/system/multi-user.target.wants/apache2.service' → '/usr/lib/systemd/system/apache2.service'.

Created symlink '/etc/systemd/system/multi-user.target.wants/apache-htcacheclean.service' → '/usr/lib/systemd/system/apache-htcacheclean.service'.

Processing triggers for ufw (0.36.2-9build1) ...
Processing triggers for man-db (2.13.1-1build1) ...
Processing triggers for libc-bin (2.43-2ubuntu2.4) ...

Running kernel seems to be up-to-date.

No services need to be restarted.

No containers need to be restarted.

No user sessions are running outdated binaries.

No VM guests are running outdated hypervisor (qemu) binaries on this host.
```

```
systemctl status apache2 --no-pager
```
```
● apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: active (running) since Sun 2026-12-06 16:07:20 UTC; 4s ago
 Invocation: d1481a73e5694624b9026b9968a5b5bb
       Docs: https://httpd.apache.org/docs/2.4/
   Main PID: 9844 (apache2)
     Status: "Processing requests..."
      Tasks: 55 (limit: 627)
     Memory: 5.6M (peak: 5.9M)
        CPU: 88ms
     CGroup: /system.slice/apache2.service
             ├─9844 /usr/sbin/apache2 -k start -DFOREGROUND
             ├─9858 /usr/sbin/apache2 -k start -DFOREGROUND
             └─9859 /usr/sbin/apache2 -k start -DFOREGROUND
```

```
sudo systemctl stop apache2
```
```
```

```
systemctl status apache2 --no-pager
```
```
○ apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: inactive (dead) since Sun 2026-12-06 16:07:24 UTC; 21ms ago
   Duration: 4.734s
 Invocation: d1481a73e5694624b9026b9968a5b5bb
       Docs: https://httpd.apache.org/docs/2.4/
    Process: 9844 ExecStart=/usr/sbin/apachectl start (code=exited, status=0/SUCCESS)
    Process: 10202 ExecStop=/usr/sbin/apachectl graceful-stop (code=exited, status=0/SUCCESS)
   Main PID: 9844 (code=exited, status=0/SUCCESS)
     Status: "Processing requests..."
   Mem peak: 7.9M
        CPU: 140ms
```

```
sudo systemctl start apache2
```
```
```

```
sudo systemctl enable apache2
```
```
Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
```

```
systemctl is-enabled apache2
```
```
enabled
```

```
sudo journalctl -u apache2 --since today --no-pager
```
```
Dec 06 16:07:20 ip-172-31-39-242 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 06 16:07:20 ip-172-31-39-242 systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 06 16:07:24 ip-172-31-39-242 systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 06 16:07:24 ip-172-31-39-242 systemd[1]: apache2.service: Deactivated successfully.
Dec 06 16:07:24 ip-172-31-39-242 systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Dec 06 16:07:25 ip-172-31-39-242 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 06 16:07:25 ip-172-31-39-242 systemd[1]: Started apache2.service - The Apache HTTP Server.
```

Explanation:
systemctl start runs the service right now, but it does not keep it after a reboot. systemctl enable makes the service start automatically every time the server boots, but it does not start it right now.

![Part 5 Task 1 - stopped](screenshots/p5t1a.png)
![Part 5 Task 1 - enabled and logs](screenshots/p5t1b.png)

## Part 5, Task 2

Setup commands I ran first (they print nothing):
```
export APP_ENV=staging
```

```
echo $APP_ENV
```
```
staging
```

```
printenv APP_ENV
```
```
staging
```

Commands in a new terminal (second SSH session):
```
echo "APP_ENV is: [$APP_ENV]"
printenv APP_ENV; echo "exit code: $?"
```
Output:
```
APP_ENV is: []
exit code: 1
```
Explanation:
In the first terminal the variable shows staging. In the new terminal it is empty, because export only sets the variable inside the current shell session and its child processes. A new terminal starts a new shell that does not have it. To make a variable permanent I would add the line export APP_ENV=staging to the file ~/.bashrc (or ~/.profile) so it loads in every new shell.

![Part 5 Task 2](screenshots/p5t2.png)

## Part 5, Task 3

Note: I could not reach a partner's machine, so I used ssh localhost, as the assignment allows. My own server acts as the "partner machine" here.

```
hostname -I
```
```
172.31.39.242 
```

```
ssh-keygen -t ed25519 -f ~/.ssh/id_p5 -N "" -C "ammar-p5"
```
```
Generating public/private ed25519 key pair.
Your identification has been saved in /home/ammar/.ssh/id_p5
Your public key has been saved in /home/ammar/.ssh/id_p5.pub
The key fingerprint is:
SHA256:cwV86/c7T6JS0atgPL/9KYcc5+GKgATfprZxbIxa9Qg ammar-p5
The key's randomart image is:
+--[ED25519 256]--+
|         ..      |
|          ...    |
|     .     ..o   |
|      o .  .o .  |
|       ES=.. . . |
|      . XoB o.oo |
|       B O *.oB.o|
|      + = o +* Bo|
|     . .   ooo=+*|
+----[SHA256]-----+
```

```
ls -l ~/.ssh/id_p5 ~/.ssh/id_p5.pub
```
```
-rw------- 1 ammar ammar 399 Dec  6 17:50 /home/ammar/.ssh/id_p5
-rw-r--r-- 1 ammar ammar  90 Dec  6 17:50 /home/ammar/.ssh/id_p5.pub
```

```
ssh-copy-id -i ~/.ssh/id_p5.pub ammar@localhost
```
```
/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: "/home/ammar/.ssh/id_p5.pub"
/usr/bin/ssh-copy-id: INFO: attempting to log in with the new key(s), to filter out any that are already installed
/usr/bin/ssh-copy-id: INFO: 1 key(s) remain to be installed -- if you are prompted now it is to install the new keys

Number of key(s) added: 1

Now try logging into the machine, with: "ssh -i /home/ammar/.ssh/id_p5 'ammar@localhost'"
and check to make sure that only the key(s) you wanted were added.

```

```
ssh -i ~/.ssh/id_p5 -o IdentitiesOnly=yes ammar@localhost "hostname; whoami"
```
```
ip-172-31-39-242
ammar
```

```
echo "Hello from Ammar" > ~/assignment/hello-from-ammar.txt
```
```
```

```
scp -i ~/.ssh/id_p5 -o IdentitiesOnly=yes ~/assignment/hello-from-ammar.txt ammar@localhost:~
```
```
```

```
ls -l ~/hello-from-ammar.txt
```
```
-rw-rw-r-- 1 ammar ammar 17 Dec  6 17:51 /home/ammar/hello-from-ammar.txt
```

```
cat ~/.ssh/id_p5.pub
```
```
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDIgst5pNKuav1evV1om139DMR4vs5DibPLHg89Bwsmf ammar-p5
```

```
cat ~/.ssh/authorized_keys
```
```
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCbx6w2qQ2iO2zlVgcxCqOSQtZ0sCv7zWrOCS35OCr19gv+17l7V67t7kfkxkzWqxaDxaSc9jtsssnnYsCz3pQrcBmDOlGue0BSBCf7czmef8MUWad0+vfYEZiQSk5aVrWKaEimS5U0NxKGh1pZ1L6Kj59bNqw0qN1cyj447xRbS4PgjhYeLox5BH87VfFmEfwuFHVOmxpUqpWhRdKlcywmBYkWXWKvu3BS8TOzLon+QsDQAeE5JtyeylL4DmNcSRSFkFnn79M+E1tjw0Fw3iII43VvilwROLVxkRI93hcYupPTgqGY/rMVGq6wcJu2u/BcFSV/58OEdowiF/J7O7dv DevOps
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHFD42oeahjFpLAIjnPkIl1PUVbjnV18xUDjveoqFCbU ammarjaffri38@gmail.com
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDIgst5pNKuav1evV1om139DMR4vs5DibPLHg89Bwsmf ammar-p5
```

Explanation:
I generated a new key pair, id_p5 (private) and id_p5.pub (public), with ssh-keygen. EC2 does not allow password logins, so ssh-copy-id could not ask for a password. I first added my existing key to authorized_keys, then ssh-copy-id installed id_p5.pub, and I could log in with the key and no password. I copied hello-from-ammar.txt with scp, and authorized_keys now contains my public key (the line ending in ammar-p5).
The private key (id_p5) must stay private. The public key (id_p5.pub) is safe to share. If someone gets the private key, they can log in to every machine that trusts it as me, read or delete files, and run commands, and I would not notice because no password is needed.

![Part 5 Task 3](screenshots/p5t3.png)

## Part 6, Task 1

```
cat scripts/sys_report.sh
```
```
#!/bin/bash
# Prints a short system report

host=$(hostname)
today=$(date +%F)

echo "Hostname: $host"
echo "Date: $today"
echo "Current user: $(whoami)"
echo "Disk usage of /:"
df -h /
```

```
./scripts/sys_report.sh
```
```
Hostname: ip-172-31-39-242
Date: 2026-12-06
Current user: ammar
Disk usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/root       6.7G  3.1G  3.6G  47% /
```

Explanation:
The script stores the output of the hostname and date commands in the variables host and today using command substitution $( ). date +%F gives the date as YYYY-MM-DD. Then it prints the hostname, the date, the current user and the disk usage of / with df -h /.

## Part 6, Task 2

```
cat scripts/backup_linux.sh
```
```
#!/bin/bash
# Makes a backup of ~/assignment/linux

SRC="$HOME/assignment/linux"
DEST_DIR="$HOME/assignment/backups"

# stop with an error if the source folder is missing
if [ ! -d "$SRC" ]; then
    echo "Error: source folder $SRC does not exist" >&2
    exit 1
fi

# create the backup folder if it is missing
mkdir -p "$DEST_DIR"

timestamp=$(date +%Y-%m-%d-%H%M)
tar -czf "$DEST_DIR/linux-$timestamp.tar.gz" -C "$HOME/assignment" linux

echo "Backup created: $DEST_DIR/linux-$timestamp.tar.gz"
```

```
./scripts/backup_linux.sh
```
```
Backup created: /home/ammar/assignment/backups/linux-2026-12-06-1618.tar.gz
```

```
mv ~/assignment/linux ~/assignment/linux_old
```
```
```

```
./scripts/backup_linux.sh; echo "exit code: $?"
```
```
Error: source folder /home/ammar/assignment/linux does not exist
exit code: 1
```

```
mv ~/assignment/linux_old ~/assignment/linux
```
```
```

```
tar -tzf $(ls -t ~/assignment/backups/*.tar.gz | head -1)
```
```
linux/
linux/report.txt
linux/data/
linux/data/archive/
linux/data/reports/
linux/run.sh
linux/server.log
```

Explanation:
The script first checks if the source folder exists with [ ! -d ]. If it does not exist, it prints an error and stops with exit 1. Otherwise it creates the backups folder with mkdir -p, makes a timestamp in the format YYYY-MM-DD-HHMM and uses tar -czf to make a compressed archive. In the second run I renamed the folder, so the script printed the error and echo $? showed 1. tar -tzf lists the files inside the archive without extracting them.

## Part 6, Task 3

```
cat scripts/site_check.sh
```
```
#!/bin/bash
# Checks if the local web server answers with HTTP 200

code=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$code" = "200" ]; then
    echo "OK"
else
    echo "FAIL $code"
    exit 1
fi
```

```
sudo systemctl start apache2
```
```
```

```
./scripts/site_check.sh; echo "exit code: $?"
```
```
OK
exit code: 0
```

```
sudo systemctl stop apache2
```
```
```

```
./scripts/site_check.sh; echo "exit code: $?"
```
```
FAIL 000
exit code: 1
```

```
sudo systemctl start apache2
```
```
```

Explanation:
curl -s hides the progress, -o /dev/null throws away the page, and -w "%{http_code}" prints only the HTTP status code, which is saved in the variable code. If code is 200 the script prints OK. Otherwise it prints FAIL with the code and exits with 1. When Apache was stopped, curl could not connect, so the code was 000 and the script failed with exit code 1.

## Part 6, Task 4

```
crontab -l
```
```
# Edit this file to introduce tasks to be run by cron.
# 
# Each task to run has to be defined through a single line
# indicating with different fields when the task will be run
# and what command to run for the task
# 
# To define the time you can provide concrete values for
# minute (m), hour (h), day of month (dom), month (mon),
# and day of week (dow) or use '*' in these fields (for 'any').
# 
# Notice that tasks will be started based on the cron's system
# daemon's notion of time and timezones.
# 
# Output of the crontab jobs (including errors) is sent through
# email to the user the crontab file belongs to (unless redirected).
# 
# For example, you can run a backup of all your user accounts
# at 5 a.m every week with:
# 0 5 * * 1 tar -zcf /var/backups/home.tgz /home/
# 
# For more information see the manual pages of crontab(5) and cron(8)
# 
# m h  dom mon dow   command
*/2 * * * * /home/ammar/devops-assignment-1/scripts/site_check.sh >> /home/ammar/assignment/cron.log 2>&1

```

```
tail ~/assignment/cron.log
```
```
OK
OK
OK
OK
OK
OK
OK
OK
OK
OK
```

Explanation:
The cron line has five time fields: minute, hour, day of month, month and day of week. */2 in the minute field means every 2 minutes. I used absolute paths because cron does not run in my home folder. >> appends the output to cron.log and 2>&1 sends the errors to the same file.

Crontab time fields (not installed):
(a) Every day at 14:30:
```
30 14 * * *
```
(b) Every Monday to Friday at 06:00:
```
0 6 * * 1-5
```
