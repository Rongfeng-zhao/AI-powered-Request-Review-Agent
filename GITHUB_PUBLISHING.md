# GitHub Upload Checklist

This project contains two kinds of content:

1. public-safe code and configuration
2. local-only runtime data and business materials

Before uploading to GitHub, make sure the following are not published:

- `backend/.venv/`
- `backend/.env`
- `backend/data/kb/*`
- `backend/data/uploads/*`
- `backend/data/index/*`
- `logs/*`

These paths are already ignored by `.gitignore`.

## Recommended workflow

1. Keep using the current working directory for local demos.
2. Run `prepare_github_package.bat`.
3. Upload the generated clean copy instead of the original working directory.

## Why the knowledge base is excluded

The knowledge-base folder may contain:
- internal policy files
- scanned documents
- contact details inside source documents
- copyrighted or non-public materials

Those files should be distributed privately, not via a public repository.
