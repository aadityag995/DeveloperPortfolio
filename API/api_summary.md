# API Summary

A REST API lets one program request or update information from another program over HTTP. It uses URLs to identify resources and returns data, often as JSON, along with a status code.

## HTTP Status Codes

- `200 OK` means the request succeeded.
- `404 Not Found` means the requested resource could not be found.

## jq Filter

```jq
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}
