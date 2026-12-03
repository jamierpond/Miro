build_directory := "build"

# Configure and build Miro and its tests.
build:
    cmake -B {{build_directory}} -G Ninja -DCMAKE_BUILD_TYPE=Release -DMIRO_UNITY_BUILD=OFF
    cmake --build {{build_directory}}

# Run the tests.
test: build
    ctest --test-dir {{build_directory}} --output-on-failure

# Show that a free reflectValue overload is used or skipped depending on link order.
link-order-repro: build
    @echo "File without BinaryFormat.h linked first: $({{build_directory}}/Tests/LinkOrderRepro/LinkOrderHeaderlessFileFirst)"
    @echo "File with BinaryFormat.h linked first:    $({{build_directory}}/Tests/LinkOrderRepro/LinkOrderHeaderFileFirst)"
