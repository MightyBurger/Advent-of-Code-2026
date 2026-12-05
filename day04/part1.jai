#import "Basic";
#import "File";
#import "String";
#import "Hash_Table";

WILDCARD :: #char "?";

instructions_work :: (instructions: string, barcode: string) -> bool {
    assert(instructions.count > 0);
    assert(barcode.count > 0);
    for barcode_char, barcode_idx: barcode {
        if barcode_char == WILDCARD continue;
        instr_idx   := barcode_idx % instructions.count;
        instr_char  := instructions[instr_idx];
        if instr_char != barcode_char return false;
    }
    return true;
}

try_make_instructions_of_len :: (barcode: string, len: int) -> success: bool, instructions: string = "" {
    if len == 0 return false;
    instructions := copy_string(slice(barcode, 0, len));
    for barcode_char, barcode_idx: barcode {
        instr_idx   := barcode_idx % instructions.count;
        instr_char  := instructions[instr_idx];
        if barcode_char == WILDCARD continue;
        if instr_char == WILDCARD && barcode_char != WILDCARD {
            instructions[instr_idx] = barcode_char;
            continue;
        }
        if instr_char != barcode_char return false;
    }
    return true, instructions;
}

make_instructions :: (barcode: string) -> string {
    for 1..barcode.count {
        success, instructions := try_make_instructions_of_len(barcode, it);
        if success return instructions;
    }
    assert(false); return "";
}

main :: () {
    push_allocator(temp);
    input, success := read_entire_file("input/day04.txt"); assert(success);
    lines := split(input, "\n");
    sum := 0;
    for lines {
        if !it continue;
        sum += make_instructions(it).count;
    }
    print("sum: %\n", sum);
}
