#!/bin/bash

################################
# Author : Dnyaneshwari Wagh
# Date   : 30th December 2025
#
# Description:
# This script lists all users with read access to a GitHub repository.
# 
# Input Parameters:
#   1. Repo owner (username of the repository owner)
#   2. Repo name (name of the repository)
#
# Requirements:
#   - Export your GitHub username:  export username="YourGitHubUsername"
#   - Export your personal access token:  export token="YourPAT"
#   - jq installed on your system
#
# Example:
#   ./list-users.sh Dnyaneshwariwagh Calculator
################################

# GitHub API URL
API_URL="https://api.github.com"

# Username and token (export these before running)
USERNAME="$username"
TOKEN="$token"

# Input parameters
REPO_OWNER=$1
REPO_NAME=$2

# ----------------------------
# Helper function to check inputs
# ----------------------------
helper() {
    expected_cmd_args=2
    if [ $# -ne $expected_cmd_args ]; then
        echo "Usage: $0 <repo-owner> <repo-name>"
        echo "Make sure you have exported your username and token:"
        echo "  export username=\"YourGitHubUsername\""
        echo "  export token=\"YourPersonalAccessToken\""
        exit 1
    fi

    # Check if token is set
    if [ -z "$TOKEN" ]; then
        echo "ERROR: GitHub token not set. Export it before running the script:"
        echo "  export token=\"YourPersonalAccessToken\""
        exit 1
    fi
}

# ----------------------------
# Function to call GitHub API
# ----------------------------
github_api_get() {
    local endpoint="$1"
    local url="${API_URL}/${endpoint}"

    # Use Bearer token for authentication
    curl -s \
        -H "Authorization: Bearer $TOKEN" \
        -H "Accept: application/vnd.github+json" \
        "$url"
}

# ----------------------------
# Function to list users with read access
# ----------------------------
list_users_with_read_access() {
    local endpoint="repos/${REPO_OWNER}/${REPO_NAME}/collaborators"

    # Fetch collaborators
    response=$(github_api_get "$endpoint")

    # Check if response is an array (collaborators list)
    if ! echo "$response" | jq -e 'type=="array"' >/dev/null; then
        echo "Cannot access collaborators for ${REPO_OWNER}/${REPO_NAME}."
        echo "GitHub returned:"
        echo "$response" | jq
        exit 1
    fi

    # Extract logins
    collaborators=$(echo "$response" | jq -r '.[].login')

    # Display collaborators
    if [[ -z "$collaborators" ]]; then
        echo "No users with read access found for ${REPO_OWNER}/${REPO_NAME}."
    else
        echo "Users with read access to ${REPO_OWNER}/${REPO_NAME}:"
        echo "$collaborators"
    fi
}

# ----------------------------
# Main script execution
# ----------------------------
helper "$@"
echo "Listing users with read access to ${REPO_OWNER}/${REPO_NAME}..."
list_users_with_read_access




