#!/bin/bash

while true; do
	echo "##### BASH CALCULATOR #####"
	echo "1. Add"
	echo "2. Subtract"
	echo "3. Multiply"
	echo "4. Divide"
	echo "5. Exit"
	echo "###########################"
	read -rp "Enter your choice: " choice || break

	if [[ "$choice" ==  "1" ]]; then
		read -rp "Enter number 1: " number1
		read -rp "Enter number 2: " number2
		echo "Answer=$((number1 + number2))"
	elif [[ "$choice" ==  "2" ]]; then
		read -rp "Enter number 1: " number1
		read -rp "Enter number 2: " number2
		echo "Answer=$((number1 - number2))"
	elif [[ "$choice" ==  "3" ]]; then
		read -rp "Enter number 1: " number1
		read -rp "Enter number 2: " number2
		echo "Answer=$((number1 * number2))"
	elif [[ "$choice" ==  "4" ]]; then
		read -rp "Enter number 1: " number1
		read -rp "Enter number 2: " number2
		if [[ "$number2" -eq 0 ]]; then
			echo "Error: cannot divide by zero" >&2
			continue
		fi
		echo "Answer=$((number1 / number2))"
	elif [[ "$choice" == "5" ]]; then
		echo "Bye!"
		break
	else
		echo "Invalid choice. Please enter a number from 1 to 5." >&2
	fi
done
	
