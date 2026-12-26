find_program(QMLTESTRUNNER NAMES qmltestrunner6 qmltestrunner HINTS ${QT6_INSTALL_PREFIX}/${QT6_INSTALL_BINS} REQUIRED)

# mock/ comes first on the import path: the page must not change the real developer mode
add_test(NAME qml_development
    COMMAND ${QMLTESTRUNNER} -import ${CMAKE_CURRENT_SOURCE_DIR}/mock -input ${CMAKE_CURRENT_SOURCE_DIR}/tst_development.qml)
set_tests_properties(qml_development PROPERTIES ENVIRONMENT "QT_QPA_PLATFORM=offscreen")
