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
ls -a
```
```
.
..
.env
.git
.gitignore
README.md
answers.md
screenshots
scripts
server.log
tmp
```

```
git status
```
```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   answers.md

no changes added to commit (use "git add" and/or "git commit -a")
```

