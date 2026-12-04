#import "Basic";
#import "File";
#import "String";

TREE :: #char "#";

/*
    distrow = 1
    distcol = 3

    ...#...
    ......#
    .......
    .#.....
    ....#..



*/

main :: () {
    input, success := read_entire_file("input/day03.txt"); assert(success);
    squares := 0;
    lines := split(input, "\n");
    mapsize := lines[0].count;
    for line, row0: lines {
        if !line break;
        for char, col0: line {
            distrow := 0;
            if char == TREE while true {
                row1 := row0 + distrow;
                if row1 >= mapsize break;
                distcol := 1;
                while true {
                    row1 := row0 + distrow; col1 := col0 + distcol;
                    row2 := row1 + distcol; col2 := col1 - distrow;
                    row3 := row2 - distrow; col3 := col2 - distcol;
                    if
                        row1 < 0 || row1 >= mapsize ||
                        row2 < 0 || row2 >= mapsize ||
                        row3 < 0 || row3 >= mapsize ||
                        col1 < 0 || col1 >= mapsize ||
                        col2 < 0 || col2 >= mapsize ||
                        col3 < 0 || col3 >= mapsize break;
                    if
                        lines[row0][col0] == TREE &&
                        lines[row1][col1] == TREE &&
                        lines[row2][col2] == TREE &&
                        lines[row3][col3] == TREE squares += 1;
                    distcol += 1;
                }
                distrow += 1;
            }
        }
    }
    print("squares: %\n", squares);
}
