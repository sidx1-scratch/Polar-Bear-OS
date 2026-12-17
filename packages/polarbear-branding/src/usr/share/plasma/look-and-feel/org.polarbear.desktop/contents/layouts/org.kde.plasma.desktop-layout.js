// SPDX-License-Identifier: GPL-3.0-or-later
// Polar Bear OS default Plasma layout.
//
// One top bar. No permanent application list: the radial launcher is the
// primary way to reach software. The panel is still fully keyboard reachable
// for recovery and for users who prefer a visible anchor.

var panel = new Panel
panel.location = "top"
panel.height = Math.round(gridUnit * 1.8)
panel.hiding = "autohide"

panel.addWidget("org.kde.plasma.kickoff")
panel.addWidget("org.kde.plasma.appmenu")
panel.addWidget("org.kde.plasma.pager")
panel.addWidget("org.kde.plasma.icontasks")
panel.addWidget("org.kde.plasma.panelspacer")
panel.addWidget("org.kde.plasma.systemtray")
panel.addWidget("org.kde.plasma.digitalclock")

var desktops = desktopsForActivity(currentActivity())
for (var i = 0; i < desktops.length; i++) {
    desktops[i].wallpaperPlugin = "org.kde.image"
}
