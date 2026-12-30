#!/usr/bin/env python
import os
import sys

env = SConscript("godot-cpp/SConstruct")

# Add src/ to include paths
env.Append(CPPPATH=["src/"])
sources = Glob("src/*.cpp")

# Output path inside your Godot project's addons folder
library_path = "project/addons/ocean_sim/bin/liboceansim.{}.{}.{}".format(
    env["platform"], env["target"], env["arch"]
)

if env["platform"] == "macos":
    library = env.SharedLibrary(
        library_path + ".framework/liboceansim.{}.{}".format(env["target"], env["arch"]),
        source=sources,
    )
else:
    library = env.SharedLibrary(library_path, source=sources)

Default(library)
