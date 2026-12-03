# A free reflectValue overload for std::vector<float> in BinaryFormat.h is used or
# skipped depending on link order, when one source file includes that header and
# another does not. Both files instantiate Sound::reflect, and the linker keeps
# whichever copy it sees first for the whole program.
#
# The two programs below differ only in the order their object files reach the
# linker. Expect LinkOrderHeaderlessFileFirst to report the overload reached 0
# times and LinkOrderHeaderFileFirst to report it reached 1 time.

function(add_link_order_program programName)
    add_executable(${programName} ${ARGN})
    target_link_libraries(${programName} PRIVATE Miro)
    # A unity build merges the sources into one file and hides the problem.
    set_target_properties(${programName} PROPERTIES UNITY_BUILD OFF)
endfunction()

add_link_order_program(LinkOrderHeaderlessFileFirst
        SaveWithoutFormatHeader.cpp
        SaveWithFormatHeader.cpp
        Main.cpp)

add_link_order_program(LinkOrderHeaderFileFirst
        SaveWithFormatHeader.cpp
        SaveWithoutFormatHeader.cpp
        Main.cpp)
