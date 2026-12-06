set(VCPKG_LIBRARY_LINKAGE static)

if(EXISTS "${CURRENT_PORT_DIR}/../../../Vulcant/CMakeLists.txt")
    set(SOURCE_PATH "${CURRENT_PORT_DIR}/../../../Vulcant")
elseif(EXISTS "${CURRENT_PORT_DIR}/../../../../Vulcant/CMakeLists.txt")
    set(SOURCE_PATH "${CURRENT_PORT_DIR}/../../../../Vulcant")
else()
    vcpkg_from_github(
        OUT_SOURCE_PATH SOURCE_PATH
        REPO Liech/Vulcant
        REF "9900bb6ae98c3a3e3fcf6e19c8d6dc11d2fc384b"
        SHA512 ee2c5e02cebdd0fb28206b0ad8904249bed9f1172927cc86228bffad9775183039360d01ddbbb92a30684c69592b1aadbcaaab4ca69415bb75433c4eec218d5f
        HEAD_REF main
    )
endif()

vcpkg_check_features(OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        toolkit BUILD_TOOLKIT
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        ${FEATURE_OPTIONS}
        -DBUILD_EXAMPLES=OFF
        -DBUILD_TESTS=OFF
        -DBUILD_GODOT_BINDINGS=OFF
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME Vulcant)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_copy_pdbs()

if("toolkit" IN_LIST FEATURES)
    file(COPY "${SOURCE_PATH}/VulcantToolkit/Shaders/ShaderLibrary" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
endif()

file(INSTALL "${SOURCE_PATH}/LICENSE" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)
