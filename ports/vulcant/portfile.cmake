set(VCPKG_LIBRARY_LINKAGE static)

if(EXISTS "${CURRENT_PORT_DIR}/../../../Vulcant/CMakeLists.txt")
    set(SOURCE_PATH "${CURRENT_PORT_DIR}/../../../Vulcant")
elseif(EXISTS "${CURRENT_PORT_DIR}/../../../../Vulcant/CMakeLists.txt")
    set(SOURCE_PATH "${CURRENT_PORT_DIR}/../../../../Vulcant")
else()
    vcpkg_from_github(
        OUT_SOURCE_PATH SOURCE_PATH
        REPO Liech/Vulcant
        REF "aa297a65d3ea6c0598f939317432e0f4f9ed954e"
        SHA512 e0198fca936edd08f1003fcad2f66d71d473b0e28cc8eff833aad97408e4aa802af7667429404b0c6d973079e68cddd92b6497d6c32bef138487757441ecb9b1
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

vcpkg_cmake_config_fixup(PACKAGE_NAME Vulcant CONFIG_PATH share/vulcant)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_copy_pdbs()

if("toolkit" IN_LIST FEATURES)
    file(COPY "${SOURCE_PATH}/VulcantToolkit/Shaders/ShaderLibrary" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
endif()

file(INSTALL "${SOURCE_PATH}/LICENSE" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)
