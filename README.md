# Linux User Management Script

A Bash script that automates common Linux user and group management tasks — create users, assign groups, set passwords, and remove accounts — all from a simple interactive menu.

> Environment: RHEL 9.6 on VMware Workstation

---

## What It Does

| Feature | Commands Used | Description |
|---|---|---|
| Create user | `useradd`, `passwd` | Adds a new user with home directory |
| Delete user | `userdel -r` | Removes user and their home directory |
| Create group | `groupadd` | Creates a new group |
| Add user to group | `usermod -aG` | Assigns user to a secondary group |
| List all users | `cat /etc/passwd` | Displays all system users |
| List all groups | `cat /etc/group` | Displays all system groups |
| Check user info | `id`, `groups` | Shows UID, GID, and group membership |
| Lock/unlock user | `usermod -L / -U` | Disables or re-enables a user account |

---

## How to Run

**1. Clone the repo**
```bash
git clone https://github.com/gouthamkalal12/linux-user-management-script.git
cd linux-user-management-script
```

**2. Make it executable**
```bash
chmod +x user_management.sh
```

**3. Run as root or with sudo**
```bash
sudo ./user_management.sh
```

> Note: User management operations require root privileges on RHEL 9.6.

---

## Sample Output

```
=========================================
   Linux User Management Script
=========================================
Date: Mon 22 Jun 2026 11:00:00 IST
Host: rhel9-lab.localdomain

Select an option:
1. Create User
2. Delete User
3. Create Group
4. Add User to Group
5. List All Users
6. List All Groups
7. Check User Info
8. Lock User Account
9. Unlock User Account
0. Exit

Enter choice: 1

Enter username to create: john
Enter password for john: ********

Creating user: john...
User john created successfully.
Home directory: /home/john

=========================================

Enter choice: 4

Enter username: john
Enter group name: developers

Adding john to group developers...
john successfully added to developers.

Verify: uid=1001(john) gid=1001(john) groups=1001(john),1002(developers)

=========================================
```

---

## Skills Demonstrated

- Bash scripting (menus, functions, input handling)
- Linux user and group administration
- RHEL 9.6 user management commands (`useradd`, `usermod`, `userdel`, `groupadd`)
- Understanding of `/etc/passwd`, `/etc/shadow`, `/etc/group`
- Privilege management with `sudo`
- Account security (locking/unlocking users)

---

## Planned Improvements

- [ ] Add password expiry policy using `chage`
- [ ] Bulk user creation from a CSV file
- [ ] Log all actions to `/var/log/user_management.log`
- [ ] Add sudo privilege assignment option
- [ ] Input validation and error handling improvements
- [ ] Generate user audit report

---

## Author

**Shiva Chandra Goutham Kalal**  
Linux Administrator Aspirant | Pune, India  
[GitHub](https://github.com/gouthamkalal12)

---

*Built as part of RHCSA preparation and Linux portfolio development.*  
*Environment: RHEL 9.6 | VMware Workstation | Bash*

