# omarchy-remind

Set reminders from the terminal. Shows up as Mako notifications using systemd timers.

## Install

```bash
git clone <repo-url> ~/code/omarchy-remind
cd ~/code/omarchy-remind
./install.sh
```

## Usage

```bash
# One-time reminder
omarchy-remind in 2h "Pick up laundry"
omarchy-remind in 30m "Coffee ready" "Kitchen, second floor"

# Recurring (fires immediately, then repeats)
omarchy-remind every 1h "Drink water"

# Daily at a specific time
omarchy-remind every day at 14:00 "Standup"
omarchy-remind every day at 09:30 "Journal" "Open Obsidian"

# List active reminders
omarchy-remind list

# Cancel a reminder
omarchy-remind cancel 2

# Cancel all reminders
omarchy-remind cancel --all
```

## How it works

`in` creates a transient systemd timer. Gone after reboot.

`every` creates persistent timer + service units in `~/.config/systemd/user/`. Survives reboot.

Notifications stick around until you dismiss them.

## Limitations

- One-time reminders don't survive reboot
- Missed daily reminders (machine was off) are skipped, not replayed
- No snooze or repeat-after-dismiss
- Duration only supports hours/minutes/seconds, no days or weeks

## Dependencies

Bash, systemd, notify-send, mako. All included with Omarchy.
