# API Interaction Summary

## What Is a REST API?

A REST API is an interface that lets programs exchange resources over HTTP using predictable URLs and methods such as GET and POST. The server normally returns structured data such as JSON, which a client can process or display.

## HTTP Status Codes

- **200 OK:** The request succeeded and the server returned the requested resource.
- **404 Not Found:** The server was reached, but the requested resource or endpoint does not exist.

## jq Filter Used

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

The braces create a new JSON object. `name`, `repos`, `followers`, and `joined` are the output labels, while `.name`, `.public_repos`, `.followers`, and `.created_at` select the corresponding fields from GitHub's response.

