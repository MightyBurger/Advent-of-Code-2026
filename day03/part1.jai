#import "Basic";
#import "File";
#import "String";

TREE :: #char "#";

main :: () {
    input, success := read_entire_file("input/day03.txt"); assert(success);
    squares := 0;
    lines := split(input, "\n");
    mapsize := lines[0].count;
    for line, row0: lines {
        if !line break;
        for char, col0: line {
            len := 1;
            if char == TREE while true {
                row1 := row0 + len;
                col1 := col0 + len;
                if row1 >= mapsize break;
                if col1 >= mapsize break;
                if
                    lines[row0][col0] == TREE &&
                    lines[row0][col1] == TREE &&
                    lines[row1][col0] == TREE &&
                    lines[row1][col1] == TREE
                    squares += 1;
                len += 1;
            }
        }
    }
    print("squares: %\n", squares);
}
