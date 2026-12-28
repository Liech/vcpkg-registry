if(EXISTS "${CURRENT_PORT_DIR}/../../../Polyglot/CMakeLists.txt")
    set(SOURCE_PATH "${CURRENT_PORT_DIR}/../../../Polyglot")
else()
    vcpkg_from_github(
        OUT_SOURCE_PATH SOURCE_PATH
        REPO Liech/Polyglot
        REF "399f85ff0729994dc72d742563a49ed3a50d8b0e"
        SHA512 7afe28ac20b8c35a8c0ea665783bc1f2b72480ef7cb3819fb17eddc5c4854c4980230f4344957a10b720dee5d9a8a66df142c78cf0f52241c27ef22d7c06b142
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
