cmake_minimum_required(VERSION 3.26)
project(abocpp LANGUAGES CXX)

add_executable(abocpp "./src/main.cpp")
target_compile_features(abocpp PRIVATE cxx_std_20)
set_target_properties(abocpp PROPERTIES CXX_EXTENSIONS OFF)

include(GNUInstallDirs)
install(TARGETS abocpp RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
