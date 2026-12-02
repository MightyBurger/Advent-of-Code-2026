#import "Basic";
#import "File";
#import "String";
#import "Hash_Table";
#import "Sort";

core :: (input: string) {
    push_allocator(temp);


    ids_table : Table(Key_Type = int, Value_Type = int);

    // put ids in a hash table
    lines := split(input, "\n");
    for line: lines {
        line_trim := trim(line);
        if line_trim.count == 0 break;
        id, success := string_to_int(line_trim);
        if !success {
            print("error parsing %\n", line);
            exit(1);
        };
        added, count := table_find(*ids_table, id);
        if !added count = 0;
        count += 1;
        table_set(*ids_table, id, count);
    }

    // move to array so it can be sorted (aka the braindead method)
    Id_With_Count :: struct {
        id:     int;
        count:  int;
    }
    ids_array : [..] Id_With_Count;

    for count, id: ids_table {
        array_add(*ids_array, .{id, count});
    }

    // sort array
    compare_ids :: (a: Id_With_Count, b: Id_With_Count) -> int {
        // smallest to largest
        if a.count > b.count return 1;
        if a.count < b.count return -1;
        return 0;
    }
    quick_sort(ids_array, compare_ids);

    print("%\n", ids_array[0].id * ids_array[1].id * ids_array[2].id);
}

main :: () {
    filename := "input/day01.txt";
    input, success := read_entire_file(filename);
    if !success {
        print("error opening %", filename);
        exit(1);
    }
    core(input);
}
