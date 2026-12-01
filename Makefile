# ACR Setup Engineer skill — common developer tasks.
# Requires: Python 3, git. Works on Mac, Linux, WSL, and on Windows from both Git Bash and
# PowerShell/cmd — recipes avoid shell-specific syntax because make picks cmd.exe when invoked
# from PowerShell. Tested against GNU Make 3.81, so no make >= 4.0 features (e.g. `$(file <...)`).
# Dev/test dependencies (PyYAML): pip install -r requirements-dev.txt
#
# Targets:
#   make test        run the full test suite
#   make charts      regenerate every car chart (power/torque only)
#   make extract     everything that reads the installed game, in order
#   make extract-version     write the installed game's version into GAME_VERSION
#   make check-game-version  abort unless GAME_VERSION matches the installed game
#   make extract-catalogs    rebuild every car template's parameters block (checks the version first)
#   make extract-setups      rebuild every car's bundled default setups (checks the version first)
#   make charts-power        power/torque curves, and each template's engine_curve block
#   make skill       rebuild dist/acr-setup-engineer-<version>.skill (commit changes first)
#   make check-skill verify the .skill file's entries + that the filename version matches VERSION inside
#   make release     create a GitHub draft release with the .skill file attached (edit TAG first)
#   make clean       remove dist/
#   make all         test + skill (default)

TAG ?= v0.1.0
VERSION_FILE := .claude/skills/acr-setup-engineer/VERSION

# Optional override for the installed game's Paks directory, used by extract-version (and
# passed through wherever a maintainer tool needs the game files but the default Steam path
# doesn't apply).
PAKS ?=
PAKS_FLAG = $(if $(PAKS),--paks "$(PAKS)",)

# Version baked into the .skill filename. Read from HEAD rather than the working tree because
# `skill` archives HEAD — so the filename always matches the VERSION file *inside* the archive.
# Recursively expanded (=, not :=) so `release` sees the tag that stamp-version just committed,
# rather than the value from when make started.
#
# Done in Python, not shell: make picks its own shell, and on Windows that is cmd.exe when make is
# invoked from PowerShell — where `2>/dev/null` and `||` are not valid and silently yield "dev".
# Python is already a hard dependency, and this one-liner has no shell metacharacters.
SKILL_VERSION = $(shell python -c "import subprocess as s; r = s.run(['git','show','HEAD:$(VERSION_FILE)'], capture_output=True, text=True); print(r.stdout.strip() or 'dev')")
SKILL_FILE = dist/acr-setup-engineer-$(SKILL_VERSION).skill

.PHONY: all test skill check-skill release stamp-version clean charts charts-power \
        extract extract-version check-game-version extract-catalogs extract-setups

all: test skill

test:
	python -m unittest discover -s tests -v

# The .skill file is what claude.ai takes under Customize -> Skills: a ZIP archive with the skill
# folder at its top and files only (build_skill.py). claude.ai no longer takes a file named .zip.
skill:
	python build_skill.py $(SKILL_FILE)

check-skill:
	python check_skill.py $(SKILL_FILE)

clean:
	python -c "import shutil; shutil.rmtree('dist', ignore_errors=True)"

# Chart regeneration. Reads the installed game's pak files, so it only runs on a machine with
# Assetto Corsa Rally; pass --paks if it is not at the default Steam location. Re-run after a
# game update, then read the diff. The gearing and final-drive charts moved to the ACR Car Lab
# web tool (built in the acr-car-lab repo); only the power/torque chart still renders here.
charts: charts-power

charts-power:
	python tools/torque-curves/extract_torque_curves.py

# Writes the installed game's version into the skill's GAME_VERSION file. First step of
# `make extract`; every bundled file is stamped with this version.
extract-version:
	python tools/car-catalog/write_game_version.py $(PAKS_FLAG)

# Aborts unless GAME_VERSION already matches the installed game. Both extractors stamp their
# output with GAME_VERSION, so running one on its own after a game update would write files
# labelled with the previous version. `extract` runs `extract-version` first, so the check passes
# there; run alone, this is what tells you to run `make extract-version`.
check-game-version:
	python tools/car-catalog/write_game_version.py --check $(PAKS_FLAG)

# Rebuilds every bundled car template's `parameters:` block from the game files.
extract-catalogs: check-game-version
	python tools/car-catalog/extract_car_catalog.py $(PAKS_FLAG)

# Rebuilds every car's bundled default setups (car-setups/*.yaml) from the game files.
extract-setups: check-game-version
	python tools/car-catalog/extract_default_setups.py $(PAKS_FLAG)

# Everything that reads the installed game, in order: version first (every file is stamped with
# it), then catalogs, default setups, power/torque charts. Re-run after a game update, read the
# diff, run `make test`, commit. The ACR Car Lab site is rebuilt from its own repo (acr-car-lab,
# tools/car-lab), which imports this repo's readers. `extract-version` runs before the two extractors,
# so their `check-game-version` prerequisite always passes here — `.NOTPARALLEL` keeps that order
# under `make -j` too, since the check would otherwise race the write.
.NOTPARALLEL:
extract: extract-version extract-catalogs extract-setups charts-power

# Stamps the release tag into VERSION and commits it, so the .skill file (built from HEAD's
# committed tree, not from a tag ref) self-reports the released version instead of "dev".
stamp-version:
	python -c "open(r'$(VERSION_FILE)', 'w', newline='\n').write('$(TAG)\n')"
	git add $(VERSION_FILE)
	git commit -m "release: stamp VERSION to $(TAG)"

release: stamp-version test skill
	git tag $(TAG)
	git push origin main $(TAG)
	gh release create $(TAG) $(SKILL_FILE) \
	  --title "$(TAG)" \
	  --notes-file RELEASE_NOTES.md \
	  --draft
