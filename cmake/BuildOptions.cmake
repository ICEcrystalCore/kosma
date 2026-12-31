function(setup_build_options)
    if (TARGET KsBuildOptions)
        return()
    endif ()

    add_library(KsBuildOptions INTERFACE)
    add_library(Kosma::BuildOptions ALIAS KsBuildOptions)

    target_compile_features(KsBuildOptions INTERFACE cxx_std_20)

    # Disable C++ exceptions across project targets.
    if (IS_MSVC OR IS_MSVC_LIKE)
        # Strip CMake's default /EH* flags to avoid D9025 override warnings.
        string(REGEX REPLACE "/EH[a-zA-Z0-9-]*" "" CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}")
        set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}" PARENT_SCOPE)
        target_compile_options(KsBuildOptions INTERFACE /EHs-c-)
        target_compile_definitions(KsBuildOptions INTERFACE _HAS_EXCEPTIONS=0)
    else ()
        target_compile_options(KsBuildOptions INTERFACE -fno-exceptions)
    endif ()

    if (USING_DWARF_4)
        target_compile_options(KsBuildOptions INTERFACE
            $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-gdwarf-4>
        )
    endif ()

    # Propagate environment and build-config macros only to targets that opt in,
    # avoiding global pollution of third-party subprojects.
    target_compile_definitions(KsBuildOptions INTERFACE
        $<$<PLATFORM_ID:Windows>:IS_WIN>
        $<$<PLATFORM_ID:Linux>:IS_LINUX>
        $<$<PLATFORM_ID:Darwin>:IS_MAC>
        $<$<PLATFORM_ID:Android>:IS_ANDROID>
        $<$<PLATFORM_ID:iOS>:IS_IOS>
        $<$<PLATFORM_ID:Emscripten>:IS_EMSCRIPTEN>
        $<$<CXX_COMPILER_ID:MSVC>:IS_MSVC>
        $<$<CXX_COMPILER_ID:GNU>:IS_GNU>
        $<$<CXX_COMPILER_ID:Clang>:IS_CLANG>
        $<$<CXX_COMPILER_ID:AppleClang>:IS_APPLECLANG>
        $<$<CONFIG:Debug>:IS_DEBUG>
        $<$<CONFIG:Release>:IS_RELEASE>
    )

    if (IS_MSVC_LIKE)
        target_compile_definitions(KsBuildOptions INTERFACE IS_MSVC_LIKE)
    endif ()

    if (IS_64BIT)
        target_compile_definitions(KsBuildOptions INTERFACE IS_64BIT)
    elseif (IS_32BIT)
        target_compile_definitions(KsBuildOptions INTERFACE IS_32BIT)
    endif ()
endfunction()
