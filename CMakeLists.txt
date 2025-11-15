cmake_minimum_required(VERSION 3.15)
project(UltralightApp VERSION 1.0.0)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Set default build type to Release
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()

# Platform-specific settings
if(WIN32)
    set(ULTRALIGHT_PLATFORM "win")
    set(ULTRALIGHT_ARCH "x64")
elseif(APPLE)
    set(ULTRALIGHT_PLATFORM "mac")
    set(ULTRALIGHT_ARCH "x64")
elseif(UNIX)
    set(ULTRALIGHT_PLATFORM "linux")
    set(ULTRALIGHT_ARCH "x64")
endif()

# Ultralight SDK path
set(ULTRALIGHT_SDK_DIR "${CMAKE_SOURCE_DIR}/SDK")

# Include directories
include_directories(
    "${ULTRALIGHT_SDK_DIR}/include"
)

# Link directories
link_directories(
    "${ULTRALIGHT_SDK_DIR}/lib"
    "${ULTRALIGHT_SDK_DIR}/bin"
)

# Source files
set(SOURCES
    src/main.cpp
)

# Create executable
add_executable(${PROJECT_NAME} ${SOURCES})

# Link libraries
if(WIN32)
    target_link_libraries(${PROJECT_NAME}
        AppCore
        Ultralight
        UltralightCore
        WebCore
    )
elseif(APPLE)
    target_link_libraries(${PROJECT_NAME}
        "-framework AppCore"
        "-framework Ultralight"
        "-framework UltralightCore"
        "-framework WebCore"
        "-framework Cocoa"
    )
else()
    target_link_libraries(${PROJECT_NAME}
        AppCore
        Ultralight
        UltralightCore
        WebCore
        pthread
        dl
    )
endif()

# Copy assets to build directory
add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_directory
    ${CMAKE_SOURCE_DIR}/assets
    $<TARGET_FILE_DIR:${PROJECT_NAME}>/assets
)

# Copy Ultralight binaries to build directory
if(WIN32)
    add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_directory
        ${ULTRALIGHT_SDK_DIR}/bin
        $<TARGET_FILE_DIR:${PROJECT_NAME}>
    )
elseif(UNIX AND NOT APPLE)
    add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_directory
        ${ULTRALIGHT_SDK_DIR}/bin
        $<TARGET_FILE_DIR:${PROJECT_NAME}>
    )
endif()

# Install rules
install(TARGETS ${PROJECT_NAME} DESTINATION bin)
install(DIRECTORY assets DESTINATION bin)
