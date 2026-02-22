# .. if this has any effect?
set(ENV{LAPLACE_ROOT} ${CMAKE_INSTALL_PREFIX})

include(add_laplace_minimax_test.cmake)

add_laplace_minimax_test(1)
