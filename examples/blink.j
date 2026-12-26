#!/usr/bin/env -S jennifer run
# SPDX-License-Identifier: LGPL-3.0-only
# SPDX-FileCopyrightText: Copyright (C) 2026 mplx <mplx@jennifer-lang.dev>
# pragma-jennifer-version: >=0.29.0

/**
 * Blink an LED: jennifer run examples/blink.j
 *
 * On a Raspberry Pi, drop the mock block and this drives BCM GPIO 17 (header
 * pin 11) through /sys/class/gpio. To run on any machine (no hardware, no
 * root) it points the deck at a mock sysfs tree through JENNIFER_GPIO_BASE.
 * The mock holds a Raspberry Pi 4 header chip at base 512, as Linux 6.2 and
 * later number it, so pin 17 is exported as global 529. The gpio calls are
 * the ones a Pi runs.
 */

use io;
use os;
use fs;

import "../src/gpiosysfs.j" as gpio;

# --- mock sysfs so the example runs anywhere (remove on a real Pi) ----------
def mock as string init os.tempDir() + "/gpiosysfs_blink_mock";
if (fs.exists($mock)) {
    fs.removeAll($mock);
}
fs.mkdirAll($mock + "/gpiochip512");
fs.writeString($mock + "/gpiochip512/base", "512\n");
fs.writeString($mock + "/gpiochip512/label", "pinctrl-bcm2711\n");
fs.writeString($mock + "/gpiochip512/ngpio", "58\n");
os.setEnv("JENNIFER_GPIO_BASE", $mock);

# --- the GPIO program ---------------------------------------------------------
gpio.setup(17, gpio.OUT);
for (def i in 0..3) {
    gpio.write(17, 1);
    io.printf("blink %d: pin 17 = %d\n", $i, gpio.read(17));
    gpio.write(17, 0);
    io.printf("blink %d: pin 17 = %d\n", $i, gpio.read(17));
    # On real hardware add a `time.sleep(...)` here for a visible blink.
}
io.printf("sysfs exported global gpio %s\n", fs.readString($mock + "/export"));
gpio.release(17);

fs.removeAll($mock);
