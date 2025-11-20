bits 64
;   The ELF file header
;   This appears at the start of every ELF file
;   Magic number and other info
db                                  0x7f, 'ELF'                                             ;   Magic number
ENTRY:
;   [UNUSED] File class byte index (64-bit objects)
;   [UNUSED] Data encoding byte index (2's complement, little endian)
;   [UNUSED] File version byte index (Value must be Current version)
;   [UNUSED] OS ABI identification (UNIX System V ABI)
    mov                             al, 60                                                  ;   sys_exit
    ;   Exit code (rdi) is 0
    syscall                                                                                 ;   Invoke kernel
db                                  0                                                       ;   [UNUSED] ABI version
times                               7 db 0                                                  ;   [UNUSED] Byte index of padding bytes
dw                                  2                                                       ;   Object file type (Executable file)
dw                                  62                                                      ;   Architecture (AMD x86-64 architecture)
dd                                  0                                                       ;   [UNUSED] Object file version
dq                                  ENTRY + 0x10000                                         ;   Entry point virtual address
dq                                  Elf64_Phdr                                              ;   Program header table file offset
dq                                  0                                                       ;   [UNUSED] Section header table file offset
dd                                  0                                                       ;   [UNUSED] Processor-specific flags
dw                                  0                                                       ;   [UNUSED] ELF header size in bytes
dw                                  0x38                                                    ;   Program header table entry size
dw                                  1                                                       ;   Program header table entry count
Elf64_Phdr:                                                                                 ;   Program segment header
	dd                              1                                                       ;   [UNUSED] Section header table entry size & [UNUSED] Section header table entry count | Segment type (Program interpreter)
	dw                              7                                                       ;   [UNUSED] Section header string table index | [UNUSED] Segment flags (Segment is readable)
    dw								0
    dq                              0                                                       ;   Segment file offset
    dq                              0x10000                                                 ;   Segment virtual address
    dq                              0                                                       ;   [UNUSED] Segment physical address
    dq                              PT_LOAD_SIZE                                            ;   Segment size in file
    dq                              PT_LOAD_SIZE                                            ;   Segment size in memory
    dq                              0                                                       ;   [UNUSED] Segment alignment
Elf64_Phdr_SIZE                     equ $ - Elf64_Phdr
PT_LOAD_SIZE                        equ $ - $$
