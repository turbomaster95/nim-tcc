# Package

version       = "0.1.0"
author        = "Deva"
description   = "A high-level, memory-safe Nim wrapper for the TinyCC (TCC) compiler engine."
license       = "MIT"
srcDir        = "src"


# Dependencies

requires "nim >= 2.2.6"

import std/os

task setup, "Download and compile TinyCC locally":
  let tccDir = "vendor/tinycc"
  if not dirExists(tccDir):
    mkDir("vendor")
    exec "git clone --depth 1 https://repo.or.cz/tinycc.git " & tccDir
  
  withDir tccDir:
    # Use --extra-cflags=-fPIC so the static lib can be linked into shared objects
    exec "./configure --extra-cflags=-fPIC"
    exec "make -j4"
  
  # Copy the necessary files to the root for the linker to find
  cpFile(tccDir / "libtcc.a", "libtcc.a")
  cpFile(tccDir / "libtcc1.a", "libtcc1.a")
  echo "TinyCC setup complete. libtcc.a and libtcc1.a are ready."

before install:
  setupTask()
