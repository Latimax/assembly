# Digit Sum Assembly Program - WSL Execution Guide

This document provides a comprehensive guide on how to assemble, link, and execute the digit_sum.asm program using Windows Subsystem for Linux (WSL).

## Overview

The program (`digit_sum.asm`) is written in x86-64 assembly language and performs the following tasks:
1. Extracts digits from a registration number string ("U21DLCS10083")
2. Sums the extracted digits
3. Displays the result as a formatted message

## Prerequisites

Before proceeding, ensure you have the following installed:

### 1. Windows Subsystem for Linux (WSL)

If you don't have WSL installed, follow these steps:

**For Windows 10 version 1903+ or Windows 11:**
1. Open PowerShell as Administrator
2. Run: `wsl --install`
3. This will install the default Ubuntu distribution
4. Restart your computer when prompted

**Alternative manual installation:**
1. Enable WSL feature: `dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart`
2. Enable Virtual Machine Platform: `dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart`
3. Restart your computer
4. Install a Linux distribution from Microsoft Store (e.g., Ubuntu)

### 2. NASM (Netwide Assembler) and Linker

Inside your WSL distribution, install the necessary tools:

```bash
# Update package list
sudo apt update

# Install NASM assembler
sudo apt install nasm

# Install linker (ld) - part of binutils
sudo apt install binutils
```

## Project Structure

```
assembly/
├── digit_sum.asm    # Assembly source code
└── README.md        # This documentation
```

## Step-by-Step Execution Guide

### Step 1: Launch WSL

1. Open Start menu and search for "Ubuntu" (or your installed distribution)
2. Click to launch the WSL terminal
3. You should see a bash prompt similar to: `username@hostname:~$`

### Step 2: Navigate to Project Directory

Assuming your project is located at `C:\Users\Latimax\Desktop\Project\assembly`:

```bash
# Change to the C: drive mount point in WSL
cd /mnt/c

# Navigate to your project directory
cd Users/Latimax/Desktop/Project/assembly

# Verify you're in the correct directory
ls -la
# You should see digit_sum.asm and README.md listed
```

### Step 3: Assemble the Code

Use NASM to assemble the assembly code into an object file:

```bash
nasm -f elf64 digit_sum.asm -o digit_sum.o
```

**Explanation:**
- `nasm`: The Netwide Assembler command
- `-f elf64`: Specifies the output format as ELF64 (Executable and Linkable Format 64-bit)
- `digit_sum.asm`: Input assembly source file
- `-o digit_sum.o`: Output object file name

**Expected output:** No output if successful. Check for the created object file:
```bash
ls -la digit_sum.o
```

### Step 4: Link the Object File

Use the linker to create an executable from the object file:

```bash
ld digit_sum.o -o digit_sum
```

**Explanation:**
- `ld`: The GNU linker command
- `digit_sum.o`: Input object file
- `-o digit_sum`: Output executable file name

**Expected output:** No output if successful. Check for the created executable:
```bash
ls -la digit_sum
# Note: The executable won't have a file extension in Linux
```

### Step 5: Set Execute Permissions (if needed)

In some cases, you may need to explicitly set execute permissions:

```bash
chmod +x digit_sum
```

### Step 6: Execute the Program

Run the compiled program:

```bash
./digit_sum
```

**Expected output:**
```
The sum of the digits in U21DLCS10083 is: 19
```

## Understanding the Program

The program works as follows:

1. **Data Section:**
   - `regNo`: Contains the registration number string "U21DLCS10083" (null-terminated)
   - `msg`: Contains the prefix message "The sum of the digits in U21DLCS10083 is: "
   - `newline`: Contains a line feed character (ASCII 10)

2. **BSS Section:**
   - `digitSum`: Reserve space for a 64-bit integer to hold the sum
   - `buffer`: Reserve space for converting the number to ASCII string

3. **Text Section (Code):**
   - `_start`: Entry point
   - **Scanning Loop:** Iterates through each character in `regNo`
     - Checks if character is a digit (between '0' and '9')
     - If digit, converts from ASCII to numeric value and adds to `digitSum`
   - **Display Result:**
     - Prints the prefix message using `sys_write`
     - Converts `digitSum` to ASCII string
     - Prints the result
     - Prints a newline
     - Exits using `sys_exit`

## Troubleshooting

### Common Issues and Solutions:

#### 1. "nasm: command not found"
**Solution:** Install NASM:
```bash
sudo apt install nasm
```

#### 2. "ld: command not found"
**Solution:** Install binutils:
```bash
sudo apt install binutils
```

#### 3. Permission denied when executing
**Solution:** Set execute permission:
```bash
chmod +x digit_sum
```

#### 4. File not found errors
**Solution:** Verify you're in the correct directory:
```bash
pwd
ls -la
```
Ensure the files exist in your current directory.

#### 5. Segmentation fault when running
**Solution:** Check that:
- You assembled with `-f elf64` (not `-f win64` or other format)
- You linked correctly with `ld`
- The source code is intact and unmodified

## Alternative Build Method (Using Makefile)

For convenience, you can create a simple Makefile:

```makefile
# Makefile for digit_sum assembly program
all: digit_sum

digit_sum: digit_sum.o
	ld digit_sum.o -o digit_sum

digit_sum.o: digit_sum.asm
	nasm -f elf64 digit_sum.asm -o digit_sum.o

clean:
	rm -f digit_sum.o digit_sum

.PHONY: all clean
```

Then build with:
```bash
make
```

And clean with:
```bash
make clean
```

## WSL-Specific Notes

### File System Access
- Windows files are accessible under `/mnt/c/` (for C: drive)
- Avoid mixing Windows and Linux tools on the same files
- For best performance, keep your project files in the Linux filesystem (e.g., in your home directory)

### Copying Files Between Windows and WSL
- From Windows to WSL: Copy to `/mnt/c/your/path/`
- From WSL to Windows: Copy from `/mnt/c/your/path/`

### Running Windows Executables from WSL
You can run Windows executables from WSL by using their full path or if they're in PATH:
```bash
/notepad.exe
```

## Conclusion

You have successfully assembled, linked, and executed an x86-64 assembly program using WSL. This process demonstrates the traditional assembly workflow:
1. **Edit** → Write assembly code (.asm)
2. **Assemble** → Convert to object file (.o) with NASM
3. **Link** → Create executable with linker (ld)
4. **Execute** → Run the program and observe output

The program calculated that the sum of digits in "U21DLCS10083" is 19 (2+1+1+0+0+8+3 = 19).

For further learning, consider modifying the program to:
- Work with different input strings
- Handle larger numbers
- Implement additional operations on the extracted digits