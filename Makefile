SHELL = /bin/sh
INSTALL ?= install
MKFHS ?= mkfhs

DESTDIR ?=
prefix ?= /usr/local
sysconfdir ?= $(prefix)/etc
datarootdir ?= $(prefix)/share
licensesdir ?= $(datarootdir)/licenses
libdir ?= $(prefix)/lib

DISTDIR = hxs-base-$(shell cat VERSION)
DISTFILE = $(DISTDIR).tar.gz

all:
	@echo "run 'make install' to install hxs-base"

install:
	$(MKFHS) "$(DESTDIR)"
	mkdir -p "$(DESTDIR)$(datarootdir)/xpt/triggers" "$(DESTDIR)$(licensesdir)/hxs-base" \
		"$(DESTDIR)$(datarootdir)/pixmaps"

	$(INSTALL) -m644 src/logos/hxs-logo.png src/logos/hxs-logo.svg \
	    src/logos/hxs-logo-text.svg src/logos/hxs-logo-text-dark.svg "$(DESTDIR)$(datarootdir)/pixmaps"

	$(INSTALL) -m755 src/shells-trigger "$(DESTDIR)$(datarootdir)/xpt/triggers/shells"

	$(INSTALL) -m755 src/skel/.profile "$(DESTDIR)$(sysconfdir)/skel/.profile"
	$(INSTALL) -m755 src/skel/.bashrc "$(DESTDIR)$(sysconfdir)/skel/.bashrc"

	$(INSTALL) -m644 src/securetty "$(DESTDIR)$(sysconfdir)/securetty"
	$(INSTALL) -m644 src/hxs-release "$(DESTDIR)$(libdir)/hxs-release"
	$(INSTALL) -m644 src/lsb-release "$(DESTDIR)$(libdir)/lsb-release"
	$(INSTALL) -m644 src/issue.net "$(DESTDIR)$(sysconfdir)/issue.net"
	$(INSTALL) -m644 src/os-release "$(DESTDIR)$(libdir)/os-release"
	$(INSTALL) -m644 src/profile "$(DESTDIR)$(sysconfdir)/profile"
	$(INSTALL) -m640 src/gshadow "$(DESTDIR)$(sysconfdir)/gshadow"
	$(INSTALL) -m644 src/passwd "$(DESTDIR)$(sysconfdir)/passwd"
	$(INSTALL) -m640 src/shadow "$(DESTDIR)$(sysconfdir)/shadow"
	$(INSTALL) -m644 src/shells "$(DESTDIR)$(sysconfdir)/shells"
	$(INSTALL) -m644 src/subuid "$(DESTDIR)$(sysconfdir)/subuid"
	$(INSTALL) -m644 src/subgid "$(DESTDIR)$(sysconfdir)/subgid"
	$(INSTALL) -m644 src/fstab "$(DESTDIR)$(sysconfdir)/fstab"
	$(INSTALL) -m644 src/group "$(DESTDIR)$(sysconfdir)/group"
	$(INSTALL) -m644 src/issue "$(DESTDIR)$(sysconfdir)/issue"
	$(INSTALL) -m644 src/hosts "$(DESTDIR)$(sysconfdir)/hosts"
	$(INSTALL) -m644 src/motd "$(DESTDIR)$(sysconfdir)/motd"

	$(INSTALL) -m644 src/licenses/LGPL-2.1-or-later "$(DESTDIR)$(licensesdir)/LGPL-2.1-or-later"
	$(INSTALL) -m644 src/licenses/LGPL-3.0-or-later "$(DESTDIR)$(licensesdir)/LGPL-3.0-or-later"
	$(INSTALL) -m644 src/licenses/AGPL-3.0-or-later "$(DESTDIR)$(licensesdir)/AGPL-3.0-or-later"
	$(INSTALL) -m644 src/licenses/GPL-3.0-or-later "$(DESTDIR)$(licensesdir)/GPL-3.0-or-later"
	$(INSTALL) -m644 src/licenses/GPL-2.0-or-later "$(DESTDIR)$(licensesdir)/GPL-2.0-or-later"
	$(INSTALL) -m644 src/licenses/GPL-1.0-or-later "$(DESTDIR)$(licensesdir)/GPL-1.0-or-later"
	$(INSTALL) -m644 src/licenses/AGPL-3.0-only "$(DESTDIR)$(licensesdir)/AGPL-3.0-only"
	$(INSTALL) -m644 src/licenses/LGPL-3.0-only "$(DESTDIR)$(licensesdir)/LGPL-3.0-only"
	$(INSTALL) -m644 src/licenses/LGPL-2.1-only "$(DESTDIR)$(licensesdir)/LGPL-2.1-only"
	$(INSTALL) -m644 src/licenses/GPL-3.0-only "$(DESTDIR)$(licensesdir)/GPL-3.0-only"
	$(INSTALL) -m644 src/licenses/GPL-2.0-only "$(DESTDIR)$(licensesdir)/GPL-2.0-only"
	$(INSTALL) -m644 src/licenses/GPL-1.0-only "$(DESTDIR)$(licensesdir)/GPL-1.0-only"
	$(INSTALL) -m644 src/licenses/BSD-2-Clause "$(DESTDIR)$(licensesdir)/BSD-2-Clause"
	$(INSTALL) -m644 src/licenses/BSD-3-Clause "$(DESTDIR)$(licensesdir)/BSD-3-Clause"
	$(INSTALL) -m644 src/licenses/BSD-4-Clause "$(DESTDIR)$(licensesdir)/BSD-4-Clause"
	$(INSTALL) -m644 src/licenses/Artistic-1.0 "$(DESTDIR)$(licensesdir)/Artistic-1.0"
	$(INSTALL) -m644 src/licenses/Artistic-2.0 "$(DESTDIR)$(licensesdir)/Artistic-2.0"
	$(INSTALL) -m644 src/licenses/Apache-2.0 "$(DESTDIR)$(licensesdir)/Apache-2.0"
	$(INSTALL) -m644 src/licenses/Unlicense "$(DESTDIR)$(licensesdir)/Unlicense"
	$(INSTALL) -m644 src/licenses/MPL-2.0 "$(DESTDIR)$(licensesdir)/MPL-2.0"
	$(INSTALL) -m644 src/licenses/0BSD "$(DESTDIR)$(licensesdir)/0BSD"
	$(INSTALL) -m644 src/licenses/ISC "$(DESTDIR)$(licensesdir)/ISC"
	$(INSTALL) -m644 src/licenses/MIT "$(DESTDIR)$(licensesdir)/MIT"

	$(INSTALL) -m644 LICENSE "$(DESTDIR)$(licensesdir)/hxs-base/LICENSE"

	ln -sf "$(libdir)/hxs-release" "$(DESTDIR)$(sysconfdir)/hxs-release"
	ln -sf "$(libdir)/lsb-release" "$(DESTDIR)$(sysconfdir)/lsb-release"
	ln -sf "$(libdir)/os-release" "$(DESTDIR)$(sysconfdir)/os-release"
	ln -sf /proc/self/mounts "$(DESTDIR)$(sysconfdir)/mtab"

dist:
	mkdir "$(DISTDIR)"
	cp -r src/ README.md VERSION Makefile LICENSE "$(DISTDIR)"
	tar czf "$(DISTFILE)" "$(DISTDIR)"
	$(RM) -r "$(DISTDIR)"

.PHONY: all install dist
