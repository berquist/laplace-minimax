macro(add_laplace_minimax_test NUM)
  # test source files
  set(TEST_SOURCES ${PROJECT_SOURCE_DIR}/tests/test_laplace_${NUM}.F90)

  # creates test suite
  add_executable(test_laplace_${NUM} ${TEST_SOURCES})
  target_link_libraries(test_laplace_${NUM} laplace-minimax)

  # take care of test
  find_program(BASH_PROGRAM bash)

  if(BASH_PROGRAM)
    add_test(
      test_laplace-minimax_${NUM}
      ${BASH_PROGRAM}
      ${PROJECT_SOURCE_DIR}/tests/run_test_${NUM}.sh
    )
    set_tests_properties(
      test_laplace-minimax_${NUM}
      PROPERTIES ENVIRONMENT LAPLACE_ROOT=${CMAKE_INSTALL_PREFIX}
    )
  endif(BASH_PROGRAM)
endmacro()
