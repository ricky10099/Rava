workspace "Rava"
    architecture "x86_64"
    configurations { "Debug", "Release" }
    startproject "Sandbox"

    outputDir = "%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}"

project "Sandbox"
    location "Sandbox"
    kind "ConsoleApp"
    language "C++"
    cppdialect "C++23"

    targetdir ("bin/" .. outputDir .. "/%{prj.name}")
    objdir ("bin-int/" .. outputDir .. "/%{prj.name}")

    files {
        "Sandbox/src/**.hpp",
        "Sandbox/src/**.cpp"
    }

    filter "system:windows"
        systemversion "latest"

    filter "configurations:Debug"
        defines { "RAVA_DEBUG" }
        runtime "Debug"
        symbols "On"

    filter "configurations:Release"
        defines { "RAVA_RELEASE" }
        runtime "Release"
        optimize "On"

    filter {}
