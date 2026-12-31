#pragma once

#include <godot_cpp/classes/node3d.hpp>

using namespace godot;

class testing : public Node3D {
    GDCLASS(testing, Node3D)

protected:
    static void _bind_methods() {}

public:
    void _ready() override;
};