# Experiment 3: run from the Experiment-3 folder, on Linux or WSL
python3 process_demo.py

printf "Linux\nOperating Systems\n" > source.txt
rm -f destination.txt another.txt
python3 copy_demo.py source.txt destination.txt
cat destination.txt
cmp source.txt destination.txt && echo "Files match"

# Error tests (errors are expected)
python3 copy_demo.py missing.txt another.txt
echo $?
python3 copy_demo.py source.txt destination.txt
echo $?
python3 copy_demo.py
echo $?
