import Lake
open Lake DSL
open System

package ray4leanlib where
  version := v!"0.2.0"
  leanOptions := #[
    ⟨`autoImplicit, false⟩,
    ⟨`relaxedAutoImplicit, false⟩
  ]

def raylibSrc : FilePath := FilePath.mk ".deps/raylib-6.2/src"

target raylibShim pkg : FilePath := do
  let src := pkg.dir / "c" / "raylib_shim.c"
  let obj := pkg.buildDir / "c" / "raylib_shim.o"
  let srcJob ← inputTextFile src
  let lean ← getLeanInstall
  buildO obj srcJob
    (weakArgs := #[
      "-I", lean.includeDir.toString,
      "-I", (pkg.dir / raylibSrc).toString
    ])
    (traceArgs := #["-O2", "-fPIC", "-std=c11"])

def linkArgs : Array String := #[
  "-L", raylibSrc.toString,
  "-lraylib",
  "-L", "/usr/lib",
  "-lSDL2", "-lGL",
  "-lm", "-lpthread", "-ldl", "-lrt"
]

@[default_target]
lean_lib Raylib where
  srcDir := "src"
  moreLinkObjs := #[raylibShim]
  moreLinkArgs := linkArgs

lean_exe basicWindow where
  srcDir := "src"
  root := `Examples.BasicWindow
  moreLinkArgs := linkArgs

lean_exe inputDemo where
  srcDir := "src"
  root := `Examples.InputDemo
  moreLinkArgs := linkArgs

lean_exe textureDemo where
  srcDir := "src"
  root := `Examples.TextureDemo
  moreLinkArgs := linkArgs

lean_exe threeD where
  srcDir := "src"
  root := `Examples.ThreeD
  moreLinkArgs := linkArgs

lean_exe audioDemo where
  srcDir := "src"
  root := `Examples.AudioDemo
  moreLinkArgs := linkArgs

lean_exe tests where
  srcDir := "tests"
  root := `Test
  moreLinkArgs := linkArgs

lean_exe textDemo where
  srcDir := "src"
  root := `Examples.TextDemo
  moreLinkArgs := linkArgs

lean_exe modelDemo where
  srcDir := "src"
  root := `Examples.ModelDemo
  moreLinkArgs := linkArgs

lean_exe shaderDemo where
  srcDir := "src"
  root := `Examples.ShaderDemo
  moreLinkArgs := linkArgs

lean_exe musicDemo where
  srcDir := "src"
  root := `Examples.MusicDemo
  moreLinkArgs := linkArgs
