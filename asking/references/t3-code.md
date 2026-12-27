# T3 Code

Read this when the page will be shown in a T3 Code thread. `html_render` puts it inline above your reply, and `html_preview` shows it to you first. The description of `html_render` lists the theme variables and the layout rules, so load it before you build. This page holds what it does not say.

## What the frame blocks

The page runs in a sandboxed frame that allows scripts and forms and little else. What it blocks fails quietly:

| In the frame | So |
|---|---|
| `navigator.clipboard.writeText()` is refused | Copy with `document.execCommand("copy")`, as [below](#copy) |
| `localStorage` and `sessionStorage` throw as soon as they are touched, and stop the script | Keep the answers in memory |
| `confirm()` returns false and `prompt()` returns null, with nothing shown | Confirm and ask in the page, and prefer undo |
| Submitting a form replaces the page and loses the answers | Use `type="button"`, or call `preventDefault()` on `submit` |
| A download link does nothing | Hand everything back as text |
| The page cannot send anything to the thread | The person copies and pastes. Say so on the button: "Copy answers" |

Ordinary `https` links work: T3 Code opens them outside the frame.

## Copy

```js
function copyAnswers(box, status) {
  box.focus();
  box.select();
  const copied = document.execCommand("copy");
  status.textContent = copied ? "Copied. Paste it into the thread." : "Press Ctrl+C or ⌘C to copy the selected text.";
}
```

`box` is the visible, read-only `<textarea>` that holds the text, and `status` is an element with `role="status"`. Call it straight from the click. When it fails, the text is already selected for the person to copy by hand.

## Height and scrolling

- **On a desktop the frame grows to the height of its content,** so the page inside it never scrolls. `position: sticky` and `position: fixed` have nothing to stick to: a toolbar at the top of a long page scrolls away with it. Keep the page short enough to take in, or repeat the progress and the copy button at the end.
- **On a phone, the page scrolls inside the height you passed.** Pass the `contentHeight` of the tallest state, not of the first one, up to the limit of 2000. A page taller than that at phone width needs steps, tabs or folded groups.
- **A change in height moves the thread under the person's hand.** Give steps and panels that swap a shared `min-height` in pixels.
- **Aim for one step, group or view to stay under about 700 pixels** on a desktop, so the whole of what is being decided is in sight. Get there by showing less at a time, not by shrinking it. A list whose items are weighed against each other, such as a ranking, stays whole: keep its rows short and fold their details instead.

## Colour

The plain status colours are for fills, bars and markers. As text on the light background, `--destructive`, `--warning`, `--success` and `--info` are too pale to read, so use the `-foreground` variant of each. `--border` is a hairline in both appearances: mark a selected or recommended choice with `--primary` or a fill, and with a shape or a word as well.

## Keys

The frame passes T3 Code's own shortcuts on to T3 Code, and Escape as well, unless the page calls `preventDefault()`. Use plain single keys: digits, letters and arrows. Leave combinations with Ctrl, ⌘ or Alt alone. Ignore keys while an input, a textarea or a select has the focus. Keys reach the page only after the person has clicked in it, so every action also has a visible control.

## Check it

`html_preview` takes a picture and returns the console, but you cannot click in it. Drive the page from a script instead. Write the steps in a second file that answers the page through its own controls and logs the text, and preview the two together:

```sh
cat page.html drive.html > check.html
```

```html
<script>
  const click = (selector) => document.querySelector(selector).click();
  const type = (selector, text) => {
    const field = document.querySelector(selector);
    field.value = text;
    field.dispatchEvent(new Event("input", { bubbles: true }));
  };
  const report = (name) => {
    const text = document.querySelector("#answers").value;
    for (let i = 0; i < text.length; i += 450) console.log(`${name} ${i}:\n${text.slice(i, i + 450)}`);
  };
  // Answer through the controls, then:
  report("mixed");
</script>
```

`html_preview` cuts each console message at 500 characters and returns only the first 20, which is why `report` logs in pieces. Check one long text in each preview.

The preview is a page of its own, not the sandboxed frame, and the two differ in both directions. Storage works in the preview and fails in the thread. Copying fails in the preview, where no person has clicked, and works in the thread. So a clean preview does not show that a blocked feature is safe, and the copy fallback appearing there is not a fault.

Preview the first state and the fullest one, at the default width and at 360, and once in each `appearance`. Render `page.html`, never `check.html`.
