SHELL = /bin/sh
INSTALL ?= install
MKFHS ?= mkfhs

prefix ?= /usr/local
sysconfdir ?= $(prefix)/etc
datarootdir ?= $(prefix)/share
libdir ?= $(prefix)/lib

DISTDIR = hxs-base-$(shell cat VERSION)
DISTFILE = $(DISTDIR).tar.gz
install:
	$(MKFHS) "$(DESTDIR)"
	$(INSTALL) -Dm755 src/shells-trigger "$(DESTDIR)$(datarootdir)/xpt/triggers/shells"
	$(INSTALL) -Dm644 src/securetty "$(DESTDIR)$(sysconfdir)/securetty"
	$(INSTALL) -Dm644 src/hxs-release "$(DESTDIR)$(libdir)/hxs-release"
	$(INSTALL) -Dm644 src/lsb-release "$(DESTDIR)$(libdir)/lsb-release"
	$(INSTALL) -Dm644 src/os-release "$(DESTDIR)$(libdir)/os-release"
	$(INSTALL) -Dm644 src/profile "$(DESTDIR)$(sysconfdir)/profile"
	$(INSTALL) -Dm644 src/gshadow "$(DESTDIR)$(sysconfdir)/gshadow"
	$(INSTALL) -Dm640 src/passwd "$(DESTDIR)$(sysconfdir)/passwd"
	$(INSTALL) -Dm640 src/shadow "$(DESTDIR)$(sysconfdir)/shadow"
	$(INSTALL) -Dm644 src/shells "$(DESTDIR)$(sysconfdir)/shells"
	$(INSTALL) -Dm644 src/subuid "$(DESTDIR)$(sysconfdir)/subuid"
	$(INSTALL) -Dm644 src/subgid "$(DESTDIR)$(sysconfdir)/subgid"
	$(INSTALL) -Dm644 src/fstab "$(DESTDIR)$(sysconfdir)/fstab"
	$(INSTALL) -Dm644 src/group "$(DESTDIR)$(sysconfdir)/group"
	$(INSTALL) -Dm644 src/issue "$(DESTDIR)$(sysconfdir)/issue"
	$(INSTALL) -Dm644 src/hosts "$(DESTDIR)$(sysconfdir)/hosts"
	$(INSTALL) -Dm644 src/motd "$(DESTDIR)$(sysconfdir)/motd"

	ln -srf "$(DESTDIR)$(libdir)/hxs-release" "$(DESTDIR)$(sysconfdir)/hxs-release"
	ln -srf "$(DESTDIR)$(libdir)/lsb-release" "$(DESTDIR)$(sysconfdir)/lsb-release"
	ln -srf "$(DESTDIR)$(libdir)/os-release" "$(DESTDIR)$(sysconfdir)/os-release"
	ln -srf ../proc/self/mounts "$(DESTDIR)$(sysconfdir)/mtab"

dist:
	mkdir "$(DISTDIR)"
	cp -r src/ README.md VERSION Makefile LICENSE "$(DISTDIR)"
	tar czf "$(DISTFILE)" "$(DISTDIR)"
	$(RM) -r "$(DISTDIR)"

.PHONY: all install dist
