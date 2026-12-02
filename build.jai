#import "Basic";
#import "Compiler";
#import "Process";

#run build();

HELP_STRING :: #string DONE
Usage:
jai build.jai - <action> <day> <part>

<action>
    build   compile code for the given day and part
    run     compile and automatically run code for the given day and part

Example:
jai build.jai - run day01 part1
DONE

build :: () {

    options := get_build_options();
    args := get_build_options().compile_time_command_line;

    if args.count != 3 {
        print(HELP_STRING);
        exit(1);
    }
    action  := args[0];
    day     := args[1];
    part    := args[2];

    build   := false;
    run     := false;
    if action == {
        case "build";   build = true;
        case "run";     build, run = true;
    }

    output_dir := ".target";
    output_name := tprint("%-%", day, part);
    output_file := tprint("%/%", output_dir, output_name);
    source_file := tprint("%/%.jai", day, part);

    if build {
        ws := compiler_create_workspace();

        options.output_path = output_dir;
        options.output_executable_name = output_name;
        options.text_output_flags = 0;
        set_optimization(*options, .DEBUG);
        set_build_options(options, ws);

        compiler_begin_intercept(ws);

        // Add sources; compilation starts immediately
        add_build_file(source_file, ws);

        build_failure := false;
        while true {
            message := compiler_wait_for_message();
            if !message break;
            if message.kind == .COMPLETE {
                complete := cast(*Message_Complete) message;
                if complete.error_code != .NONE build_failure = true;
                break;
            }
        }

        compiler_end_intercept(ws);
        if build_failure {
            print("Build failed!\n");
            exit(1);
        }
    }

    if run {
        result := run_command(output_file);
        if result.exit_code != 0 {
            print("program returned exit code %\n", result.exit_code);
        }
    }

    if build && !run {
        print("%\n", output_file);
    }

    // The build program itself should not produce an executable
    set_build_options_dc(.{do_output=false});
}
