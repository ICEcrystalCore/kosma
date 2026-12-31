function(make_executable TARGET_NAME FOLDER_NAME)
    _find_source_files_under(${FOLDER_NAME} _SOURCE_LIST)

    add_executable(${TARGET_NAME} ${_SOURCE_LIST})

    target_link_libraries(${TARGET_NAME} PRIVATE Kosma::BuildOptions)

    # Automatically setup LLDB visualizers for this executable
    setup_lldb_visualizers(${TARGET_NAME})
endfunction()