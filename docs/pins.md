# Pin numbers

A pin is a line offset on one GPIO chip: on a Raspberry Pi the BCM GPIO
number (`17` is header pin 11). sysfs wants the global number, the chip's base
plus the offset, and the base depends on the kernel: before Linux 6.2 the Pi
header chip has base 0, from 6.2 on bases start at 512. Every call reads
`/sys/class/gpio/gpiochip*/{base,label,ngpio}` and maps the pin through the
selected chip.

| Selection | Chip |
|---|---|
| `gpiosysfs.AUTO` (default) | The Raspberry Pi header chip, by label: `pinctrl-bcm2835` (Pi 1-3, Zero), `pinctrl-bcm2711` (Pi 4, 400), `pinctrl-rp1` (Pi 5). Exactly one chip must match. |
| a label, `gpiosysfs.useChip("raspberrypi-exp-gpio")` | The one chip with exactly that `label`. |
| `gpiosysfs.GLOBAL` | None: pin numbers are global numbers, written to `export` as given. |

No match, several matches, or a pin at or past the chip's `ngpio` lines
throws, listing the chips present. `useChip` sets the environment variable
`JENNIFER_GPIO_CHIP_LABEL` for the process (the deck holds no state), so a
deployment can set it outside the program.

## The sysfs root

The root is `/sys/class/gpio` unless `JENNIFER_GPIO_BASE` names another
directory: a differently mounted sysfs, or a mock tree. A mock needs one
`gpiochipN` directory per chip with `base`, `label` and `ngpio` files;
`examples/blink.j` builds one and runs anywhere.

```jennifer
use os;
os.setEnv("JENNIFER_GPIO_BASE", "/tmp/mock-gpio");
```

## Timing after export

Right after `export`, udev takes a moment to give a non-root user write
access to the new `direction` and `value` files. `setup` retries those writes
for about 1 s in total (for an output it writes the initial `0` to `value`, so
the first `write` does not race udev), then unexports the pin and throws. A `setup` of a pin already
exported skips the export (the kernel answers it with `EBUSY`) and sets the
direction again; if that fails, the pin stays exported.
