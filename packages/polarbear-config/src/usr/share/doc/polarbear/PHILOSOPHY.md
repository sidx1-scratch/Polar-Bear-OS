# Philosophy

Polar Bear OS exists to answer a small question: what would a desktop feel
like if it expected a keyboard?

Most distributions ship a desktop that is friendly to a mouse and merely
tolerable with a keyboard. Menus nest, launchers hide behind icons, and the
fastest path through the system is usually a terminal command that the desktop
never mentions. Polar Bear OS takes the opposite position. The keyboard is the
primary input. The pointer is welcome, but it is not required.

That choice shapes everything:

- The radial launcher replaces the application grid. It is a search field with
  spatial memory: eight applications on the inner ring, the rest on the outer
  ring, arrows to move, Enter to launch.
- The Polar Hub puts the state of the machine and the actions you take on it
  in one place. It is a dashboard, not a notification centre.
- The command line is not hidden. `polarbear update`, `polarbear doctor` and
  `polarbear snapshot` are the same operations the desktop exposes. A person
  who learns the terminal is rewarded, not punished.
- The installer is a text interface because partitioning is serious work and
  a text interface can show the whole plan at once.
- Recovery is documented as carefully as installation.

## On Arch

Polar Bear OS is Arch with opinions, not a fork. The packaging is Arch
packaging. The kernel is the Arch kernel. The wiki applies. When something
breaks, the Arch community's answers are the right answers. The Polar Bear
packages add identity, a shell, an installer and a few defaults; they do not
replace the base system.

## On calm

The visual language is deep blue, ice white and glacier light. Motion is slow
and small. There are no achievement sounds, no sponsored tiles, no telemetry.
The machine should feel like a quiet room with a window onto the snow.

## On ownership

Every configuration file Polar Bear OS writes is readable and editable. The
first-login script applies the identity once and then gets out of the way. You
can replace the wallpaper, the panel, the launcher and the colors. The
distribution is a starting point.
