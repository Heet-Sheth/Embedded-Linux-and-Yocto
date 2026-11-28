# Homework Notes: Cross-Compiled C Application and Shared Library

## 1. Compiler Flags & Shared Library Build (Checkpoint 2)
* **Which compiler flag is required for shared library objects?**
  `-fPIC` (Position-Independent Code) is required when compiling `message.c` into `message.o`.
* **Why is it required?**
  Shared libraries (`libmessage.so`) can be loaded into a process's virtual address space at arbitrary base addresses at runtime (especially under ASLR). Compiling with `-fPIC` ensures the generated machine instructions use PC-relative addressing and resolve external symbols/global data through the Global Offset Table (GOT) and Procedure Linkage Table (PLT) rather than relying on hardcoded absolute memory addresses.

---

## 2. Target Architecture & Cross-Compilation Verification (Checkpoint 3)
* **Output of `file hello libmessage.so`:**
  ```text
  hello:         ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-aarch64.so.1, BuildID[sha1]=78669a952591fceff2f22df00533cbf8b51eba86, for GNU/Linux 3.7.0, not stripped
  libmessage.so: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, BuildID[sha1]=efc5a71f99c241c2823f401eebfbc26eb750ee9d, not stripped