# Treyst Design Review

A Mac app for designers: send a Figma frame and get a UI/UX review with what to fix, or send a
Figma frame and the app's link and get every difference between them. Claude does the review.

## Install

Open **Terminal** and paste:

```bash
curl -fsSL https://raw.githubusercontent.com/Ahmed-Wanneni/treyst-design-review-releases/main/install.sh | bash
```

It installs the app in Applications and opens it. Run the same line again to update.

Or download `Treyst-Design-Review-macOS.zip` from [Releases](../../releases/latest), unzip it and
move the app to Applications. The app isn't notarized by Apple yet, so the first time,
right-click the app › **Open** › **Open**.

## What you need

- macOS 11 or later (Apple silicon or Intel).
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code/setup), signed in once (type
  `claude` in Terminal).
- Figma connected to Claude: claude.ai › Settings › Connectors › Figma.
- Google Chrome, to compare a design with an app link.

The dots at the bottom left of the app show what is missing, with a **Fix** link for each.
