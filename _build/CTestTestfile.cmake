# CMake generated Testfile for 
# Source directory: /home/ubuntu/Desktop/artem20308/workspace/projects/lab06
# Build directory: /home/ubuntu/Desktop/artem20308/workspace/projects/lab06/_build
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(solver_test "/home/ubuntu/Desktop/artem20308/workspace/projects/lab06/_build/solver_application/solver")
set_tests_properties(solver_test PROPERTIES  _BACKTRACE_TRIPLES "/home/ubuntu/Desktop/artem20308/workspace/projects/lab06/CMakeLists.txt;32;add_test;/home/ubuntu/Desktop/artem20308/workspace/projects/lab06/CMakeLists.txt;0;")
subdirs("formatter_lib")
subdirs("formatter_ex_lib")
subdirs("solver_lib")
subdirs("hello_world_application")
subdirs("solver_application")
