package main

import "core:fmt"
import "core:math/rand"
import "core:os"

main :: proc() {

	NUMBER_OF_PASSWORDS :: 10
	PASSWORD_LENGTH 	:: 16

	pass : [dynamic]u8

	for i in 0..<NUMBER_OF_PASSWORDS {
		for j in 0..<PASSWORD_LENGTH {
			append(&pass, u8(rand.int31() % 93 + 33))
		}
		append(&pass, 13)
		append(&pass, 10)
	}

	output : []u8 = pass[0:len(pass)]

	file_name := fmt.tprintf("passwords.txt")
	out_dir := "./"
	file_out := fmt.tprintf("%s/%s", out_dir, file_name)

	if os.write_entire_file(file_out, output){
		fmt.printf("%s created.", file_name)
	} else {
		fmt.println("Something went wrong")
	}
}
