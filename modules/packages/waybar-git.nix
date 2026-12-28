{ pkgs, ...}:

pkgs.waybar.overrideAttrs (oldAttrs: {
    # Override the fetchFromGitHub options
    version = "0.16.0";
    src = pkgs.fetchFromGitHub {
      owner = "Alexays";      
      repo = "Waybar";        
      rev = "f49ec82e2d296f033b081fd36d12297795b017dc";   # Git commit SHA, branch name, or tag
      hash = "sha256-qxqnXm27fDAlXXGAVXg/0Se8U7fMkCEgpRpD1QTr01M=";
    };

    nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [
      pkgs.mold
    ];

    buildInputs = (oldAttrs.buildInputs or [ ]) ++ [
      pkgs.modemmanager
    ];

    NIX_LDFLAGS = "-fuse-ld=mold";

    mesonFlags = (oldAttrs.mesonFlags or [ ]) ++ [
      "--buildtype=release"
      "-Dcava=disabled"
      "-Dtests=disabled"
      "-Djack=disabled"
      "-Dmango=false"          
    ];
})
