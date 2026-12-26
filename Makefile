all: deb

deb: clean
	mkdir -p build
	cp -r debian metrolist.AppImage metrolist.desktop metrolist.png LICENSE build
	cd build && debuild -b -us -uc -Zxz -z9 -j$$(nproc)
	mkdir -p deb
	mv *.deb *.changes *.buildinfo *.build deb

clean:
	rm -rf *.deb *.changes *.buildinfo *.build

purge: clean
	rm -rf build

.PHONY: all clean deb

