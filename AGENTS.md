# AGENTS.md

## Quality record

The PR quality workflow runs the same checks on pull requests. The required `Treewitness` check compares `.github/local-runs/quality` with the commit's tree, so any change to a tracked file needs a new record.

1. Commit the change, then run the checks on that clean checkout. They need `bash` 4 or later and [ShellCheck](https://www.shellcheck.net/).

   ```sh
   bash scripts/local-quality.sh
   ```

2. When they pass, write the record for the tested commit and commit it in the same pull request.

   ```sh
   treewitness --revision HEAD --output .github/local-runs/quality
   ```

Run the checks and the command again if the tree changes before the merge. Do not edit or copy the digest by hand.
