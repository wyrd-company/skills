# Postplan

Read this when you publish a static page or deck to Postplan, or when someone gives you a `postplan.dev` URL to read. Postplan hosts HTML at a shareable URL. The `postplan` CLI is on the PATH. `postplan --help` and `postplan <command> --help` list its commands and flags.

## Publish

1. **Check the account and its limits** before you build a large, multi-page or scripted page: `postplan check --json`. It reports the account, the upload size limit and what the account may use. Uploads need a signed-in account: when it reports a sign-in error, ask the operator to run `postplan auth login` before you build the page. When the page will not fit, split it into linked pages rather than dropping content, or serve it from [this workspace](workspace-site.md).
2. **Write the page** as one self-contained file. Postplan blocks external scripts (`<script src>`), forms, iframes, embeds, objects, `javascript:` URLs and meta refresh. Inline scripts run in a sandbox with no storage, cookies or network access. Stylesheets, images, video and fonts may load from any `https` URL, but not from a local path: first upload media as the [`public-assets` skill](../../public-assets/SKILL.md) says, and link the URL it returns.
3. **Validate the file:** `postplan check <path>`. Fix every error, and treat each warning as something that will break for the reader. Done when it prints `Ready.`
4. **Upload from the right checkout:** `postplan upload <path> --description "<one line>" --json`. Postplan records the repository of the Git checkout containing the file, so write the file inside the repository the page is about. Read the exit status directly, without piping through `head` or `tail`.
5. **Hand over the receipt:** the `url`, and `versionUrl` when the reader needs that exact version. The page is published only when the receipt says `"ok": true`.

A folder with an `index.html` uploads as a multi-page document, with pages linked by relative paths.

## Publish a deck

Check Postplan's account limits as [Publish](#publish) describes.

1. **Build the deck locally.** Follow [Decks](decks.md) for the source and build. Set `--out` inside the checkout of the repository the deck is about, verify its `origin`, and omit `--upload`.
2. **Validate the built HTML.** Run `postplan check ./deck.html` and proceed when it prints `Ready.`
3. **Upload the checked file.** On the first upload, pass `--new` to create a draft.

   ```sh
   postplan upload ./deck.html --new --description "Delivery brief: session storage spike" --json
   ```

   On later rounds, follow [Update](#update) to update the same URL.
4. **Confirm publication.** Check that the command succeeded and the JSON receipt says `"ok": true`. Record its `url` and `draftId` with the source path.
5. **Verify repository attribution.** Run `postplan list` and check that the draft shows the expected repository. When it shows `no repo` or the wrong one, upload again from the right checkout.

## Update

Download the latest draft with `postplan download <id> --json`. Check that the receipt says `"owned": true` before editing: only the owner can update the draft, and a non-owner's suggested upload creates a separate page. When it says `"owned": false`, ask the owner to apply the change. For the upload, use the download receipt's `uploadCommand`, or pass `--draft <id> --if-version <number>` with the version you edited. Uploading the same absolute path again on the same machine can use the locally recorded draft and version. Give a page a stable custom URL with `--slug <name>` when the account allows custom URLs. Use `--new` only when the reader wants a separate page.

If the upload reports a version conflict, keep your edits, download the latest draft, compare it with the version you edited, and reconcile both sets of changes. Validate the reconciled file and upload it against the newly downloaded version. Repeat if another update wins the race. If the upload reports a temporary rate limit, wait and retry the same command with unchanged input; handle any subsequent version conflict the same way. Confirm success from the upload receipt.

## Read

When given a `postplan.dev` URL, fetch it with `curl` into a fresh file and read that. Every client gets the uploaded HTML unchanged, so a web tool that refuses the URL is a limit of that tool and says nothing about Postplan. Remove a `#fragment` but keep the path, since `/v/<n>` pins a version. If `curl` fails, report its HTTP status or network error.
