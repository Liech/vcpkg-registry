set(VCPKG_BUILD_TYPE release)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO jpaver/opengametools
    REF "17b41f906392dba8636a70554f0b21d3739ca514"
    SHA512 df1e23af845539e27d47fe4271511441a8a935da1906e8145cf98a01687642c07f4dd7203ddec8d69763c5615bbff54a6d77806c338e114e2b780d7d31706c0a
    HEAD_REF master
)

file(INSTALL "${SOURCE_PATH}/src/ogt_vox.h" "${SOURCE_PATH}/src/ogt_voxel_meshify.h"
     DESTINATION "${CURRENT_PACKAGES_DIR}/include")

file(INSTALL "${SOURCE_PATH}/LICENSE.md"
     DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}"
     RENAME copyright)
