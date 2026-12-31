PREFIX ?= /usr
DESTDIR ?=

BIN_NAME = metrolist-desktop-linux-x64-14.2.1.AppImage

all:
	# Binarios precompilados

clean:
	# Nada que limpiar

install:
	# 1. Crear directorios de destino
	install -d $(DESTDIR)$(PREFIX)/lib/metrolist
	install -d $(DESTDIR)$(PREFIX)/bin
	install -d $(DESTDIR)$(PREFIX)/share/applications
	install -d $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps

	# 2. Copiar el ejecutable (755)
	install -m 755 $(BIN_NAME) $(DESTDIR)$(PREFIX)/lib/metrolist/$(BIN_NAME)

	# 3. Crear el enlace simbólico en /usr/bin
	ln -sf ../lib/metrolist/$(BIN_NAME) $(DESTDIR)$(PREFIX)/bin/metrolist

	# 4. Copiar el lanzador .desktop y el ícono SVG
	install -m 644 metrolist.desktop $(DESTDIR)$(PREFIX)/share/applications/
	install -m 644 metrolist.png $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/metrolist.svg
