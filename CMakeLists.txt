cmake_minimum_required(VERSION 3.10)

project(FormatterProject)

# VERSION 
set(PRINT_VERSION_MAJOR 0)
set(PRINT_VERSION_MINOR 1)
set(PRINT_VERSION_PATCH 0)
set(PRINT_VERSION_TWEAK 0)

set(PRINT_VERSION
    ${PRINT_VERSION_MAJOR}.${PRINT_VERSION_MINOR}.${PRINT_VERSION_PATCH}.${PRINT_VERSION_TWEAK}
)

set(PRINT_VERSION_STRING "v${PRINT_VERSION}")

# COMPILER 
set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# SUBPROJECTS
add_subdirectory(formatter_lib)
add_subdirectory(formatter_ex_lib)
add_subdirectory(solver_lib)
add_subdirectory(hello_world_application)
add_subdirectory(solver_application)

# TESTING 
enable_testing()


add_test(NAME solver_test COMMAND solver)

# INSTALL 

# executables
install(TARGETS
    solver
    hello_world
    RUNTIME DESTINATION bin
)

# libraries
install(TARGETS
    formatter
    formatter_ex
    solver_lib
    ARCHIVE DESTINATION lib
)

# CPACK

set(CPACK_PROJECT_NAME ${PROJECT_NAME})
set(CPACK_PROJECT_VERSION ${PRINT_VERSION_STRING})


set(CPACK_PACKAGE_CONTACT "student@example.com")


set(CPACK_GENERATOR "TGZ;ZIP;DEB")

include(CPack)
