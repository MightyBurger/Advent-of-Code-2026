#import "Basic";
#import "File";
#import "String";

Color :: enum {
    RED     :: #char "r";
    ORANGE  :: #char "o";
    YELLOW  :: #char "y";
    GREEN   :: #char "g";
    BLUE    :: #char "b";
    VIOLET  :: #char "v";
}

core :: (input: string) {
    trimmed := trim(input);
    color_info := type_info(Color);
    distance := 0;
    for char: trimmed {
        goal := cast(Color) char;
        while true {
            distance += 1;
            current_color_idx := distance % color_info.values.count;
            current_color := cast(Color) color_info.values[current_color_idx];
            if current_color == goal break;
        }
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
