#import "Basic";
#import "File";
#import "String";

// you wouldn't do it this way if you didn't have messing around with Jai
// as a goal

Color :: enum {
    RED     :: #char "r";
    ORANGE  :: #char "o";
    YELLOW  :: #char "y";
    GREEN   :: #char "g";
    BLUE    :: #char "b";
    VIOLET  :: #char "v";
}

distance_to_color :: (distance: int) -> Color {
    color_info := type_info(Color);
    idx := distance % color_info.values.count;
    color := cast(Color) color_info.values[idx];
    return color;
}

find_distance :: (from: Color, to: Color) -> int {
    // ugly
    color_info := type_info(Color);
    found1, from_idx := array_find(color_info.values, xx from); assert(found1);
    found2, to_idx   := array_find(color_info.values, xx to);   assert(found2);
    if to_idx == from_idx return color_info.values.count;
    return (to_idx - from_idx + color_info.values.count) % color_info.values.count;
}

core :: (input: string) {
    program := trim(input);
    available := NewArray(program.count, bool);
    for * flag: available flag.* = true;

    distance := 0;
    while true {
        current_color := distance_to_color(distance);

        // identify best option
        one_was_available   := false;
        best_distance       := 0;
        best_color          : Color;
        best_instr_idx      : int;
        for instr, idx: program {
            instr_color := cast(Color) instr;
            if available[idx] {
                one_was_available = true;
                this_distance := find_distance(current_color, instr_color);
                choose_this_one := this_distance > best_distance;
                if choose_this_one {
                    best_distance   = this_distance;
                    best_color      = instr_color;
                    best_instr_idx  = idx;
                }
            }
        }
        if !one_was_available break;
        distance += best_distance;
        available[best_instr_idx]  = false;
    }
    print("distance: %\n", distance);
}

main :: () {
    filename := "input/day02.txt";
    input, success := read_entire_file(filename);
    if !success {
        print("error opening %", filename);
        exit(1);
    }
    core(input);
}
