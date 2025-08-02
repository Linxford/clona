# macOS wget Binary

Place the `wget` binary file in this directory.

## Download or Build wget for macOS

### Option 1: Copy from Homebrew
```bash
brew install wget
cp $(which wget) ./wget
chmod +x ./wget
```

### Option 2: Download pre-built binary
Download from GNU FTP: https://ftp.gnu.org/gnu/wget/

## Required Files
- `wget` - The main executable (must be executable)

## License
wget is distributed under the GNU General Public License (GPL).
Make sure to include the GPL license with your application.