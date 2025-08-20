#!/bin/bash

# Get Next Line Startup Script

echo "=== Get Next Line Startup Script ==="
echo "Building Get Next Line..."

# Check if we're in the right directory
if [ ! -f "get_next_line.h" ]; then
    echo "Error: get_next_line.h not found. Please run this script from the GetNextLine directory."
    exit 1
fi

echo "Get Next Line project found!"
echo ""
echo "This is a function library, not a standalone program."
echo ""
echo "To use get_next_line in your projects:"
echo ""
echo "1. Include the header:"
echo "   #include \"get_next_line.h\""
echo ""
echo "2. Compile with the source files:"
echo "   gcc -c your_file.c get_next_line.c get_next_line_utils.c"
echo "   gcc your_file.o get_next_line.o get_next_line_utils.o -o your_program"
echo ""
echo "3. Or create a library:"
echo "   ar rcs libgnl.a get_next_line.o get_next_line_utils.o"
echo "   gcc your_file.c -L. -lgnl -o your_program"
echo ""
echo "Function signature:"
echo "   char *get_next_line(int fd);"
echo ""
echo "Example usage:"
echo "   int fd = open(\"file.txt\", O_RDONLY);"
echo "   char *line = get_next_line(fd);"
echo "   printf(\"%s\", line);"
echo "   free(line);"
echo "   close(fd);"
echo ""
echo "Configuration:"
echo "   #define BUFFER_SIZE 1024  // Before including header"
echo "   #include \"get_next_line.h\""
echo ""
echo "Features:"
echo "   - Line-by-line file reading"
echo "   - Multiple file descriptor support"
echo "   - Dynamic memory allocation"
echo "   - Configurable buffer size"
echo "   - Robust error handling" 