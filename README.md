# Check Tools

A simple utility to check available development tools and their versions on your system.

## Description

This script checks for the presence and versions of common development tools including:

- **Version Control**: Git
- **Programming Languages**: Python, Node.js, Go, Rust, Java, Ruby
- **Package Managers**: npm, pip
- **Build Tools**: Make, CMake, Gradle, Maven
- **Container Tools**: Docker, Docker Compose, kubectl
- **Editors**: Vim, Nano, VS Code
- **Database Tools**: MySQL, PostgreSQL, MongoDB, Redis
- **Utilities**: curl, wget, jq, tmux, screen

## Usage

Simply run the script:

```bash
./check-tools.sh
```

Or if not executable:

```bash
bash check-tools.sh
```

## Output

The script provides a color-coded output:
- ✓ (green) indicates the tool is installed with its version
- ✗ (red) indicates the tool is not found

## Requirements

- Bash shell
- No additional dependencies required

## License

MIT
