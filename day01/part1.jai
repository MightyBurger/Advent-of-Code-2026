#import "Basic";
#import "String";
#import "Hash_Table";
#import "Sort";

TEST_STRING :: #string DONE
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
DONE

main :: () {
    push_allocator(temp);

    ids_table : Table(Key_Type = int, Value_Type = int);

    // put ids in a hash table
    lines := split(TEST_STRING, "\n");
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

    // move to array so it can be sorted
    Id_With_Count :: struct {
        id:     int;
        count:  int;
    }
    ids_array : [..] Id_With_Count;

    for count, id: ids_table {
        array_add(*ids_array, .{id, count});
    }

    compare_ids :: (a: Id_With_Count, b: Id_With_Count) -> int {
        // largest to smallest
        if a.count > b.count return -1;
        if a.count < b.count return 1;
        return 0;
    }
    quick_sort(ids_array, compare_ids);

    for id: ids_array {
        print("id: %\n", id);
    }

    print("\nAnswer: %\n", ids_array[0].id * ids_array[1].id * ids_array[2].id);

}
