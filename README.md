# GitHub Repository Access Analyzer

This repository contains a Bash script that allows you to check **who has access to a GitHub repository**. It is useful for repository owners or administrators who want to see all collaborators and users with read access.

## Overview

The purpose of this repository is to provide a **simple way to check repository access**. By running this script, you can quickly see which users have permissions to a repository without manually checking on GitHub.  

---

## Requirements

- A Linux environment (EC2 instance recommended)  
- Bash shell  
- `jq` installed (`sudo apt install jq` on Ubuntu)  
- GitHub Personal Access Token (PAT) with repo access  

---

## Setup and Usage

1. **Create an EC2 instance** (or use any Linux machine).  

2. **Clone this repository** to your EC2 instance:

```bash
git clone https://github.com/Dnyaneshwariwagh/github-repo-access-analyzer
```
3. Navigate into the repository:
   
```bash 
cd github-repo-access-analyzer/github-api
```
4. Export your GitHub username and Personal Access Token (PAT):

```bash
export username="Dnyaneshwariwagh"
export token="<your token>"
```
* username → your GitHub username
* token → your GitHub Personal Access Token
* Run the script with the repository owner and repository name:
  example:
  ```bash
  ./list-users.sh Dnyaneshwariwagh Calculator
  ```
This will output the users who have read access to the repository.

Example Output:

Listing users with read access to Dnyaneshwariwagh/Calculator...
Users with read access to Dnyaneshwariwagh/Calculator:
Dnyaneshwariwagh
