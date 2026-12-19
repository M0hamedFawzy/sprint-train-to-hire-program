# Welcome to AuraCore Boot Camp

**Subject: Getting Started with WSL and Linux Essentials**

Hi everyone,

Welcome to AuraCore Technologies! We are excited to have you join our AI & Machine Learning Boot Camp. As you prepare to work with IoT devices and connected infrastructure, we first need to get you comfortable with the operating environment used across our systems.

Linux is **open source** and is widely used on servers and connected devices. On your company-issued Windows laptop, we use the Windows Subsystem for Linux (WSL) to provide a Linux environment. You will use its **command line interface** (CLI) to work with folders and files by typing commands instead of relying only on graphical menus.

You do not need to memorise everything straight away. Follow the steps below and practise the commands as you go.

## 1. Set Up and Open WSL

Use this three-step checklist to enable and launch WSL:

1. **Open PowerShell as Administrator.** Open the Windows Start menu, search for `PowerShell`, right-click **Windows PowerShell**, and select **Run as administrator**.

2. **Install WSL.** In the PowerShell window, enter the following command and press Enter:

   ```powershell
   wsl --install
   ```

   This command enables the required Windows features and installs the default Linux distribution.

3. **Restart and launch Linux.** Restart your laptop to apply the changes. After signing in again, open **Ubuntu** from the Start menu, or open a standard terminal window and run:

   ```powershell
   wsl
   ```

   You should now be working in your Linux terminal.

## 2. Understand and Navigate the File System

Linux organises files in one directory tree rather than using Windows drive letters. The very top of this tree is the **root directory**, written as a single forward **slash** (`/`). Linux paths use `/` between directory names.

Your personal workspace is your **home directory**, usually shown as `/home/your_username`. You can also refer to it with the shortcut `~`. Store your boot camp projects and everyday working files in this directory.

Here are a few commands to help you find your way around:

- **See your current location** with `pwd` (print working directory):

  ```bash
  pwd
  ```

- **List the visible files and folders** in your current directory with `ls`:

  ```bash
  ls
  ```

- **Move to your home directory** with `cd ~`:

  ```bash
  cd ~
  ```

- **Move up one directory level** with `cd ..`:

  ```bash
  cd ..
  ```

- **Move to a particular directory** by giving its path:

  ```bash
  cd /var/log
  ```

  This example takes you to the `/var/log` directory. For your own work, return to your home directory with `cd ~`.

## 3. Show Hidden Files with `ls -a`

Some Linux files and folders are hidden from the standard `ls` listing. Their names begin with a dot, such as `.bashrc`. These often contain configuration settings, so it is useful to know how to view them.

Use **`ls -a`** to list all entries, including hidden files and folders:

```bash
ls -a
```

The `-a` option means “all”. You can also combine options: `ls -la` displays a detailed listing that includes hidden entries.

## 4. Get Help When You Need It

You are not expected to remember every command or option. Linux provides built-in documentation you can check whenever you get stuck.

### Quick syntax checks: `--help`

Add `--help` to a command for a quick summary of its syntax and available options. For example:

```bash
ls --help
```

Use `--help` when you need a quick reminder.

### Detailed manuals: `man`

Use `man` followed by a command name when you need a more detailed explanation. For example:

```bash
man ls
```

This opens the manual page for `ls`. Press **`q`** to close the manual and return to your terminal.

## 5. Keep Learning and Ask for Help

Take your time, practise these commands in your home directory, and do not worry if you need to look them up. That is part of learning to use Linux.

For help with a WSL setup issue or a command you cannot resolve, contact the Infrastructure team in **`#bootcamp-support`**. Please also read the accompanying **`security_best_practices.md`** guide before working with datasets or other sensitive files.

Best regards,  
**Elena Rostova**  
Senior Infrastructure Architect  
AuraCore Technologies
