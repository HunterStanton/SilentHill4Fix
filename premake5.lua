workspace "SilentHill4Fix"

   configurations { "Release", "Debug" }
   platforms { "Win32" }
   architecture "x32"
   location "build"
   objdir ("build/obj")
   buildlog ("build/log/%{prj.name}.log")
   buildoptions {"-std:c++latest", "/MP", "/FS"}

   kind "SharedLib"
   language "C++"
   targetdir "bin/%{cfg.buildcfg}"
   targetextension ".asi"
   characterset ("UNICODE")
   staticruntime "On"

   defines { "rsc_CompanyName=\"Silent Hill 4\"" }
   defines { "rsc_FileDescription=\"Fixes for Silent Hill 4: The Room.\"" }
   defines { "rsc_LegalCopyright=\"MIT License\""}
   defines { "rsc_FileVersion=\"1.0.0.0\"", "rsc_ProductVersion=\"1.0.0.0\"" }
   defines { "rsc_InternalName=\"%{prj.name}\"", "rsc_ProductName=\"%{prj.name}\"", "rsc_OriginalFilename=\"%{prj.name}.asi\"" }

   files { "source/%{prj.name}/*.cpp", "source/%{prj.name}/*.h" }
   files { "includes/*.h" }
   includedirs { "includes" }
   includedirs { "external/injector/include" }

   filter "configurations:Debug*"
      defines "DEBUG"
      symbols "On"

   filter "configurations:Release*"
      defines "NDEBUG"
      optimize "On"
      flags { "LinkTimeOptimization" }

project "SilentHill4Fix"
