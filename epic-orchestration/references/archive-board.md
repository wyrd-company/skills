# Board archives

Read this when closing a finished epic or when setting up or debugging archive storage. The workspace manager sets up the storage.

The archive procedure has been run end to end.

## Archive the board

A finished epic's board goes to S3 storage, then leaves the tasks folder, so `epics/` holds only the epics that are running. The archive keeps the board exactly as it was: `kanban-md --dir` can read a copy of it again, and analysis such as ClickHouse reads it from there. Its schema belongs to whatever analyses the boards, not to the epic, so archiving stays a copy.

Copy the whole folder: the task files, `activity.jsonl` and `config.yml`, leaving out kanban-md's `.lock`. It goes to the `workspace-archives` bucket, keyed by the workspace, the project and the epic, with the profile of the same name.

```bash
export AWS_PROFILE=workspace-archives
DEST="s3://workspace-archives/$WORKSPACE/<project>/<epic>/"
CHECK=$(ledger scratch)
aws s3 sync "$BOARD" "$DEST" --exclude .lock --delete
aws s3 sync "$DEST" "$CHECK"
diff -r --exclude=.lock "$BOARD" "$CHECK"   # prints nothing when the archive matches
ledger clean "dir:$CHECK"
git rm -r "$BOARD"
git commit -m "chore: archive epic <epic>"
git push
```

`--delete` removes anything under the epic's key that is not on the board, such as a task file a retry renamed. `sync` compares only sizes and times, so read the archive back and compare it byte for byte. Remove the folder only once `diff` prints nothing. If the copy fails, leave the board where it is and escalate: the board is the epic's only full record.

## Storage setup

- The AWS CLI, with the `workspace-archives` profile for the bucket of the same name, on R2. Its `credential_process` gets the bucket's keys from OpenBao, and it sends checksums only when required, which R2 needs.
