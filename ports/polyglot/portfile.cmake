if(EXISTS "${CURRENT_PORT_DIR}/../../../Polyglot/CMakeLists.txt")
    set(SOURCE_PATH "${CURRENT_PORT_DIR}/../../../Polyglot")
else()
    vcpkg_from_github(
        OUT_SOURCE_PATH SOURCE_PATH
        REPO Liech/Polyglot
        REF "995d3339a2619e6b18046d400310476a0ac5747b"
        SHA512 d86c49765649ea57b49084b2520ff70671dac9620be1891c16fe4662335c87337d0a923e715981d150ecf6d59fc97f1eef9b876c118366268051f21ce2c2423d
        HEAD_REF main
    )
endif()

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TESTS=OFF
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME Polyglot)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_copy_pdbs()

file(INSTALL "${SOURCE_PATH}/LICENSE" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)
