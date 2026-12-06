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

