# Maya plugin compile/link settings for Windows, matching blurstudio/mayaMesonSubproject,
# so the plugin can also be built with CMake (no meson needed).
set(MAYA_VERSION "2026" CACHE STRING "Maya version")
set(MAYA_LOCATION "C:/Program Files/Autodesk/Maya${MAYA_VERSION}" CACHE PATH "Maya install / devkit root")
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>DLL")  # /MD
set(MAYA_LIBS Foundation OpenMaya OpenMayaAnim OpenMayaFX OpenMayaRender OpenMayaUI clew)
function(maya_plugin target)
  target_include_directories(${target} PRIVATE "${MAYA_LOCATION}/include")
  target_link_directories(${target} PRIVATE "${MAYA_LOCATION}/lib")
  target_link_libraries(${target} PRIVATE ${MAYA_LIBS})
  target_compile_definitions(${target} PRIVATE REQUIRE_IOSTREAM _BOOL NT_PLUGIN)
  target_compile_options(${target} PRIVATE /Zc:__cplusplus)
  target_link_options(${target} PRIVATE /export:initializePlugin /export:uninitializePlugin)
  set_target_properties(${target} PROPERTIES PREFIX "" SUFFIX ".mll")
endfunction()
