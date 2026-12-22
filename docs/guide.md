# Using Lusca

Everything Lusca does, page by page. For what it is and how to install it, see the [README](../README.md).

## What the Review page compares

The Review page can compare two things:

- **Uncommitted changes**: `HEAD` against the working tree.
- **Branch changes**: your branch's commits against a base branch such as `origin/develop`, the same way a GitHub pull request diff does. This is useful when a PR has too many images to review on GitHub.com.

LFS pointers are resolved from the local LFS object store. Reviewing never modifies the checkout; only staging, committing and the branch commands do. Marking a file reviewed doesn't stage it; while the Review page shows uncommitted changes, **Stage N reviewed files** stages the ones you've reviewed, ready for the Commit page. To review only images, click the image button above the list or press `I` (`⌘⇧I`); the sidebar then notes how many other changes are hidden. Lusca remembers the choice.

## Opening a repository

The optional path is opened as soon as the app starts, so `.` opens the current project and a relative or absolute path opens that folder. With no path, Lusca reopens the last repository you opened; choose **Open Repository…** (`⌘O`) to switch projects.

**Clone Repository…** (`⌘⇧O`), in the File menu, the repository menu and the welcome screen, asks for a URL and clones into a folder named after the repository, beside the open one unless you choose another. The clone can be cancelled, leaves nothing behind if it fails, and opens when it's done. **New Repository…** (`⌘N`) makes a folder with an empty repository on `main` (or your `init.defaultBranch`), and won't make one inside another repository.

## Pull requests and checks

On GitHub.com repositories, a control beside the current branch shows its pull request and CI
status. It uses your optional [GitHub CLI](https://cli.github.com/) installation and signed-in
account. Without it, the control stays muted rather than warning; open it for setup
instructions, then choose **Check again**. Normal Git operations work without it.

Open the control to see the PR's draft, open, merged or closed state, individual checks, and the
commit they cover. Green check circles mean passed, amber clocks mean running, red crosses mean
failed, and muted icons distinguish skipped, cancelled and unknown results. Checks also appear
before a PR exists. When the results are for an older commit than your local HEAD, the control
says so (for example **Passed on older commit**) and only a failure keeps its colour. No checks and
unavailable checks are never shown as passed. Results refresh after branch/ref changes, on
returning to the app, and every 30 seconds while checks run or the popover is open in the active
window; the previous result stays dimmed until the new one arrives. **Check again** refreshes
everything immediately, including your account.

Choose **Create pull request** in the popover to review the repository, account, source branch,
destination branch, title and description. The destination is picked from the remote's branches,
searchable by name. As on GitHub, a branch with one commit starts with that commit's subject and
body, and one with several starts with the branch's name and a list of its commits; a local PR
template replaces that description. **Create as draft** starts selected. If committed changes need publishing, the action
says **Push and create pull request**. It pushes the reviewed commit without force; uncommitted
changes stay local. You can stop the request. After a failed or uncertain submission, your draft
stays in the dialog, and retrying first checks for an existing PR to avoid duplicates.

This first version targets the branch's tracking remote, otherwise `origin` or the only remote,
and creates PRs within that repository. If the repository has been renamed or moved on GitHub,
Lusca uses its new name and the popover offers **Update remote** to point the remote at it. GitHub Enterprise and cross-repository fork PRs are not
yet supported. Notes and suggestions remain private and can still be copied as Markdown;
publishing a review is a separate future feature.

## Reviewing images

The rail on the left names each page. **Review** (`⌘1`) is for looking through changes, such as uncommitted ones, a branch's or a commit's, and marking them reviewed; **Commit** (`⌘2`) lists the same uncommitted files to stage and commit them. The two lists look alike but `Space` does different things on each: it marks files reviewed on Review, and stages them on Commit. A conflicted file on Review says so, and **Resolve on Commit Page** opens it on the Commit page, which resolves it.

The sidebar lays the changed files out like the project, in folders you can expand and collapse; a folder that only holds another folder is shown joined with it, such as `src/app`. Each folder shows how many of its files you've reviewed, and a check once they all are. `←` collapses the selected file's folder and `→` opens it again, and `↑`/`↓` skip collapsed folders. Sorting by **Most changed** lists the files flat instead, in order of change. To list changed files without folders everywhere, set **Settings → Appearance → Changed files** to **Flat**: Review, Commit, History and Branches then show one list in path order, each file's folder beside its name. Browsing a branch's code keeps its folders. Drag the sidebar's right edge to make it wider or narrower, as you can every page's list; Lusca remembers each width.

Select a changed image to compare it, or any other file to see its line diff. Review marks work for every file, and the pixel measurements, threshold, and **Most changed** sort apply to images. The header shows its change status, whether the path is tracked by Git LFS, and a pixel summary — including **Identical pixels** when a file was only re-encoded. Dimensions and file sizes for each side are shown above the image.

| View | Shortcut | What it shows |
| --- | --- | --- |
| Side by side | `1` / `⌥⌘1` | Both snapshots at a shared scale |
| Swipe | `2` / `⌥⌘2` | Drag or click to move the divider between before and after |
| Onion skin | `3` / `⌥⌘3` | The after image blended over the before image |
| Difference | `4` / `⌥⌘4` | Changed pixels highlighted over a dimmed copy, with a count and the changed region outlined. **Ignore changes under** 1%, 5% or 10% leaves out pixels whose colour barely moved, such as JPEG recompression noise |

Lusca watches the repository and keeps up by itself: files saved in an editor, and commits, checkouts or `git add` run in a terminal, show up within a moment. Files Git ignores, such as build output, don't cause a rescan. On a single save, Lusca re-measures only the files that changed.

To act on several files at once, `⌘A` chooses every file listed, even those in collapsed folders, `⌘`-click adds or takes away one, and `⇧`-click takes the run from the selected file to the one clicked; a plain click, `↑`/`↓`, a click in the empty space below the list, or `Esc` goes back to one. A folder whose files are all chosen is highlighted too. `Space` marks the files chosen reviewed, or not reviewed when they all are already. Right-click one of the files chosen, or a folder highlighted with them, to copy their paths or, while you're looking at uncommitted changes, **Stage N Files**, **Set Aside N Files** or **Discard Changes to N Files…** (`⌘⌫`). A single file's right-click menu has **Stage**, **Set Aside** and **Discard Changes…** too. Discarding asks first, and keeps recovery copies as the Commit page's discards do. The Commit page chooses files the same way.

### Setting files aside

Some changes you don't want to deal with for now, such as the files a new Xcode rewrites. Right-click a file or a folder in the tree, on the Review or Commit page, and choose **Set Aside** (or **Set Aside Folder**). The files stay listed, dimmed, but they're left out of everything else: they need no review and aren't counted in review progress, `N` skips them, and `⌘A`, `Space`, the Commit page's checkboxes, **Stage N reviewed files** and discarding all pass them by. Anything already staged in them is unstaged, so a commit can't take them along. A folder set aside covers files that change in it later too.

A row under the list says how many files are set aside, and **Bring Back All** makes them all actionable again; right-click one to **Bring Back** just it, or the folder it was set aside with. What's set aside is kept for each repository, in its Git folder (`.git/narwhal/set-aside`), so it lasts until you bring it back but is never committed or shared. To leave something out for good, ignore it instead.

Folder headings dim when all their listed files are set aside, including nested folders and headings in **Most changed** order. The selected file keeps its highlight and shows **Set aside** instead. Above its preview, a notice explains why its actions are unavailable, with **Bring Back** beside it. When a folder sets it aside, the notice names that folder and offers **Bring Back Folder**, which brings back everything set aside with it. Its hunk staging, discarding and conflict-resolution buttons are disabled too. If a set-aside file is still staged, or is staged outside Lusca, committing stops until you bring it back or unstage it.

Other shortcuts: `↑`/`↓` (or `j`/`k`, or `⌥↑`/`⌥↓` from anywhere) move between images, `⌘F` filters the list, `⌘R` rescans the repository, and `⌘O` opens another repository. Click the repository's name at the top left to switch to one you've opened recently; the checked-out branch beside it opens the Branches page. Press `?` (`⌘/`), or click **Shortcuts** at the bottom of the sidebar, to see them all. Hovering over a button shows its shortcut. Single-key shortcuts are ignored while you're typing in a text field.

On Linux, press `Ctrl` wherever this guide says `⌘`. A few shortcuts that would clash there use other keys: `Alt-F` flags an image (`⌃F` on a Mac), `F9` shows or hides the list, `F11` goes full screen, and `Alt-←`/`Alt-→` step through an image's versions. The shortcuts sheet always shows the keys for your system.

To change a shortcut, press `?` (`⌘/`) for the shortcuts sheet, click the shortcut, and press the new keys; `Esc` cancels. The new keys replace the action's others, and the arrow beside a changed shortcut gives it Lusca's back. Changes are kept in `keymap.toml`, beside the settings file, which **Settings › Advanced › Keyboard shortcuts** opens. The file lists every action with its keys, commented out, and you can edit it by hand too, to give an action several keys for instance. Uncomment a line and change its keys, or add one, and Lusca picks it up when you come back to it:

```toml
push = "mod-u"                  # replaces ⌘P
loupe = ["l", "mod-l"]          # several keys
sort-order = []                 # no shortcut at all
```

`mod` is `⌘` on a Mac and `Ctrl` on Linux, so one file works on both; `cmd` means the same. The other modifiers are `ctrl`, `alt`, `shift` and `super`. An action's keys replace Lusca's, and work where Lusca's did: a key on its own, or with `shift`, works outside text fields, and a page's action, such as `stage`, works on its page. A key you give one action is taken from any other that had it. Anything Lusca can't use is listed under the file in Settings, and that line's action keeps its usual keys meanwhile. **Reset…** puts the file in the Trash, which gives every shortcut back.

### Zoom, pan, and the loupe

Images open fitted to the window. Press `0` (`⌘0`) to switch between fit and actual size (one image pixel per screen pixel), and `+`/`-` (`⌘=`/`⌘-`) to step the zoom. You can also hold `⌘` and scroll to zoom around the pointer. When zoomed in, scroll or drag to pan. All views share the same zoom and position, so switching views keeps your place. At high zoom, pixels are drawn as sharp squares with a grid.

Press `L` (`⌘L`) to turn on the pixel loupe. It magnifies the pixels under the pointer and shows their coordinates, the before and after colours as hex values, and whether they differ.

### Timeline

To see how an image changed over time, press `T` (`⌘T`) or click **Timeline** beside **Loupe**. A strip opens under the image with a dot for every version of it, oldest on the left: each commit that changed it, followed back through renames, and your uncommitted copy at the end when it has one. A commit that left the image as it was, such as a rename or a merge of a change already listed, isn't a version of its own. The version shown is selected, and compared with the one before it, so the views, zoom and loupe show exactly what that commit changed.

Above each dot, a bar shows how much of the image that version changed, measured in the background: **new** for the first version, **same** when only the file changed and not its pixels, and a tall amber bar when the image was resized. Below it are the version's number and age. Click a dot, or press `[` and `]` (`⌥⌘←` and `⌥⌘→`), to step along. Hover over a dot to see its commit message; the selected version's message, author, date and commit ID are under the strip.

**Pin** (`P`, `⌥⌘P`) fixes the selected version on one side and moves to the newest, so you can see how far the image has come since then; step to any other version to compare it with the pinned one instead. **Unpin** goes back to comparing each version with the one before it.

The timeline stays open as you move between images until you close it, and works on every page that compares images. A version whose LFS object isn't downloaded shows **Fetch from remote** as usual, and its bar shows a cloud until it's fetched.

### Triage

In the background, Lusca measures how much of each image changed and shows the percentage in the sidebar. Images that were only re-encoded are shown as **Identical**. Press `S` (`⌘⇧S`) to sort the list by **Most changed**: resized images come first, then the largest pixel changes, and identical images go to the bottom.

To hide changes you don't care about, click the filter button to the right of the filter field and choose a minimum change: any pixel change (hides identical re-encodes), or a percentage of pixels. To use your own percentage, type it into **Custom** and press Return. It's saved as a preset, and you can remove presets with the × that appears on hover. Hidden images are counted below the list; press `H` (`⌘⇧H`) or click **Show** to list them anyway, dimmed. Resized, new, deleted, and unmeasurable images are always listed. Review progress counts only images at or above the threshold.

Press `Space` (`⌘↩`) to mark the current image as reviewed and move to the next unreviewed one, and `N`/`Shift-N` (`⌘]`/`⌘[`) to jump between unreviewed images. The sidebar shows how many images you've reviewed. If a reviewed image changes on disk, it's flagged **Changed since review**. Review marks last until you open another repository.

An image bigger than 256 MB, or than 64 megapixels, is marked **Too large** and isn't read or decoded, so one huge file can't use up the memory. Added and deleted images show the missing side. When an LFS object isn't available locally, **Fetch from remote** downloads it into Git's LFS store without changing your checkout. **Cancel**, under it while it runs, stops the download.

## Comparing any two images

The **Compare** page (`⌘6`, near the bottom of the rail) compares two image files from anywhere on your Mac, with or without a repository open. It takes PNG, JPEG, GIF and WebP images. To open some:

- Drop one or two images onto the window, on any page.
- Choose **File → Compare Images…** (`⌥⌘I`), or **Compare Images…** on the welcome screen.
- In the Finder, right-click images and choose **Open With → Lusca**.
- Run `lusca before.png after.png`.

The first image is the before side and the second is the after side; with more than two, Lusca compares the first two and says so. An image opened on its own fills the empty side, or replaces the after side when both are taken. Side by side, dropping an image on one half replaces that side, as **Replace…** beside its name does. The arrows button swaps the two (`X` / `⌥⌘X`), and **Clear** closes both.

The views, zoom and loupe work as they do on the Review page. When the images are different sizes, **Scale to Match**, beside **Loupe**, enlarges the smaller one to the size of the other, so a 1× and a 2× export line up. It's on to begin with; turn it off to see each at its own size. The sizes shown above the images are always their own. Enlarging softens an image, so in the Difference view, **Ignore changes under** 5% or 10% leaves out most of the noise around edges. Images in a repository are never scaled, as a change of size is something to review.

Lusca reads the files again when you come back to the window or press `⌘R`, so you can export an image again and see it straight away.

## Looking through Xcode test results

On macOS, Lusca opens the `.xcresult` bundle Xcode writes for each test run, with or without a repository open. The **Tests** page (`⌘7`) lists the tests that failed and shows what each one left behind. To open a bundle:

- Drop it onto the window, on any page.
- Choose **File → Open Test Results…** (`⌥⌘R`), **Open Test Results…** on the welcome screen, or the same action in the command palette.
- In the Finder, right-click it and choose **Open With → Lusca**.
- Run `lusca path/to/Tests.xcresult`.

This needs Xcode 16 or later. The tool that reads a bundle comes with Xcode and not with Apple's Command Line Tools alone. If you have Xcode and Lusca still asks for it, choose it under **Xcode › Settings › Locations › Command Line Tools**.

The list starts with the run's summary: how many tests failed and passed, the device, and when it finished. Under it is every failed test, grouped by suite; hover over one for why it failed. `↑`/`↓` move through them. Selecting one shows all its messages, with the file and line of each, and the button beside its name copies them. Its attachments are in a strip below, snapshots first, and `←`/`→` move between them:

- **Snapshots.** The reference is the before side and the failure is the after side, with the same views, zoom, loupe and **Scale to Match** as the [Compare page](#comparing-any-two-images). Lusca recognises the names [swift-snapshot-testing](https://github.com/pointfreeco/swift-snapshot-testing) and [iOSSnapshotTestCase](https://github.com/uber/ios-snapshot-test-case) give their images. A test with several snapshots has one comparison for each, and snapshots from different devices, configurations, arguments or repeated runs are never mixed. The difference image the library made is left out when there's a pair, as the **Difference** view shows the same thing.
- **Other images**, such as screenshots, on their own. So is a reference or failure with no partner.
- **Text**, such as logs, up to 4 MB, with line numbers. **Copy** takes all of it.
- **Videos** and other files, with **Show in Finder** and a button that opens them in their default app.

### Accepting a new snapshot

When a snapshot changed on purpose, open the repository the tests are from and press `A` (`⌥⌘A`), or click **Accept** over the images. Lusca replaces the reference in your repository with the failure image. It isn't staged: it shows up on the Review and Commit pages like any other change. Ticks mark what you've accepted, and **Undo** puts the old reference back.

The tests can have run anywhere, such as in CI. Lusca takes the reference's path from the failure message and looks for a file in your repository whose path ends the same way. It only replaces a file that's exactly the image the test compared with. When it isn't, as when you have another branch checked out, the bar over the images says so and nothing is changed. A copy of each replaced reference is kept for a while under **File Recovery**.

This works with swift-snapshot-testing, whose messages name the file. iOSSnapshotTestCase's don't, so its snapshots can be compared but not accepted, and neither can a snapshot recorded for the first time, as there's nothing to replace.

### Reading a bundle again

`⌘R` reads the bundle again, for when another run has replaced it. **File → Close Test Results**, or the cross beside its name, closes it.

Attachments are copied out of the bundle one test at a time, as you select them, into a temporary folder that's removed when you close the bundle or quit. Lusca doesn't change the results, but Apple's tool adds an index to a bundle the first time anything reads it, so a bundle in a folder you can't write to may not open. A bundle from a run that was stopped early is often incomplete, and Lusca says so.

## Reviewing a branch like a pull request

Choose **Branch changes** from the picker in the toolbar, or start Lusca with a base branch:

```sh
lusca . --base origin/develop
```

Lusca finds where your branch left the base (the merge base) and lists the images changed by your commits since then, which is what GitHub shows for a PR. Changes that landed on the base afterwards aren't listed, and neither are uncommitted edits. The toolbar shows the branch, the base, and how many commits it has. Each repository remembers the base picked in it. One without a base of its own uses the `base` in the config, and when that doesn't exist there it's compared with its own default branch instead (`origin/HEAD`, then `origin/main`, `origin/master`, `main` or `master`, other than the branch you're on), and one with none of those shows its uncommitted changes. To change the base, pick one from the list in the picker. It suggests the likely bases (`origin/main`, `origin/develop`, release branches) first, then lists every local and remote branch, and typing filters it. A tag or commit works too: type it, and once Git recognises it, it's offered as well.

Lusca fetches in the background, and the fetch button (the circling arrows) in the title bar does it straight away, so `origin/develop` stays up to date. Images from the base side often aren't in your local LFS store yet. The sidebar counts them, and **Fetch** downloads them with `git lfs fetch`. That only fills Git's LFS store and never touches your checkout. It reaches the remote as a fetch does, asking in the window for what Git or SSH need and giving up on a stalled connection, and **Cancel** stops it. Quitting, or opening another repository, stops it too.

`--working` starts Lusca on uncommitted changes. With neither option, Lusca uses the comparison you last chose.

## Focus mode

To give the whole window to the file you're looking at, click the maximise button at the right of the viewer's header or press `F` (`⌘⇧F`). The rail, the lists, and the commit details are hidden, and `F` or `Esc` brings them back. The keys keep working while they're hidden: `↑`/`↓` move to the next file, and `Space` marks it reviewed. For even more room, `⌃⌘F` (or the window's green button) makes the window full screen.

## Committing

The Commit page (`⌘2`) lists every uncommitted change, not just images. Tick a file, or select it and press `Space`, to stage it; untick it to unstage it. Choose several files as on the Review page (`⌘A`, `⌘`-click or `⇧`-click) and `Space` stages them all, or unstages them when they're all staged already; `⌘⌫` discards them. The checkbox at the top stages or unstages everything, and each folder's checkbox stages or unstages what's inside it. Files are listed in the same folder tree as the Review page, and `←`/`→` collapse and expand folders here too. A file with only some of its changes staged is marked **Partly staged**, and ticking it stages the rest. Selecting an image compares `HEAD` with the working tree, as the Review page does, and selecting any other file shows its line diff. With nothing to commit, the page says how the branch stands with its remote, with **Push**, **Pull** or **Publish** when there's something to do, or **Branches** when its upstream has been deleted from the remote, as after a pull request is merged. Below that is the last commit in full, with its description and any other branches or tags on it, which opens History when clicked.

To commit only part of a file, stage it a hunk at a time. A modified text file's diff is split into **Staged** and **Unstaged** changes, and each hunk has a **Stage** or **Unstage** button. Lusca applies the hunk to the index exactly as `git diff` wrote it, as `git add -p` does, so line endings and Git filters are kept. New, deleted, renamed, binary and LFS files are staged whole with their checkbox.

To stage single lines, click a changed line's numbers to choose it, and `⇧`-click to choose a run. The hunk's buttons then act on just those lines, such as **Stage 2 lines**. As with `git add -p`, a removed line you leave out stays as it was, and an added line you leave out isn't added. This works in both layouts.

To discard changes, select a file and click the Trash button on its row, or press `⌫` (or `⌘⌫`): the file goes back to its committed state, including anything staged. An unstaged hunk has its own **Discard** button beside **Stage**, which removes just that change, or only the lines chosen. Lusca asks first and retains recovery copies before changing the checkout. A file that was never committed is removed from the checkout with a recovery copy retained. Conflicted files and submodules cannot use ordinary file discard.

Write a summary, and a description if you want one, then click **Commit** or press `⌘↩`. Git's author identity appears beside the summary and in the description footer.

Emoji shortcodes such as `:lemon:` show as emoji (🍋) wherever Lusca shows a commit message, branch, tag, stash or pull request, as GitHub does. The message itself keeps what was typed, so copying it or amending it gives back the shortcode.

Typing a shortcode in a commit message, pull request, note or stash name offers matching emoji once two letters follow the colon: `:lem` offers 🍋 `:lemon:`. `↑` and `↓` move through them, `Return` or `Tab` writes the highlighted one, and `Esc` puts the list away. Typing a whole shortcode, closing colon and all, writes its emoji straight away. To keep shortcodes in what you write instead, choose `:lemon:` for **Emoji** under Settings › Git.

To credit people you worked with, click **Co-authors** in the description footer. The picker opens above it, showing recent collaborators with their names and emails. Type to search everyone who has authored or co-authored a commit in the repository, then use the arrow keys and `Return`, or click someone. The picker closes and they appear as a removable chip inside the composer; hover a chip to see the full name and email. Click its × or press `Backspace` in the empty search field to take them off. **Add someone else** offers separate Name and Email fields, with errors shown beside them. Pasting `Name <email>` or a comma-separated list into the search field still works. `Esc`, the close button, or clicking outside dismisses the picker and clears the unfinished search.

To change the last commit, tick **Amend last commit** under the message. Its message, description and co-authors fill the box, and the button amends instead: anything staged is added to that commit, or with nothing staged only the message changes. Untick it to get back what you were writing. If the commit is already pushed, a warning says amending rewrites it and the branch will need a force push.

Right after committing, the line above the message reads **Committed just now** with **Undo**. Undo takes the commit back, leaving its changes staged and its message in the box to edit and commit again. It's offered only while that's safe: the commit isn't pushed, isn't a merge, and isn't the repository's first.

Each selection becomes a `Co-authored-by:` line that GitHub shows on the commit, and the chips stay chosen for your next commit. Lusca commits what's staged with `git commit`, so your hooks and signing settings apply. If the commit fails, Git's message is shown at the top of the window.

### File recovery

Every discard keeps a checkpoint under the checkout's Git folder, in `narwhal/recovery/discard-…`. Applying a suggested change uses the same guarded transaction and keeps a checkpoint too, without changing what is staged. A conflicting save is never overwritten; recovery copies are retained if publication stops. Suggestions run in the background. For a normal clone this is `.git/narwhal/recovery` (the folder keeps the name it had before the app was renamed, so earlier checkpoints are still found); linked worktrees use their own administrative Git folder. These copies are private to the clone and are not committed. On macOS, Lusca also makes convenience Trash copies when the Trash accepts them. Trash failures do not remove the checkpoint.

Finished checkpoints are removed after 14 days, or oldest first once together they take more than 1 GiB. A checkpoint is finished when its discard completed, or stopped before moving any file. The checkpoint from the latest discard is always kept. A checkpoint whose discard stopped part way is never removed automatically.

Lusca prepares replacements away from the live checkout and holds Git's index lock until the operation finishes. A save arriving at a file's path after capture is left alone; restoration stops instead of overwriting it. A stopped operation can leave some files restored and others in recovery, so its notice gives the checkpoint path. Lusca never automatically clears another process's Git lock.

**File ▸ File Recovery…** (also in the command palette) lists every checkpoint, newest first: what became of its discard, when, its files and how much space it takes. From there you can:

- put back files that are missing from the working tree (nothing already there is replaced);
- show the checkpoint's folder;
- mark a stopped discard reviewed;
- delete a checkpoint, after confirming.

While a discard that stopped part way hasn't been reviewed, a banner on every page says so, with a **Review…** button that opens the list. A discard that never recorded an end may still be running in another window, so it must be marked reviewed before it can be deleted.

Each checkpoint includes `manifest.json`, the original `index.before` when an index existed, and numbered folders under `files/`. The manifest maps those numbers to repository paths. `working` is the version copied before preparation; `captured`, when present, is the actual file moved aside, including writes through an editor's already-open handle. `staged` is the raw Git index blob, which may have normalized line endings or contain an LFS pointer; `staged-lfs` retains the corresponding local LFS media. `replacement` keeps the prepared version. Split-index backing files are retained too.

Once a discard completes, its checkpoint keeps only what undoing it needs. It drops the prepared files and `replacement` copies, whose content is now in the checkout, and the private `index.after`. Where `captured` exists and matched it, `working` goes too. When the index wasn't changed, as for a hunk discard, `index.before` is dropped as well.

For manual recovery, preserve the checkpoint and copy the desired version to a separate folder first, using the manifest to find its original filename. Check for other running Git operations before clearing an `index.lock` left by an interrupted process. Do not blindly replace the current index with `index.before`, because later staging may differ. The library's `recovery::restore_missing_files` helper restores only absent paths at the recorded HEAD and retains the checkpoint; it never replaces existing working files or the index.

Unsupported no-overwrite operations, cross-filesystem moves, unavailable staged LFS media, and preparation/copy errors stop the operation rather than fall back to replacing live files. The backend safety regressions passed on macOS and native Linux; Windows runtime, complete Linux/Windows application acceptance, and hardware power-loss behavior remain unverified.

## Browsing history

Click the History icon in the rail on the left, or press `⌘3`, to browse the repository's commit graph. The picker in the toolbar chooses what's listed: **All branches** includes local and remote branches, tags, and a detached HEAD; **Current branch** follows only HEAD's ancestry, including merged work. When every branch and tag is already part of the current branch's history, the two list the same commits, so the other choice is unavailable. Stashes stay on the Branches page. Commits are ordered by ancestry, newest toward the top, so a parent always follows its children even when timestamps disagree.

Beside the commits, the graph draws each branch as a coloured lane. The checked-out branch keeps the leftmost lane in the accent colour, so the main line of history runs straight down while other branches fork off and merge back in through small rounded bends. A ring marks HEAD and merge commits are drawn hollow. Branch labels are outlined in their lane's colour, so you can tell which line is which; tags stay grey. The selected commit's ancestry is drawn at full strength and everything else dimmed. Click **Graph** above the list to hide or show it; Lusca remembers the choice and the branch picker. Both keep the same selection and keyboard shortcuts. Older commits load as you scroll, without rearranging the lanes already drawn, and a very wide graph scrolls sideways.

To find a commit, type in the search field above the list, or press `⌘F`. It matches messages, author names and emails, and the start of a commit ID, ignoring case and taking what you type literally; text with a `/` or `.` in it also finds the commits that touched a file whose path contains it, such as `logo.png` or `src/app`. The list shows only the matches, in history order and without the graph, and the header counts them. `Esc` clears the search.

To see every commit that changed one file, right-click it in any file list (on the Review, Commit or History page, or a commit or stash on the Branches page) and choose **Show File History**. History then lists only that file's commits, following it back through renames, under a **History of ‹path›** bar whose × shows every commit again. Selecting one of its commits selects the file among that commit's changes, and the search field narrows the file's commits further.

That right-click menu also has **Open**, **Reveal in Finder** and **Copy Path**. For an untracked file, it has **Ignore This File** and **Ignore All .png Files** (or whatever the file's extension is), which add the file to `.gitignore`.

Selecting a commit shows its message, author, date, parents, and the files it changed in a folder tree, with the first changed image compared with the parent commit. Click another file to compare it: images get the comparison views, and text files a line diff with the changed lines and three lines around each. The unchanged lines in between, and before and after, are folded into **Show 23 hidden lines** rows: click one to show them, all at once up to 40, or 20 at a time from the side nearest the change. Where a line was edited rather than replaced, the words that changed are marked in a stronger shade, so `let width = 10;` → `let height = 10;` picks out just `width` and `height`; a line rewritten more than halfway is left marked whole. To see the old and new versions in two columns, click **Side by side** above a line diff or press `U` (`⌘⇧U`); Lusca remembers the layout. Click **Blame** beside the layout to see the whole file instead, each line beside the commit that last changed it: its short ID, author and age head each run of lines from one commit, its summary shows on hover, and lines you haven't committed yet say **Uncommitted**. Blame shows the version on screen: the working tree's on the Review and Commit pages, a commit's in History. Click a commit there to review its change to the file on the Review page. Blame stays on from file to file until you click it again. Line diffs are syntax-highlighted for Rust, Swift, Kotlin, JavaScript, TypeScript, JSON, TOML, YAML, Markdown, HTML, CSS, Python, Go, shell, Ruby, Java, C, C++, C#, and SQL. The comparison views, zoom, and loupe work as they do on the Review page.

To review a commit's images with review marks and change measurements, click **Review images**, double-click the commit or an image, or press `Return` (`⌘↓`). This opens the commit on the Review page. `⌘1` goes back to Review, where the picker in the toolbar switches back to uncommitted or branch changes.

Right-click a commit, here or in a branch's commits on the Branches page, for what you can do with it:

- **Copy Commit ID** and **Copy Message**.
- **Save as Patch…** saves the commit as a `.patch` file, with its message and author, as `git format-patch` does. Merge commits can't be saved this way.
- **New Branch from Here…** asks for a name and makes a branch starting at that commit.
- **New Tag…** makes a lightweight tag on it. Names are tidied as for branches, and a name that's already taken can't be used.
- **Check Out This Commit** leaves `HEAD` detached there, and offers to stash or discard any changes in the way.
- **Cherry-pick onto ‹branch›** copies a commit from elsewhere onto the checked-out branch.
- **Revert…** adds a commit that undoes one the checked-out branch has, after asking.
- **Reset ‹branch› to Here…** moves the checked-out branch back to an earlier commit on it, after saying how many commits leave it and warning if any are pushed. Their changes stay in your working tree, unstaged.

What doesn't apply is greyed out: a commit the branch already has can't be cherry-picked, and only the branch's own commits can be reverted or reset to. Merge commits can't be cherry-picked or reverted here. A cherry-pick or revert that would stop for conflicts is taken back straight away, leaving everything as it was, and says so.

To start on a single commit, pass any revision Git understands:

```sh
lusca . --commit HEAD~1
```

For a merge commit, Lusca compares against the first parent, which is the change the merge brought in. Reviewing a commit doesn't change the comparison Lusca remembers.

## Branches

Click the Branches icon in the rail, or press `⌘4`, to list the local branches, then the remote ones, each most recently committed to first. The checked-out branch has a tick, and `↑2 ↓1` beside a branch counts the commits it has to push to its upstream and to pull from it. Type in the filter field (`⌘F`) to narrow the list.

The list has a section each for **Bookmarks**, **Local** and **Remote** branches, **Stashes** and **Tags**. Click a section's title to collapse it to that one row, or to open it again; Lusca remembers which are collapsed. While the filter has text in it, every section shows what matches. Hover over a branch to see its whole name when it's cut short.

To keep a branch at hand, bookmark it: right-click it and choose **Bookmark**, or click the bookmark beside its name at the top. Bookmarked branches, local or remote, are listed again under **Bookmarks**, first, and have a bookmark beside them in their own section. Bookmarks are kept for each repository, and follow a branch you rename here.

Selecting a branch shows its upstream, its latest commit, and how it compares with the checked-out branch. Its commits are listed below: the ones the checked-out branch doesn't have yet, or its latest when there are none. Click a commit to open it in place of the list, with its files and diffs as the History page shows them. `↑`/`↓` step through the branch's commits, **Open in Review** reviews the open one on the Review page, and the back arrow or `Esc` returns to the list, with the commit you had open marked.

To read a branch's code without checking it out, choose **Files** beside its name (or **Browse Files** from its right-click menu); **Commits** goes back. Every file on the branch is listed in folders, as they'd be checked out, and the selected one is shown whole, with line numbers and syntax colours, or as an image. This works for remote branches too, and leaves your checkout and uncommitted changes alone. Type in **Filter files** to find a file by its path, and press `Return` to open the first match; `↑`/`↓` move through the files. Drag across the code to select it, as in the line diff (double-click selects a word, triple-click a line, and `⇧`-click extends the selection), then copy it with `⌘C` or by right-clicking; **Copy** at the top copies the whole file. The tab and the file stay as they were when you select another branch, or go to another page and come back, so you can read one file on each branch in turn.

The selected branch's commands are at the top right, and right-clicking any branch in the list offers them for that branch: Switch, Merge, Rename, Delete and Copy Branch Name. Merge is offered once the branch is selected, as it first works out what would come in.

- **Copy the name** with the copy button beside it, `⌘C` in the list, or by right-clicking a branch and choosing **Copy Branch Name**.
- **Switch to Branch** (`Return`, or double-click the branch) checks it out. A remote branch is checked out as a local branch tracking it, made the first time.
- **New branch** (`⌘⇧N`) makes a branch from the selected one and checks it out. Names are checked as you type: spaces become hyphens and characters Git doesn't allow are left out, so `fix the login` is created as `fix-the-login`, and a name that's already taken can't be used.
- **Rename** (the pencil) renames a local branch.
- **Delete** (the bin, `⌫` or `⌘⌫`) deletes a local branch after asking, and warns when it has commits the checked-out branch doesn't.
- **Merge into ‹current›** merges the selected branch into the checked-out one. It first says how many commits will come in and whether Git expects conflicts, and in which files. A clean merge is committed straight away with Git's message, or fast-forwards when it can.

If a merge (or a pull) stops for conflicts, a bar across the top of every page names the merge and counts the files still conflicting. Resolve each one in your editor and stage it on the Commit page, or pick a side's version whole, then commit; the summary starts as Git's merge message, and the commit button waits until no conflicts are left. **Abort merge…** puts the branch and working tree back as they were before the merge, after asking.

Selecting a conflicted file on the Commit page shows a bar above it that says how the two sides conflict, such as "main and feature both changed this file", with **Keep main** and **Take feature**. Each side is named by the branch or commit it comes from, because Git's "ours" and "theirs" swap during a rebase: rebasing `feature` onto `main` offers **Keep main** and **Take feature** too. Keep or Take replaces the file with that side's version and stages it; where that side deleted the file, the file is deleted. Choose several files (`⌘A`, `⌘`-click or `⇧`-click) to resolve them all with one side, or right-click a file for the same commands. A conflicted text file is shown by its conflicts instead of as a diff: each one Git wrote into it has a header naming the two sides, with the checked-out side's lines under it in one colour and the incoming side's in another, opposite each other in Side by side. When Git also wrote where both sides started, as `merge.conflictStyle` `diff3` and `zdiff3` do, those lines follow under **Base**, faintly tinted, so you can see what each side changed; no resolution keeps them. **Keep ‹branch›**, **Take ‹branch›**, **Both** and **Both, ‹branch› first** resolve that one conflict in the file, leaving the others. Once no markers are left, the bar says so and **Mark Resolved** stages the file as it is. A resolution is only written while the file is still as shown, so an edit saved in your editor meanwhile is never overwritten. A conflicted image is compared from one side to the other, and the picker in the bar compares the base with either side instead, so you can see what each side changed. **Start Over…** brings back the conflicts Git left, throwing the resolution away, even for a file already resolved and staged; under the commit box, **Start over with N resolved files…** does it for every file resolved since the operation stopped, including any no longer listed because they ended up as they were. Every one of these keeps a recovery copy of each file first, in File Recovery. Staging a conflicted file marks it resolved, so `Space` and the checkboxes stage one only once no conflict markers are left in it, and leave the others with a notice; an image, or a file a side deleted, is resolved with Keep or Take instead. Unticking a file resolved since the operation stopped brings its conflict back and leaves the file as it is, rather than taking it back to `HEAD`.

Switching keeps your uncommitted changes when Git can carry them over. When they'd be overwritten, Lusca asks what to do with them first. **Stash** puts them aside under a name saying why, such as “Before switching to clash”, and then switches. **Discard** throws them away and switches, keeping recovery copies in File Recovery, as other discards do. Conflicted files and submodules aren't discarded, so if one of them is what's in the way, the switch still fails. Merging, pulling, updating, starting a branch and checking out a commit ask the same.

When `HEAD` is detached, the title bar says so in amber where it would name the branch: **Detached at v0.1**, or the short commit ID when no tag points there. Click it to open the Branches page and switch back.

### Tags

Tags are listed under **TAGS** on the Branches page, newest first, and the filter finds them too. Selecting one shows an annotated tag's message, and clicking it reviews its commit. Its right-click menu copies the name, checks it out, pushes it to `origin` (or the only remote), and deletes it from this repository. Make a tag from a commit's right-click menu, with **New Tag…**.

### Stashes

To put uncommitted work aside, click the stash button (the archive icon) above the Commit page's file list, or press `⌥⌘S` from anywhere, and give the stash a name so you'll know it later; leave the name empty and Git describes it. Every change is stashed, untracked files included, and the working tree goes back to the last commit. To stash only some files, right-click one on the Commit page and choose **Stash This File…**, or choose several (`⌘A`, `⌘`-click or `⇧`-click) and **Stash N Files…**: their changes are put aside and every other change stays as it is. Conflicted files can't be stashed, so they're left out.

Stashes are listed by name under **STASHES** at the bottom of the Branches page, newest first, and the filter finds them too. Selecting one shows the branch it was made on and when, with its files beside the selected one's changes, just as the History page shows a commit's: line diffs for code and text, the comparison for images. Untracked files show what was stashed, as new files.

- **Restore** (`Return`, or double-click it) brings the changes back and removes the stash.
- **Apply** brings them back and keeps the stash, to use again.
- **Delete** (the bin, `⌫` or `⌘⌫`) deletes it for good, after asking.

If restoring conflicts with changes you've made since, the files get conflict markers to resolve and the stash is kept, so nothing is lost.

The title bar's archive button counts the stashes, on every page. Click it for a menu of them, newest first, each with **Restore** and **Apply**, so you can bring one back without leaving what you're looking at. Clicking a stash's name shows it on the Branches page, and **Stash changes…** at the bottom stashes, as `⌥⌘S` does. The button keeps its size whether or not there are stashes, so the buttons beside it never move.

### File locks

Images can't be merged, so two people changing one at once means one of them redoes their work. Git LFS locks prevent that: lock a file before you change it, and everyone else sees it's taken. In a repository that stores files in Git LFS, Lusca reads the locks from the LFS server when it opens and after every fetch. A file someone else has locked is marked **Locked by Ana** on the Commit page, and with an amber padlock on the Review page; Git LFS won't push a change to it until they unlock it. Your own locks are marked **Locked**, or with a blue padlock.

Right-click a file for **Lock File**, or **Unlock File** once it's yours. Git LFS keeps a lock on a file that still has uncommitted changes, so commit and push the change, or discard it, before unlocking. **Unlock Ana's Lock…** asks first, since they may be changing the file, and the server may refuse unless you're allowed to. Locks are read without asking for a password; locking and unlocking ask in the window, as a push does.

### Fetch, pull and push

When the repository has a remote, the toolbar has fetch (the circling arrows), **Pull** and **Push**, on every page.

- **Fetch** (`⌘⇧T`) downloads every remote's branches and drops the ones deleted there. Its arrows turn while it runs; it's an icon so the toolbar doesn't shift when a fetch starts.
- **Pull** (`⌘⇧P`) brings the checked-out branch up to date with its upstream. It shows `↓2` when there are commits to bring in.
- **Push** (`⌘P`) sends the checked-out branch's commits to its upstream. It shows `↑1` when there are commits to send.
- A branch that doesn't track a remote branch yet shows **Publish** instead. Publishing pushes it to `origin`, or to the only remote, under the same name, and sets it to track that.

Pulling follows your `pull.rebase` and `pull.ff` settings. If you haven't set either, and your branch and its remote branch have diverged, Lusca asks whether to merge or rebase, and keeps the answer as the repository's `pull.rebase`. When your branch and its remote branch have diverged, as after amending or resetting pushed commits, Push asks before force pushing. It only replaces the remote branch if it's still where it was last fetched, so commits someone else pushed since are never lost unseen. When the remote refuses a push, Git's reason is shown, and pulling first usually fixes it.

A pull that rebases or merges into conflicts, and a cherry-pick or revert that conflicts, stops for you to resolve them, by hand or by keeping one side's version as for a merge. The banner says what's in progress, the Commit page offers **Continue** and **Skip this commit**, and **Abort** puts the branch back.

Lusca also fetches by itself: a few seconds after opening a repository, then every 15 minutes, so the pull count stays current. A background fetch never stops to ask for a password or passphrase; if it fails, for example while you're offline, the fetch button turns amber and its tooltip says why, instead of interrupting you. The tooltip also says when the last fetch was. Set `auto_fetch_minutes` under `[remote]` in the settings to change the interval, or to `0` to turn it off.

Git runs as it does in your terminal, so credential helpers such as the macOS keychain and SSH agents work. Opened from the Finder or the Dock, Lusca also asks your login shell, once in the background, for the settings your terminal would give Git: `SSH_AUTH_SOCK` (so an SSH agent set up in `~/.zshrc`, such as 1Password's, is used), `GIT_SSH_COMMAND`, proxy variables, and `GH_TOKEN`. Startup files can check `LUSCA_RESOLVING_ENVIRONMENT` to skip slow work; `NARWHAL_RESOLVING_ENVIRONMENT`, its name before the app was renamed, is set too. To find `git` and `git-lfs`, it adds the folders a terminal would search, from `/etc/paths` and `/etc/paths.d` and the usual Homebrew, MacPorts and Nix folders; **Add Folder…** under Settings › Git names any others (`path` under `[git]` in the settings file).

When Git or SSH need to ask something during a fetch, pull, push or clone, Lusca asks in the window: whether to trust a server you haven't connected to before (showing its key, and saying whether it's one GitHub publishes), a key's passphrase, or a username and password or token. Cancel refuses, and Git stops with its own error. A background fetch never asks; it fails quietly instead. When a remote can't be reached or won't let you in, the notice says why in plain words before Git's and SSH's own lines, for example that GitHub didn't accept any of your SSH keys, or wants a personal access token rather than your password.

A connection that stalls is given up on rather than waited for: an HTTPS transfer slower than 1 KB/s for 30 seconds, or an SSH server that can't be reached in 20 seconds or stops answering for a minute. A slow transfer that keeps moving is never cut off. If you've set `core.sshCommand`, `GIT_SSH_COMMAND`, or `http.lowSpeedLimit`/`http.lowSpeedTime` yourself, yours are used instead. Clicking the turning fetch button stops a fetch, and **Cancel** appears beside a pull or push to stop it. Either way Git and anything it started are stopped, and any question it was asking goes away; quitting Lusca does the same.

Anything else that changes the repository, such as a commit, merge, stash, stage or discard, gets a **Cancel** in the title bar once it's taken more than a second. That's for a hook, a filter or a signing step that's stuck, such as one waiting for a passphrase. Cancel stops Git and everything it started, and Git removes its lock files as it stops. A commit stopped in a hook makes no commit. A merge or stash stopped part way can leave some files changed, so check the Commit page afterwards, where a merge left part way can be aborted. Quitting Lusca stops it too.

If Lusca ever crashes, it keeps a report of what happened in `~/Library/Logs/Lusca`, and says so the next time it starts. Nothing is sent anywhere.

## Command palette

Press `⌘K`, or choose **Go › Command Palette…**, to search everything at once: the actions in the menus with their shortcuts, every branch, the changed files, and the last 300 commits. Type any letters of what you want in order, such as `gobr` for **Go to Branches**; matches at the start of words rank first. `↑`/`↓` move through the results, `Return` or a click picks one, and `Esc` closes it. Picking a branch switches to it, a file selects it on the Review page, and a commit opens it for review. Without a repository open, it lists the actions that don't need one.

## Patch files

A patch is a plain-text file of changes, the same thing `git diff` prints, that someone else can apply to their own copy of the repository. It's handy for passing work around without a shared remote.

- **File › Save Changes as Patch…** saves every uncommitted change, staged or not, new files and images included, as one patch. Ignored files are left out, and nothing in your checkout or what's staged changes. The save dialog starts beside the repository rather than in it, where the patch would be one more change.
- **Save as Patch…**, in a commit's right-click menu in History or on the Branches page, saves that one commit with its message and author, so `git am` can make the commit again elsewhere.
- **File › Apply Patch…** applies a patch to the working tree, unstaged, so its changes appear on the Review page to look over and commit like any others. A patch made by `git format-patch` applies too, though only its changes: its commit isn't made. If the files have moved on since the patch was made, Lusca merges it in as `git apply --3way` does, and any conflicts get markers to resolve; files that merge cleanly that way are staged. A patch that can't apply at all changes nothing, and Git's reason, naming the file that didn't match, is shown.

Both are in the command palette too. In a repository that uses Git LFS, a patch holds the LFS pointers rather than the images themselves, so whoever applies it needs those images pushed somewhere they can fetch them from.

## Undo

**Edit › Undo Last Operation** (`⌘Z`, when you're not typing in a field) takes back the last thing Lusca did to the repository, and the one before that if you press it again, up to 50 back:

- a commit or amend, whose changes are staged again;
- a cherry-pick, revert, merge or pull, whose changes come out of the working tree too;
- a reset from the commit menu, which puts the commits back and keeps your working tree;
- switching branches or checking out a tag or commit, making, renaming or deleting a branch (a deleted branch comes back tracking what it did), and making or deleting a tag (an annotated tag comes back with its message).

Undo checks first that nothing has moved since: if a branch it would put back has moved, for example because you committed in a terminal, it says so and changes nothing. It won't take back commits that have been pushed since, and it never throws away uncommitted changes; when they're in the way it says so, and you can try again once they're committed or stashed. Discards keep their own recovery copies, described above, and aren't undone this way. What can be undone is kept while the repository is open, not after Lusca quits or another repository is opened.

## Settings

**Settings** (`⌘,`, the cog at the bottom of the rail, or **Lusca → Settings…**) gathers the preferences in one place: what the Review page lists and how it sorts, the view images open in, unified or side-by-side line diffs, how often to fetch automatically, and whether to offer Ask AI (described under Notes). **Git** shows which Git and Git LFS Lusca runs, with their versions, or says what to install when one isn't found. Lusca looks in Homebrew's, MacPorts' and Nix's folders as well as the system's, even when opened from the Finder; **Add Folder…** under **Folders to look in** adds one to look in first, such as wherever you built Git, and takes effect straight away. **Advanced** shows the settings file and opens it, and the keyboard shortcuts file. `Esc` goes back to the page you were on. **Appearance** also has **Page names**, which hides the names under the rail's icons, for a narrower rail; a page's name still shows when you hover its icon. It picks the theme, and the whole app follows it, code in line diffs included: Lusca Dark and Light, Tokyo Night, Osaka Jade, Catppuccin Mocha and Latte, Dracula, One Dark, Nord, GitHub Dark and Light, Solarized Dark and Light, Gruvbox Dark, and Rosé Pine. Each card previews the theme's colours and some highlighted code, and choosing one switches straight away. **Changed files** lists changed files nested in folders, or **Flat** as one list with each file's folder beside its name. **Code** picks the font for line diffs, from the monospaced fonts installed, and its size, from 9 to 18 pt.

Lusca keeps its settings in `~/.config/lusca/config.toml`, or `$XDG_CONFIG_HOME/lusca/config.toml` when that's set. Settings and a saved API key from before the app was renamed, in a `narwhal` folder there, are moved to `lusca` the first time Lusca starts. It saves the file as you change the minimum change, sort order, threshold presets, comparison view, History's branches and graph, the width you drag a page's list to, or what you're comparing (except for one-off `--base`, `--working` and `--commit` launches, and commits opened from History). It also remembers the last repository that opened successfully. You can edit it by hand too: Lusca only rewrites its own values and keeps your comments. If the file isn't valid TOML, Lusca uses the defaults and leaves the file alone.

```toml
[list]
min_change = 0.1        # percent of pixels; 0 hides only identical images; leave out to list all
sort = "most-changed"   # or "name"
images_only = false     # list only images on the Review page
layout = "tree"         # or "flat": changed files in one list, each with its folder

[thresholds]
presets = [0.01, 0.1, 0.25, 1, 5]

[view]
mode = "side-by-side"   # "swipe", "onion-skin", or "difference"
tolerance = 0           # percent a pixel may change before the difference view counts it
text_layout = "unified" # or "side-by-side"

[compare]
source = "branch"       # or "working"
base = "origin/develop"

[history]
scope = "all-branches"  # or "current-branch"
graph = true

[remote]
auto_fetch_minutes = 15 # 0 turns automatic fetching off

[layout]
commit = 320            # points; a list left out follows the window's width
changed_files = 240     # also "changes", "history", "history_graph", "branches", "branch_files", "tests"

[appearance]
theme = "lusca-dark"  # by id, such as "tokyo-night" or "github-light"
code_font = "Menlo"
code_font_size = 11     # points, 9 to 18

[git]
path = ["/path/to/folder"]  # folders to look in first for git and git-lfs

[ai]
enabled = false         # adds Ask AI to a note's box
provider = "anthropic"  # or "openai"
model = "claude-sonnet-5"

[startup]
last_project = "/path/to/repository"
```

## Notes

Notes are for things you spot while working that you'll want to raise in a pull request review. Hover a line in any line diff, on the Review, Commit or History page, and click the **+** that appears beside it: a box opens under the line, as on GitHub, and `⌘↩` saves the note (`Esc` cancels). The note shows as a row under its line, and clicking it opens the box again to edit or delete it.

Each note remembers its line's text as well as its number, so it stays with the line when edits above move it. If the line itself changes, or isn't in the diff being shown, the file's header says how many notes are off the diff.

The **Notes** page (`⌘5`) lists every note by file and line, with the line's code. **Copy** copies one note's text, to paste as a comment on that line on GitHub; **Copy all as Markdown** copies them all under their files and lines, for a review summary; **Show** opens the file on the Review page at the note. Notes are kept in the repository's Git folder (`.git/narwhal/notes.toml`, named from before the app was renamed), so they stay in your clone and are never committed.

Select several lines first, by dragging across them, and the **+** on the last of them notes them all. Right-clicking the code offers the same: **Copy** what's selected, **Add Note…** to the lines selected (or the line clicked, outside a selection), and **Suggest Edit with AI…** when Ask AI is on, which opens the note box with the ask panel ready to type into. **Suggest a change**, in the bar along the bottom of the note's field, adds a field for what the lines should read instead, starting from them as they are. A suggestion shows as a diff against the lines, with the words that changed marked; in the box, **Diff** and **Edit** switch between the diff and the field, and × removes it. **Apply**, beside the note or on the Notes page, writes the suggestion into the file in the working tree and deletes the note. Copied as Markdown, a suggestion is a GitHub `suggestion` block.

### Ask an AI

Lusca can ask a model to rewrite the lines a note is on. It's off until you turn it on in **Settings › AI**, where you pick Anthropic or OpenAI and type the model's name as the provider gives it. Paste your API key into **API key** there and press **Save**. Lusca keeps it in `credentials.toml`, beside the settings file, readable only by you, and never in `config.toml`, which is safe to share. Don't commit or sync `credentials.toml`. **Remove** deletes the saved key. If `ANTHROPIC_API_KEY` or `OPENAI_API_KEY` is set in the environment, as a terminal would see it, that key is used instead, even when Lusca is opened from the Finder. Settings says which key is in use.

With it on, a note's box on a line Lusca can still change has **Ask AI** beside **Suggest a change**. It opens a panel under the note's field that shows the lines it's about, numbered, while they're marked in the diff above, and offers **Simpler**, **More explicit**, **Document**, **Extract** and **Rename**, each asked with one click, and a field for anything else, sent with `Return`. × or **Ask AI** again closes it. Only then are the lines, the hunk they're in and the diff's lines around them sent to the provider. The answer becomes the note's suggested change, shown as a diff, which you can edit, save with the note, apply, or remove. Nothing reaches a file until you apply it. **Stop**, or `Esc`, stops waiting for an answer; `Esc` again closes the row, then the box.
