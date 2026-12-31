#!/usr/bin/env python
import os
import sys

# Optional: pass custom_api_file="path/to/extension_api.json" on the scons command line
custom_api_file = ARGUMENTS.get("custom_api_file", None)
godot_cpp_args = {}
if custom_api_file:
    godot_cpp_args["custom_api_file"] = custom_api_file

env = SConscript("godot-cpp/SConstruct", exports=godot_cpp_args)

# Add src/ to include paths
env.Append(CPPPATH=["src/"])
sources = Glob("src/*.cpp")

# Change "project" to "." if your .gdextension and project.godot are at the repo root
output_root = "project"
base_name = f"{output_root}/addons/ocean_sim/bin/liboceansim.{env['platform']}.{env['target']}.{env['arch']}"

if env["platform"] == "macos":
    library = env.SharedLibrary(
        f"{base_name}.framework/liboceansim.{env['target']}.{env['arch']}",
        source=sources,
    )
elif env["platform"] == "windows":
    library = env.SharedLibrary(
        f"{base_name}.dll",
        source=sources,
    )
else:
    library = env.SharedLibrary(
        f"{base_name}.so",
        source=sources,
    )

Default(library)