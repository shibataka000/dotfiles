# dotfiles

## Install

```bash
# Make symbolic links.
make install

# Update bashrc.
echo ". $(pwd)/.bashrc" >> ${HOME}/.bashrc

# Update gitconfig.
$ cat <<EOF >> ${HOME}/.gitconfig
[include]
	path = $(pwd)/.gitconfig
EOF
```
