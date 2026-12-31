# Errors

Every error is `Error{kind: "gpio"}`, the kind of the bundled module:

| Cause | Message starts |
|---|---|
| No sysfs GPIO tree | `gpio: base directory not found:` |
| Negative pin, pin past the chip | `gpio: pin` |
| No or several matching chips | `gpio: no chip under` / `gpio: several chips under` |
| Direction other than `IN` / `OUT` | `gpio.setup: direction must be` |
| Value other than `0` / `1` | `gpio.write: value must be 0 or 1` |
| udev never granted access | `gpio.setup: could not set` |
| A chip's `base` or `ngpio` not a plain decimal of at most nine digits, or negative | `gpio: <path> is not a number` / `is negative` |
| A `value` file holding anything but `0` / `1` | `gpio.read: pin` |
| A failed read or write of a sysfs file | `gpio: read from` / `gpio: write to` |
| The sysfs root cannot be listed | `gpio: listing` |
| No `gpioN` directory after the export | `gpio: no pin directory` |
