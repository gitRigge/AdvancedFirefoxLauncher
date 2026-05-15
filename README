# Advanced Firefox Launcher

This PowerShell scripts comes with the mandatory parameter 'Profile'. If the Firefox profile with the name equal to the value of the parameter 'Profile' exists, the script sets the according Firefox profile as default profile and starts Firefox with this profile.

## Example

    PS> AdvancedFirefoxLauncher.ps1 -Profile "work"
      Successfully updated Firefox default profile to: work
      Profile path: Profiles/xxxxxxx1.work

## Usage

Create a shortcut or taskbar icon. Give it the name `Firefox (work)` and set its target to:

    powershell -WindowStyle Hidden -File AdvancedFirefoxLauncher.ps1 -Profile "work"

Set the icon of the shortcut to `icons/firefox-work.ico`

Add another shortcut with the name `Firefox (private)` and the target:

    powershell -WindowStyle Hidden -File AdvancedFirefoxLauncher.ps1 -Profile "private"

Set the icon of this shortcut to `icons/firefox-lock-black.ico`

![Example desktop shortcuts](./desktop-shortcuts.jpg)

## Sample INI file

```ini
[Install308046B0AF4A39CB]
Default=Profiles/xxxxxxx0.private  # <- this line will be changed by AdvancedFirefoxLauncher.ps1
Locked=1

[Profile1]
Name=work
IsRelative=1
Path=Profiles/xxxxxxx1.work

[Profile0]
Name=private
IsRelative=1
Path=Profiles/xxxxxxx0.private

[General]
StartWithLastProfile=1
Version=2
```

## Icons

All icons were created with CC material using [Gimp](https://www.gimp.org)

### Firefox_logo,_2019

Mozilla Corporation, MPL 2 <https://www.mozilla.org/en-US/MPL/2.0/>, via Wikimedia Commons

### Creative-Tail-People-man
Creative Tail, CC BY 4.0 <https://creativecommons.org/licenses/by/4.0>, via Wikimedia Commons

### Creative-Tail-People-woen-2

Creative Tail, CC BY 4.0 <https://creativecommons.org/licenses/by/4.0>, via Wikimedia Commons

### Simpleicons Business briefcase-black-shape-with-big-handle

SimpleIcon http://www.simpleicon.com/, CC BY 3.0 <https://creativecommons.org/licenses/by/3.0>, via Wikimedia Commons

### Codex icon lock

Wikimedia Design, OOUI team and other Wikimedia contributors, CC BY 4.0 <https://creativecommons.org/licenses/by/4.0>, via Wikimedia Commons