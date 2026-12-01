# Template GitHub remote contract

`iwashita-nozomu/project_template` on branch `main` is the canonical template
source. A derived repository's `origin` identifies its publication destination.

## Publish a derived repository

After local project setup, review and commit the tree. Then attach the destination repository and push the committed branch:

```bash
git remote set-url origin <destination-url>
git push -u origin main
```

The caller creates the destination repository and authenticates the push.

## Branch protection baseline

Repositories choose their own branch protection, checks, and review policy.
