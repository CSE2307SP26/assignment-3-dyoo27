#!/bin/bash

expected_output="$(realpath "$1")"
student_output="$2"

while IFS= read -r KEY; do
	rm -rf "$KEY"
	score=0
	git clone -q "https://github.com/CSE2307SP26/${KEY}.git" "$KEY" && {
	cd "$KEY"
	
	git checkout cipher
	git checkout -q "$(git rev-list -n 1 --before='2026-02-12 10:00:00 -0600' cipher)"
	
	javac Cipher.java

	java Cipher > "$student_output"

	if [[ -f "$student_output" ]]; then
        if diff -q "$student_output" "/$expected_output"; then
            score=1
        else
            score=0
        fi
    else
        score=0
    fi
    cd ..
}

rm -rf "$KEY"
echo "$KEY $score"

done
	
