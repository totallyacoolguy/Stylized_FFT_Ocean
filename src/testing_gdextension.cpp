#include "testing_gdextension.h"

#include <godot_cpp/variant/utility_functions.hpp>

void testing::_ready() {
    UtilityFunctions::print("testing is now working!");
}