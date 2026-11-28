echo "Load /d/Users/$USERNAME/.bash_profile"

# ...Settings (environment variables)...

# Load other file
if [ -f ~/.bashrc ]; then
  source ~/.bashrc
fi
