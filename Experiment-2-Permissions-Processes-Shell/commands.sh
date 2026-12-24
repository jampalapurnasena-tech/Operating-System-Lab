# Experiment 2: run these one at a time in an interactive Bash terminal
# 1. Permissions
mkdir -p ~/os-lab/s2 && cd ~/os-lab/s2
printf "Permission demo\n" > access.txt
ls -l access.txt
chmod u=rw,g=r,o= access.txt
ls -l access.txt
chmod 640 access.txt
ls -l access.txt
chmod u+x access.txt
chmod go-w access.txt
chmod 600 access.txt
ls -l access.txt

# 2. Ownership and umask
id
ls -l access.txt
chown "$(id -un):$(id -gn)" access.txt
ls -l access.txt
(umask 022; mkdir -p mask022; touch mask022/new.txt; ls -ld mask022; ls -l mask022/new.txt)
(umask 077; mkdir -p mask077; touch mask077/new.txt; ls -ld mask077; ls -l mask077/new.txt)

# 3. Processes
ps
ps -f
top                     # press q to quit

# 4. Job control
sleep 300 &
jobpid=$!
ps -p "$jobpid"
jobs -l
fg                      # then press Ctrl+Z
jobs
bg
jobs
kill "$jobpid"
wait "$jobpid"
jobs

# 5. Backup script (run from the Experiment-2 folder of this repository)
mkdir -p ~/os-lab/s2/script-lab
cp backup.sh ~/os-lab/s2/script-lab/
cd ~/os-lab/s2/script-lab
touch a.txt b.txt
chmod u+x backup.sh
./backup.sh
ls backup
./backup.sh
