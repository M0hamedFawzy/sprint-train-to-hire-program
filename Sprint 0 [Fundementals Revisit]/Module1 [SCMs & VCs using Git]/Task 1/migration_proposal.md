# Migration Proposal: Modernizing Version Control at NexusFlow AI

**To:** Engineering Leadership & Development Pod Staff  
**From:** Mohamed Fawzy, Configuration Management Analyst  
**CC:** Elena Rostova, Principal Configuration Manager  
**Date:** December 11, 2026

---

## Executive Summary 

NexusFlow AI is proposing to move its development pod from legacy centrialized version control system to distributed workflow using **Git** and **GitHub**.

This transition will eleminate developers to override each other's code, will reduce the development overhead, and introduce more freedom, flexibility, and agility for each dev to work on its own copy of code utilising the great benefits of ditributed version control system. 

This workflow supports the **S**oftware **D**evelopment **L**ife **C**ycle **(SDLC)** : it will help the team plan, develop, test, review, release, and maintain the Software. The proposal below introduces the basic Git concepts and the daily workflow the pod should follow.


## Centralized vs. Distributed Version Control

A centralized version control system depends on a client-server relationship. Developers pull a live copy of the project to work on. they need to be online the whole development process not to miss any updated on the central repository which introduces many problem like bottelneck on the server side, along with developers stepping on each other's toe which means non-sych woek flow that lead to slow development process.

With Distributed version control system we eleminate these problems and introduce many benifits like:

1. **Work independently offline :** A distributed system lets each developer pull a copy from the main project code and work on this local copy offline, doing changes, updated, or even new features, and then merging them with the main copy to push it again with the main repository.

2. **Workd faster :** Because the central idea of a distributed sytem is to be distributed and offline along all the developerrs it provides faster development decisions like making new branches for new features, bug fixes, and even new releases without the need to have a responese from a server side. 

3. **Avilability :** Thers is no need to panic or pause the work whenever the server and the system is down, the developer just works on his own local copy and whenever the service is back again he can simply do a `pull request` and his local copy will be updated.

4. **Safer paraller work :** A safer paraller work as each developer works on his own local copy without interrupting any other developer, and all of them work parallel on their tasks.

That's being said, we now understand the difference between a centralized and distributed system and why we should switch to this development decision. below we will discuss on more technical terms and see how the workflow will be conducted throughout the whole pod development process.

## Git vs. GitHub

There may be a litte confusion between these two terms specially with team who are new to the distributed systems, but in teh simplest way we can say that :

**Git** is the distributed version control system that the developers use to perform `push/pull` requests, make commits, branched, and merge branched with each other or even the main local copy while facilitation the testing and version releasing process. Thay use the Git-command tool to use Git commands.

**GitHub** is the cloud platform that hosts remote git repositories, allowing developers to perform `push/pull` requests, review code, make comments, and manage the release versions and changed throughout the whole development process.


## The Git File Lifecycle

Git consits of three important stages or areas:

1. **Working Copy :** The project files resides locally in the developer's folder. He can work on it, change or update it, but it's not ready to be commited and seen by the team yet.

2. **Staging Area :** This is where the developer put the files or changes he did to the staging area using git comman `git add <stages_files>`. this signifies the files that are ready to be commited and shared remotely with the other developers.

3. **Commit :** This is teh final stage/are whete the developer commits the changes/updates to his files through taking a snapshot to these changes, all done using this git comman `git commit -m "commit message that the user specifies"`. Now the changes are commited locally but not yet published to the remote repository to be reviewed ans seen by the other developers. And to do so we will use this git comman `git push -u origin <commited_files>`

Note that: each commit is a snapshot and a history for the cahnges done to the files locally and each commit has it's uniqe id called **Commit ID**

**The normal work flow for the git life cycle is :**   
changes/udates on the local file **(Working Copy)** -> Stages the required files **(Staging Area)** `git add .` -> Commit the changes done to the files **(Commit)** `git commit -m "message the user add"`

**From Commit to Staged area :** `git reset --soft HEAD~1`

**From Commit to Working Copy :** `git reset --mixed HEAD~1`

**From Staging area to Working Copy :** `git restore --staged <file_name>`


## Daily Git Workflow (Cheat Sheet)

Below this is a **cheat sheet** for daily used commands we will use at NexusFlow AI to help us work efficiently, faster, and safer:

- `git pull <repo_url>` -> **To pull the remote working repository files to our local machine.** 

- `git branch <branch_name>` -> **To create a branch where you can safely add features without changin your main local repository.** 

- `git switch <branch_name or main>` -> **To switch from main to branch or from any branch to another.**  

- `git switch <branch_name or main>` -> **To switch from main to branch or from any branch to another.** 

- `git status` -> **To see the status of the current local repository if any changes done** 

- `git log` -> **To see the log history of every commit done with it's information, commitID, and ven date.** 

- `git add .` -> **To add the files to the staging area.** 

- `git commit -m "message_user_put` -> **To commit the canges done to the files creating a snapshot that can be view via log.** 

- `git pull --rebase origin develop` -> **To pull the lates changes done to the develop branch that the team works on safely and then rebase it to the current local develop files, and if any conflicts appear the developer will resolve it manually then continue the rebase usign `git rebase --continue`.** 

- `git push -u origin develop` -> **To push the updates done in the end of development phase (EOD) to the remote repo to be checked and reviewed.** 



 


## Branching Strategy

NexusFlow AI will maintain **two long term shared branches**:

- **`main`:** Contains stable, tested, production-ready code. The team merges into this branch when a release is ready.

- **`develop`:** The shared integration branch for completed features and bug fixes. Work is combined and tested here before it is considered ready for a release.

## How the work flow will be moving between `main` and `develop` branches: ##  

1. The developer will pull a local copy from the remote `develop branch` to his local folder and then will work in for example **feature A**. He created a new branch called **feature/A**.

2. When the developer finished with this feature and commits his changes, he will do a pull request to the latest changes in the `develop` branch. after running checks and sees no conflicts happens he will merge the `feature/A` branch with the `develop` branch and then deletes the temporary branch.

3. Multiple developer will work on their own versions and tasks creating different branches to the `develop` branch and then merging it, and after testing they will do a `push request` to push the code to the remote GitHub repository.

4. Aftre reviewing the updates done on the `develop` branch by multiple developers and when these changes met with the release plan it will be merges with the `main` branch **the stable one**.

```
There will be a diagram shows the complete workflow, the two long term branched and the temporarly feature branch to graps more better and solid Idea how this work and will visually be represented.
```
 