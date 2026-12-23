# shellcheck shell=bash
alias vnc_enc='vncserver -x509key ~/.vnc/private.key -x509cert ~/.vnc/certificate.pem -SecurityTypes X509Vnc :1'
alias vnc_encryption="vnc_enc"
alias vnc_encrypted="vnc_enc"
