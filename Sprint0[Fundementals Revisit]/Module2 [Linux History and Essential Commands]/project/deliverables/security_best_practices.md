# AuraCore Trainee Guide: File System Security & Best Practices

Welcome to the security section of your onboarding. As you begin working with Linux, IoT datasets, and training scripts, it is important to understand who can access your files and where your work should be stored.

Linux is **open source** and includes a permission system that helps control access to files and directories. The commands and guidelines below will help you check those permissions and keep your work in the right place.

## 1. View Permissions with `ls -l`

In the command line interface, use `ls -l` to display a detailed listing of the files and directories in your current location:

```bash
ls -l
```

The output includes a permission string at the far left. For example:

```text
-rw-r--r-- 1 trainee trainee 4096 Oct 12 10:00 sensor_data.csv
drwxr-xr-x 2 trainee trainee 4096 Oct 12 10:05 models
```

The first character identifies the item type, and the next nine characters show permissions in three groups:

```text
-rwxr-xr-x
 ||| ||| |||
 owner group others
```

- **First character — item type:** `-` means a regular file; `d` means a directory.
- **Characters 2–4 — owner:** permissions for the user who owns the item.
- **Characters 5–7 — group:** permissions for users in the item's group.
- **Characters 8–10 — others:** permissions for all other users.

The permission letters mean:

- **`r` — read:** for a file, allows its contents to be read; for a directory, allows its entries to be listed.
- **`w` — write:** for a file, allows its contents to be changed; for a directory, allows entries to be created, removed, or renamed, subject to the other access rules.
- **`x` — execute/traverse:** for a file, allows it to be run as a program or script; for a directory, allows users to enter or pass through it and access items inside when the relevant permissions allow it.
- **`-` — permission not granted:** the corresponding right is not available to that group.

### Reading the examples

In `-rw-r--r--` for `sensor_data.csv`:

- The first `-` tells you it is a regular file.
- The owner has `rw-` — read and write access, but not execute access.
- The group has `r--` — read access only.
- Others also have `r--` — read access only.

In `drwxr-xr-x` for the `models` directory:

- The first `d` tells you it is a directory.
- The owner has `rwx` — can list the directory, make changes to its entries, and enter it.
- The group and others have `r-x` — can list and enter the directory, but cannot create, remove, or rename its entries.

Checking `ls -l` before sharing or using a file helps you understand which users may be able to access it. Do not assume a file is private just because it is inside a folder; check its permissions and follow company policy.

## 2. Store Sensitive Data in Your `/home` Directory

Linux uses one directory tree. The top-level directory is called **root** and is represented by a single forward **slash** (`/`). Other directories, including `/home`, sit underneath it. The root directory (`/`) is not the same thing as the administrator account, which is also commonly called `root`.

Each trainee has a personal home directory, usually located at:

```bash
/home/your_username
```

You can use `~` as a shortcut for your own home directory. This is your designated workspace for boot camp projects, datasets, scripts, and training models.

### Security guideline: Keep sensitive data in your home directory

**You must store sensitive data, IoT datasets, and training models within your own `/home/your_username` directory. Do not store them directly in the root directory (`/`) or in system-level directories.**

This is important for two main reasons:

1. **User ownership and access control:** Your home directory is the personal workspace associated with your Linux user account. Keeping your work there makes file ownership and permissions easier to manage and helps keep your data separate from system files and other users' work. Always check permissions with `ls -l`; a home directory is the correct place for your work, but you should still protect sensitive files with appropriate permissions.
2. **System stability:** Directories such as `/bin`, `/etc`, and `/var` contain files and settings used by the operating system and its services. Saving or changing training files there can cause confusion, require administrator privileges, or accidentally affect the WSL environment.

Files outside `/home` are not automatically public, but system directories are not the right place for your personal or sensitive training data. Keeping your work in your home directory reduces the risk of accidental changes to important system files and follows AuraCore's data-storage guidance.

When you open your WSL terminal, use `pwd` to check where you are. If you are not in your home directory, return there with:

```bash
cd ~
```

Keep your work in your designated workspace, check permissions before sharing files, and contact the Infrastructure team in **`#bootcamp-support`** if you are unsure where something should be stored.
