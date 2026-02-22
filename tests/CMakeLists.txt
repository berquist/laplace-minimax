# .. if this has any effect?
set(ENV{LAPLACE_ROOT} ${CMAKE_INSTALL_PREFIX})

# test source files
set(TEST_SOURCES ${PROJECT_SOURCE_DIR}/tests/test_laplace_1.F90)

# creates test suite
add_executable(test_laplace_1 ${TEST_SOURCES})
target_link_libraries(test_laplace_1 laplace-minimax)

# take care of test
find_program(BASH_PROGRAM bash)

if(BASH_PROGRAM)
  add_test(
    test_laplace-minimax_1
    ${BASH_PROGRAM}
    ${PROJECT_SOURCE_DIR}/tests/run_test_1.sh
  )
endif(BASH_PROGRAM)
