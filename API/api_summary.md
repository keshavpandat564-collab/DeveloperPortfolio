# API Interaction Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) is a set of web rules that allows different software applications to communicate over the internet using standard HTTP methods like GET, POST, PUT, and DELETE. It transfers data in lightweight, structured formats such as JSON so clients can easily fetch or update information from a server.

## HTTP Status Codes Observed
- **200 OK:** Indicates that the HTTP request succeeded and the server returned the requested data (for example, fetching the GitHub profile JSON and sample posts).
- **404 Not Found:** Indicates that the requested resource or endpoint does not exist on the server (for example, requesting a GitHub username that does not exist).

## jq Filter Used
Command used:

    cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

- `{ ... }`: Creates a new JSON object containing only the selected key-value pairs.
- `name:.name`: Reads the `name` field from the original JSON and assigns it to the key `name`.
- `repos:.public_repos`: Extracts the total count of public repositories and renames the key to `repos`.
- `followers:.followers`: Extracts the follower count under the key `followers`.
- `joined:.created_at`: Extracts the account creation date and renames the key to `joined`.
