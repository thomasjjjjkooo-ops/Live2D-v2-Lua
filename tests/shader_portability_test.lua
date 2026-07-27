local shader_paths = {
    "live2d/core/graphics/draw_param_opengl.lua",
    "live2d/cubism3/opengl_renderer.lua",
}

local guard = "#ifdef GL_ES\nprecision mediump float;\n#endif"

for _, path in ipairs(shader_paths) do
    local file = assert(io.open(path, "rb"))
    local source = file:read("*all")
    file:close()

    assert(
        source:find(guard, 1, true) ~= nil,
        path .. " must guard GLES precision declarations on desktop OpenGL"
    )
    assert(
        source:find("[[\nprecision mediump float;", 1, true) == nil,
        path .. " contains an unguarded GLES precision declaration"
    )
end

print("shader portability test passed")
