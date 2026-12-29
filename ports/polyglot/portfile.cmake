if(EXISTS "${CURRENT_PORT_DIR}/../../../Polyglot/CMakeLists.txt")
    set(SOURCE_PATH "${CURRENT_PORT_DIR}/../../../Polyglot")
else()
    vcpkg_from_github(
        OUT_SOURCE_PATH SOURCE_PATH
        REPO Liech/Polyglot
        REF "800a383f0ec1a45e56c8a86609a54fc790c64389"
        SHA512 1d77800d588442d47ab9629afde92d32bdc0fb84ef4210ab5325c14941bf873247fe8ac1760946b49e2b8b17cb2ba0be7bbda3b510652cdc9bafc6b45bc4820e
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
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_copy_pdbs()

file(INSTALL "${SOURCE_PATH}/LICENSE" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)
