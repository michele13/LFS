# Dependency tracking for (C)BLFS

Create a list of the dependencies and what needs it.

```
Dependency		What Needs It

Glib			QEMU
pixman			QEMU
alsa-lib		QEMU
libslirp		QEMU
SDL2			QEMU
dtc			QEMU
GTK3			QEMU
pango			GTK3
at-spi2-core		GTK3
gdk-pixbif		GTK3
libepoxy		GTK3
wayland			GTK3
wayland-protocols	GTK3
alsa-lib		elogind
```

remove the duplicates and run it trough `tsort`