#!/bin/bash
# Creates one employee on Ubuntu: groups, folders and the user.
# Run: sudo bash ./onboard.sh a.test warehouse

login=$1        # first word after the script name
role=$2         # second word: office or warehouse

if [ -z "$login" ] || { [ "$role" != "office" ] && [ "$role" != "warehouse" ]; }; then
    echo "Usage: sudo bash ./onboard.sh LOGIN office|warehouse"
    exit 1
fi

# 1. Groups and folders. Only members of the group can open the folder.
for r in office warehouse; do
    if getent group "$r" > /dev/null; then
        echo "group $r already exists"
    else
        groupadd "$r" || exit 1
        echo "group $r created"
    fi

    if [ -d "/srv/jol/$r" ]; then
        echo "folder /srv/jol/$r already exists"
    else
        install -d -m 2770 -g "$r" "/srv/jol/$r" || exit 1
        echo "folder /srv/jol/$r created"
    fi
done

# 2. User
if id "$login" > /dev/null 2>&1; then
    echo "user $login already exists"
else
    useradd -m -s /bin/bash -G "$role" "$login" || exit 1
    echo "user $login created, set the password for Ubuntu:"
    until passwd "$login"; do echo "Try again"; done
fi

# 3. Check: what this user can open
id "$login"
for r in office warehouse; do
    if runuser -u "$login" -- test -r "/srv/jol/$r"; then
        echo "$login can open /srv/jol/$r"
    else
        echo "$login can NOT open /srv/jol/$r"
    fi
done
