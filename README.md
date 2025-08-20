# Get Next Line

A function that reads a file line by line, similar to the standard C library function `getline`.

## Description

Get Next Line is a function that reads a file descriptor line by line, returning each line as a dynamically allocated string. It's designed to be efficient and handle various edge cases while maintaining a clean interface.

## Features

- **Line-by-Line Reading**: Reads one line at a time from a file descriptor
- **Dynamic Memory Allocation**: Automatically allocates memory for each line
- **Buffer Management**: Efficient buffer handling for optimal performance
- **Multiple File Descriptors**: Can handle multiple files simultaneously
- **Error Handling**: Robust error handling for various scenarios
- **Configurable Buffer Size**: Adjustable buffer size via macro definition

## Function Signature

```c
char *get_next_line(int fd);
```

### Parameters
- `fd`: File descriptor to read from

### Returns
- `char *`: Pointer to the line read (dynamically allocated)
- `NULL`: On error or end of file

## Usage

### Basic Example

```c
#include "get_next_line.h"
#include <fcntl.h>

int main(void)
{
    int fd = open("file.txt", O_RDONLY);
    char *line;
    
    if (fd == -1)
        return (1);
    
    // Read file line by line
    while ((line = get_next_line(fd)) != NULL)
    {
        printf("Line: %s", line);
        free(line);  // Don't forget to free memory
    }
    
    close(fd);
    return (0);
}
```

### Multiple Files Example

```c
#include "get_next_line.h"
#include <fcntl.h>

int main(void)
{
    int fd1 = open("file1.txt", O_RDONLY);
    int fd2 = open("file2.txt", O_RDONLY);
    char *line1, *line2;
    
    if (fd1 == -1 || fd2 == -1)
        return (1);
    
    // Read from both files alternately
    while ((line1 = get_next_line(fd1)) != NULL || 
           (line2 = get_next_line(fd2)) != NULL)
    {
        if (line1)
        {
            printf("File1: %s", line1);
            free(line1);
        }
        if (line2)
        {
            printf("File2: %s", line2);
            free(line2);
        }
    }
    
    close(fd1);
    close(fd2);
    return (0);
}
```

### Standard Input Example

```c
#include "get_next_line.h"
#include <unistd.h>

int main(void)
{
    char *line;
    
    printf("Enter lines (Ctrl+D to end):\n");
    
    // Read from standard input
    while ((line = get_next_line(STDIN_FILENO)) != NULL)
    {
        printf("You entered: %s", line);
        free(line);
    }
    
    return (0);
}
```

## Configuration

### Buffer Size

The buffer size can be configured by defining `BUFFER_SIZE` before including the header:

```c
#define BUFFER_SIZE 1024
#include "get_next_line.h"
```

If not defined, a default value is used (in this implementation: 4200000).

## Project Structure

```
GetNextLine/
├── get_next_line.h       # Header file with function declarations
├── get_next_line.c       # Main get_next_line implementation
├── get_next_line_utils.c # Utility functions
└── Makefile (if present)
```

## Function Details

### get_next_line
```c
char *get_next_line(int fd);
```
- **Parameters**: 
  - `fd`: File descriptor to read from
- **Returns**: 
  - Pointer to dynamically allocated string containing the line
  - NULL on error or end of file
- **Description**: Reads one line from the file descriptor

### Utility Functions

The implementation includes several utility functions:

#### ft_strlen
```c
size_t ft_strlen(const char *s);
```
Returns the length of a string.

#### ft_strchr
```c
char *ft_strchr(const char *s, int c);
```
Finds the first occurrence of a character in a string.

#### ft_strdup
```c
char *ft_strdup(const char *s1);
```
Duplicates a string with dynamic memory allocation.

#### ft_substr
```c
char *ft_substr(const char *str, unsigned int start, size_t len);
```
Extracts a substring from a string.

#### ft_strjoin
```c
char *ft_strjoin(const char *str_f, const char *str_s);
```
Concatenates two strings with dynamic memory allocation.

## Algorithm

The function uses a static buffer to efficiently read from the file:

1. **Buffer Management**: Uses a static buffer to store data between calls
2. **Line Detection**: Searches for newline characters in the buffer
3. **Memory Allocation**: Dynamically allocates memory for each line
4. **Buffer Update**: Updates the buffer to remove processed data
5. **File Reading**: Reads more data when the buffer is empty

## Error Handling

The function handles various error cases:
- **Invalid File Descriptor**: Returns NULL
- **Memory Allocation Failures**: Returns NULL
- **Read Errors**: Returns NULL
- **End of File**: Returns NULL

## Memory Management

- **Dynamic Allocation**: Each line is dynamically allocated
- **User Responsibility**: User must free the returned pointer
- **Buffer Management**: Internal buffer is managed automatically
- **Memory Leaks**: Proper cleanup prevents memory leaks

## Performance Considerations

- **Efficient Reading**: Uses buffered I/O for better performance
- **Minimal Memory Usage**: Only allocates memory for actual lines
- **Buffer Reuse**: Reuses buffer between calls
- **Optimal Buffer Size**: Configurable buffer size for different use cases

## Testing

The function can be tested with various scenarios:

### Basic Functionality
```c
// Test with regular file
int fd = open("test.txt", O_RDONLY);
char *line = get_next_line(fd);
assert(line != NULL);
free(line);
close(fd);
```

### Edge Cases
```c
// Test with empty file
int fd = open("empty.txt", O_RDONLY);
char *line = get_next_line(fd);
assert(line == NULL);  // Should return NULL for empty file
close(fd);

// Test with invalid file descriptor
char *line = get_next_line(-1);
assert(line == NULL);  // Should return NULL for invalid fd
```

### Multiple Files
```c
// Test with multiple file descriptors
int fd1 = open("file1.txt", O_RDONLY);
int fd2 = open("file2.txt", O_RDONLY);

char *line1 = get_next_line(fd1);
char *line2 = get_next_line(fd2);

// Both should work independently
assert(line1 != NULL || line2 != NULL);

free(line1);
free(line2);
close(fd1);
close(fd2);
```

## Dependencies

- **Standard C Library**: For basic operations
- **unistd.h**: For read system call
- **stdlib.h**: For memory allocation
- **string.h**: For string operations

## Limitations

- **Single Line**: Reads only one line per call
- **Memory Management**: User must free returned pointers
- **File Descriptor**: Requires valid file descriptor
- **Buffer Size**: Limited by BUFFER_SIZE configuration


