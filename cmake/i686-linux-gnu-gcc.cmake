set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR i686)

set(DEB_HOST_GNU_TYPE i686-linux-gnu)
set(gcc_suffix "")

set(CMAKE_C_COMPILER ${DEB_HOST_GNU_TYPE}-gcc${gcc_suffix})
set(CMAKE_CXX_COMPILER ${DEB_HOST_GNU_TYPE}-g++${gcc_suffix})
set(PKG_CONFIG_EXECUTABLE ${DEB_HOST_GNU_TYPE}-pkg-config)
