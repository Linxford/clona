# Linux wget Binary

Place the `wget` binary file in this directory.

## Download or Build wget for Linux

### Option 1: Copy from system
```bash
cp $(which wget) ./wget
chmod +x ./wget
```

### Option 2: Build static binary
```bash
wget https://ftp.gnu.org/gnu/wget/wget-latest.tar.gz
tar -xzf wget-latest.tar.gz
cd wget-*
./configure --enable-static
make
cp src/wget ../wget
```

## Required Files
- `wget` - The main executable (must be executable)

## License
wget is distributed under the GNU General Public License (GPL).
Make sure to include the GPL license with your application.