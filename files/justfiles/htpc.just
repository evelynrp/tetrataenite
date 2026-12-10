# Toggle logging in automatically to Plasma Bigscreen as the current user
toggle-htpc-autologin:
    #!/usr/bin/bash
    set -euo pipefail
    conf=/etc/sddm.conf.d/50-tetrataenite-autologin.conf
    if [[ -f "${conf}" ]]; then
        sudo rm -f "${conf}"
        echo "Automatic login is now disabled"
        exit 0
    fi
    sudo mkdir -p /etc/sddm.conf.d
    printf '[Autologin]\nUser=%s\n' "${USER}" | sudo tee "${conf}" >/dev/null
    echo "${USER} will now be logged in to Plasma Bigscreen automatically at boot"
