# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    -----------------------------------------------------
#
#    This program is free software: you can redistribute
#    it and/or modify it under the terms of the
#    GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of
#    the License, or (at your option) any later version.
#
#    This program is distributed in the hope that it
#    will be useful, but WITHOUT ANY WARRANTY;
#    without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU Affero General Public License for
#    more details.
#
#    You should have received a copy of the
#    GNU Affero General Public License
#    along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

SHELL = bash
_VERSION ?= 0.0.0.0.1.1.1
_PROJECT=crash-bash
_GHPAGES_CUSTOM_DOMAIN ?= true
_DOMAIN_ROOT ?= humaninstrumentalityproject.org
_DOMAIN ?= $(_PROJECT).$(_DOMAIN_ROOT)
_GITHUB_NS ?= themartiancompany
_GHPAGES_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)
_HTTP_URL ?= https://$(_DOMAIN)
HTML_GENERATOR ?= pandoc
PREFIX ?= /usr/local
_PROJECT=crash-bash
DOC_DIR=$(DESTDIR)$(PREFIX)/share/doc/lib$(_PROJECT)
DATA_DIR=$(DESTDIR)$(PREFIX)/share/lib$(_PROJECT)
LIB_DIR=$(DESTDIR)$(PREFIX)/lib/lib$(_PROJECT)
MAN_DIR?=$(DESTDIR)$(PREFIX)/share/man
BUILD_DIR=build
BUILD_HTML_DIR=build-html

SCRIPT_FILES=\
  $(wildcard \
      $(_PROJECT)/*)
EXAMPLES_FILES=\
  $(wildcard \
      examples/*)

RST_FILES=\
  $(wildcard \
      *.rst)
MD_FILES=\
  $(wildcard \
      *.md)

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_EXE=\
  install \
    -vDm755
_INSTALL_DIR=\
  install \
    -vdm755
_MAKE_EXE=\
  chmod \
    755
_MAKE_LINK=\
  ln \
    -sv

_BUILD_TARGETS:=\
  gh-pages \
  html \
  man
_BUILD_TARGETS_ALL:=\
  all \
  $(_BUILD_TARGETS)
_CHECK_TARGETS=\
  shellcheck
_CHECK_TARGETS_ALL=\
  check \
  $(_CHECK_TARGETS)
_CLEAN_TARGETS_ALL:=\
  clean
_INSTALL_TARGETS=\
  install-$(_PROJECT) \
  install-doc \
  install-examples \
  install-man
_INSTALL_TARGETS_ALL=\
  install \
  $(_INSTALL_TARGETS)
_PREPARE_TARGETS:=\
  prepare-all \
  prepare-docs \
  prepare-man
_PREPARE_TARGETS_ALL:=\
  prepare \
  $(_PREPARE_TARGETS)
_PUBLISH_TARGETS:=\
  gh-pages \
  publish-gh-pages
_UNINSTALL_TARGETS:=\
  uninstall-man
_UNINSTALL_TARGETS_ALL:=\
  $(_UNINSTALL_TARGETS) \
  uninstall
_PHONY_TARGETS:=\
  $(_BUILD_TARGETS_ALL) \
  $(_CHECK_TARGETS_ALL) \
  $(_INSTALL_TARGETS_ALL) \
  $(_PREPARE_TARGET_ALL) \
  $(_PUBLISH_TARGET_ALL) \
  $(_UNINSTALL_TARGETS_ALL)

all: $(_BUILD_TARGETS)

clean:

	rm \
	  -rf \
	  "$(BUILD_HTML_DIR)"

check: $(_CHECK_TARGETS)

prepare-all:

	git \
	  submodule \
	  init \
	  --recursive

prepare-docs:

	git \
	  submodule \
	    update \
	      --init \
	      "docs" || \
	true

prepare-man:

	git \
	  submodule \
	    update \
	    --init \
	      "man" || \
	true

html:

	make \
	  prepare-man
	mkdir \
	  -p \
	  "$(BUILD_HTML_DIR)"
	sed \
	  "s/insert.version.here/$(_VERSION)/g" \
	  "variables.rst" > \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	_HTTP_URL="$(_HTTP_URL)"; \
	if [[ "$(_GHPAGES_CUSTOM_DOMAIN)" == "true" ]]; then \
	  _MAN_URL="$(_GHPAGES_HTTP_URL)"; \
	fi; \
	sed \
	  "s|insert.domain.here|$${_HTTP_URL}|g" \
	  -i \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	cp \
	  -r \
	  "COPYING" \
	  $(MD_FILES) \
	  $(RST_FILES) \
	  *".html" \
	  *".tags" \
	  "$(BUILD_HTML_DIR)"; \
	cp \
	  "$${PWD}/man/dark-mode.css" \
	  "$(BUILD_HTML_DIR)/dark-mode.html"; \
	for _file in *"tags.html"; do \
	  sed \
	    "s|insert.domain.here|$${_HTTP_URL}|g" \
	    -i \
	    "$(BUILD_HTML_DIR)/$${_file}"; \
	done; \
	make \
	  build-html-md-$(HTML_GENERATOR); \
	make \
	  build-html-rst-$(HTML_GENERATOR); \
	cp \
	  "$(BUILD_HTML_DIR)/README.html" \
	  "$(BUILD_HTML_DIR)/index.html"; \
	rm \
	  -vf \
	  "$${PWD}/$(BUILD_HTML_DIR)/dark-mode.html" \
	  "$${PWD}/$(BUILD_HTML_DIR)/"*.md \
	  "$${PWD}/$(BUILD_HTML_DIR)/"*.rst;

build-html-md-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(MD_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  sed \
	    "s/.md)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  sed \
	    "s/.rst)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  cat \
	    "$${PWD}/$${_file%.md}.tags" \
	    "$${PWD}/$${_file}" > \
	    "$${PWD}/$${_file%.md}.web.md"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file%.md}.web.md" \
	    -H \
	      "$${PWD}/$${_file%.md}.tags.html" \
	    -H \
	      "$${PWD}/dark-mode.html" \
	    -V \
	      title:"" \
	    -o \
	      "$${PWD}/$${_file%.md}.html"; \
	done

build-html-rst-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(DOCS_RST_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  rst2html \
	    "$${PWD}/$${_file}" \
	    "$${PWD}/$${_file%.rst}.html"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file}" \
	    -H \
	      "$${PWD}/$${_file%.rst}.tags.html" \
	    -H \
	      "$${PWD}/dark-mode.html" \
	    -o \
	      "$${PWD}/$${_file%.rst}.html"; \
	done

gh-pages:

	git \
	  clone \
	    "https://github.com/$(_GITHUB_NS)/$(_PROJECT)" \
	    --branch \
	      "gh-pages" \
	    "$(BUILD_HMTL_DIR)" || \
	true; \
	git \
	  init \
	    "$(BUILD_HTML_DIR)" \
	    --initial-branch \
	      "gh-pages" || \
	true; \
	make \
	  html
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  remote \
	    add \
	      "origin-$(_GITHUB_NS)" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)" || \
	true; \
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  pull \
	    "origin-$(_GITHUB_NS)" \
	      "gh-pages" || \
	true; \
	cd \
	  "$(BUILD_HTML_DIR)"; \
	git \
	  add \
	    "COPYING" \
	    *".html"; \
	git \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build HTML pages."

shellcheck:

	shellcheck \
	  -s \
	    "bash" \
	  $(SCRIPT_FILES) \
	  $(EXAMPLES_FILES)

install: $(_INSTALL_TARGETS)

install-doc:

	$(_INSTALL_FILE) \
	  $(MD_FILES) \
	  $(RST_FILES) \
	  -t \
	  $(DOC_DIR)

install-crash-bash:

	$(_INSTALL_DIR) \
	  "$(LIB_DIR)"
	$(_INSTALL_EXE) \
	  "$(_PROJECT)/$(_PROJECT)" \
	  "$(LIB_DIR)"

install-examples:

	$(_INSTALL_DIR) \
	  "$(DATA_DIR)/examples"
	$(_INSTALL_EXE) \
	  "examples/ahno" \
	  "$(DATA_DIR)/examples"

install-man:

	make \
	  prepare
	cd \
	  "man"; \
	make \
	  "install-man"

publish: publish-gh-pages

publish-gh-pages:

	make \
	  "gh-pages"; \
	cd \
	  "$(BUILD_HTML_DIR)"; \
	git \
	  push \
	    "origin-$(_GITHUB_NS)" \
	    "gh-pages" \
	    --force

uninstall: uninstall-man

uninstall-man:

	make \
	  prepare
	cd \
	  "man"; \
	make \
	  uninstall-man

.PHONY: $(_PHONY_TARGETS)
