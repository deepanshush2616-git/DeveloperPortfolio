# REST API interaction

A REST API lets a client request or exchange resources with a server using HTTP. For example, I can send a GET request to GitHub and receive profile details as JSON, which I can then process using jq.

## HTTP status codes

- **200 OK:** The server successfully handled the request.
- **404 Not Found:** The requested resource could not be found.

Actual request status codes are recorded below when the API exercise is run.

## jq filter

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
```

- `name:.name` extracts the profile name.
- `repos:.public_repos` extracts the number of public repositories.
- `followers:.followers` extracts the follower count.
- `joined:.created_at` extracts the account creation timestamp.
- `jq length API/sample_posts.json` counts the posts in the returned JSON array.

## Observed Results

- JSONPlaceholder posts: 100
- GET /posts: HTTP 200 OK
- GET /posts/99999: HTTP 404 Not Found
