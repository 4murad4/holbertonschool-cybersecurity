#!/bin/bash
w=/usr/local/bin/audit-read-secret; s=/etc/sudoers.d/audit-read-secret; printf '#!/bin/sh\nexec /bin/cat /var/www/html/secret_config.php\n' > "$w" && chown root:root "$w" && chmod 755 "$w" && echo "${1:?username required} ALL=(root) NOPASSWD: $w \"\"" > "$s" && chmod 440 "$s"
