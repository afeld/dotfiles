#!/bin/bash
set -e

cd "$(dirname "$0")"

command_exists () {
  type "$1" &> /dev/null ;
}

if ! command_exists brew; then
  echo "Installing brew..."
  # https://brew.sh/#install
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
  echo "...brew installed"
fi

if ! command_exists uvx; then
  brew install uv
fi

# https://docs.ansible.com/projects/ansible/latest/installation_guide/intro_installation.html#pipx-install
exec uvx \
  --with 'ansible==15.*' \
  --from ansible-core \
  ansible-playbook -i localhost, install.yml
