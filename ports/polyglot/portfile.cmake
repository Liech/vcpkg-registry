if(EXISTS "${CURRENT_PORT_DIR}/../../../Polyglot/CMakeLists.txt")
    set(SOURCE_PATH "${CURRENT_PORT_DIR}/../../../Polyglot")
else()
    vcpkg_from_github(
        OUT_SOURCE_PATH SOURCE_PATH
        REPO Liech/Polyglot
        REF "6d1befd49ec48be2111d121b35a06259c25b59d8"
        SHA512 3ff7d9f8c7273d8295114d932ff9512ecbbd72806eef5f8a3edb3712857f6b00e669b75a32aa329ec3743ce5ecefd18107ecc19a75781a039ff0a3cb5f8f70d5
        HEAD_REF main
    )
endif()

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TESTS=OFF
)

vcpkg_cmake_install()

# Avoid vcpkg_cmake_config_fixup deleting itself on case-insensitive filesystems (Windows)
# when CONFIG_PATH ("share/polyglot") differs only in case from "share/Polyglot".
if(EXISTS "${CURRENT_PACKAGES_DIR}/share/polyglot")
    file(RENAME "${CURRENT_PACKAGES_DIR}/share/polyglot" "${CURRENT_PACKAGES_DIR}/share/polyglot_config_tmp")
endif()
if(EXISTS "${CURRENT_PACKAGES_DIR}/debug/share/polyglot")
    file(RENAME "${CURRENT_PACKAGES_DIR}/debug/share/polyglot" "${CURRENT_PACKAGES_DIR}/debug/share/polyglot_config_tmp")
endif()

vcpkg_cmake_config_fixup(PACKAGE_NAME Polyglot CONFIG_PATH share/polyglot_config_tmp)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_copy_pdbs()

file(INSTALL "${SOURCE_PATH}/LICENSE" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)
