# Experiment 1: run these one at a time in a Linux terminal
# 1. Version check
mkdir -p ~/os-lab/s1 && cd ~/os-lab/s1
whoami
pwd
bash --version
python3 --version

# 2. File and directory navigation
pwd
mkdir notes backup
cd notes
pwd
cd ..
ls
cd /
pwd
cd ~/os-lab/s1

# 3. Create, copy, move and delete files
touch notes/a.txt
printf "Linux\nShell\nOS\n" > notes/a.txt
cp notes/a.txt backup/a.txt
mv notes/a.txt notes/report.txt
ls -l notes backup
cat notes/report.txt
mkdir empty
rmdir empty
rm -i backup/a.txt      # answer y

# 4. Command help
man ls                  # press q to quit

# 5. Read file contents
cat notes/report.txt
more notes/report.txt
head -n 2 notes/report.txt
tail -n 1 notes/report.txt

# 6. Everyday commands
date
cal
who
whoami
echo "Hello OS"
wc -l notes/report.txt
sort notes/report.txt
grep -n Shell notes/report.txt
find . -name "*.txt"
history | tail -n 10

# 7. Redirection and pipes
date > log.txt
echo "Session 1 Completed" >> log.txt
cat log.txt
wc -l < log.txt
grep -n Shell notes/report.txt | wc -l
ls missing-file.txt 2> error.txt
cat error.txt
