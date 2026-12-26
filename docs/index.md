# @skiffyard/gpiosysfs

GPIO pins on a Raspberry Pi™ (or any Linux® single-board computer) through
the sysfs interface, `/sys/class/gpio`. sysfs GPIO is plain files, so the
deck is `fs` calls: export a pin, set its direction, read and write its value,
unexport it. It is the `gpio` module Jennifer bundled up to 0.28.0, with the
same interface; Jennifer's own `gpio` library uses the `/dev/gpiochipN`
character device instead. The README lists when sysfs is still the right
choice.

## Conventions

Snippets assume this import:

```jennifer
import "@skiffyard/gpiosysfs/" as gpiosysfs;

gpiosysfs.setup(17, gpiosysfs.OUT);
gpiosysfs.write(17, 1);
io.printf("%d\n", gpiosysfs.read(17));   # 1
gpiosysfs.release(17);
```

A program that used the bundled module imports the deck as `gpio` and keeps
every call:

<!-- no-check -->
```jennifer
import "@skiffyard/gpiosysfs/" as gpio;
```

## Guides

| Page | What it covers |
|---|---|
| [Pin numbers](pins.md) | line offsets per chip, the sysfs root, and permissions right after export |
| [Errors](errors.md) | `Error{kind: "gpio"}` and when it is thrown |

## Trademarks

Raspberry Pi is a trademark of Raspberry Pi Ltd. Linux is a registered
trademark of Linus Torvalds. Other product and company names may be
trademarks of their respective owners. They are used only to identify the
products this deck works with. This deck is an independent project, not
affiliated with, sponsored or endorsed by Raspberry Pi Ltd.
