"""Build the uploadable `.skill` file from HEAD's committed skill folder.

    python build_skill.py dist/acr-setup-engineer-<version>.skill

A `.skill` file is what claude.ai takes under Customize -> Skills. It is a ZIP archive with the
skill folder at its top, named after the skill, and files only (no directory entries): the layout
Anthropic's own packager writes (skill-creator, scripts/package_skill.py).

The files come from HEAD, not from the working tree, so an uncommitted edit never ships and the
VERSION inside is the committed one.
"""
import io
import os
import subprocess
import sys
import tarfile
import zipfile

NAME = 'acr-setup-engineer'
SKILL_DIR = f'.claude/skills/{NAME}'


def build(out):
    tar = subprocess.run(['git', 'archive', '--format=tar', f'HEAD:{SKILL_DIR}'],
                         check=True, capture_output=True).stdout
    os.makedirs(os.path.dirname(out) or '.', exist_ok=True)
    count = 0
    with tarfile.open(fileobj=io.BytesIO(tar)) as src, \
            zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as dst:
        for member in src.getmembers():
            if member.isfile():
                dst.writestr(f'{NAME}/{member.name}', src.extractfile(member).read())
                count += 1
    return count


if __name__ == '__main__':
    if len(sys.argv) != 2 or not sys.argv[1].endswith('.skill'):
        print('usage: python build_skill.py <output>.skill', file=sys.stderr)
        sys.exit(2)
    print(f'Built {sys.argv[1]} ({build(sys.argv[1])} files)')
