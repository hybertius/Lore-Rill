; Lore-Rill wrapper installer (Inno Setup 6, installed 2026-12-28)
;
; Files only. It drops the dist where %APPDATA% leads (Roaming), leaves a normal
; uninstall entry, and does nothing else: no MCP registration, no config edits,
; no PATH, no shortcuts beyond the uninstaller. Uninstalling removes exactly
; what was installed and leaves anything you wrote beside it standing.
;
; Build from the dist root:
;   "%LOCALAPPDATA%\Programs\Inno Setup 6\ISCC.exe" packaging\Lore-Rill.iss

#define MyAppName "Lore-Rill"
#define MyAppVersion "2026.12.28"
#define MyAppPublisher "L.O.R.E. Rill"

[Setup]
AppId={{B6F1C3D2-9A84-4E67-A1C5-3D8E2F7B4C09}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={userappdata}\Lore-Rill
PrivilegesRequired=lowest
DisableProgramGroupPage=yes
SourceDir=..
OutputDir=_release
OutputBaseFilename=Lore-Rill-Setup-{#MyAppVersion}
Compression=lzma2/normal
SolidCompression=yes
WizardStyle=modern
UninstallDisplayName={#MyAppName}

[Files]
Source: "Acta-Diurna\*"; DestDir: "{userappdata}\Lore-Rill\Acta-Diurna"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "Acta-Diurnas\*"; DestDir: "{userappdata}\Lore-Rill\Acta-Diurnas"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "Acta-Three\*"; DestDir: "{userappdata}\Lore-Rill\Acta-Three"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "lore-cairns\*"; DestDir: "{userappdata}\Lore-Rill\lore-cairns"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "L.O.R.E-Cairns-Gallery\*"; DestDir: "{userappdata}\Lore-Rill\L.O.R.E-Cairns-Gallery"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "L.O.R.E-Cairns-Wiki\*"; DestDir: "{userappdata}\Lore-Rill\L.O.R.E-Cairns-Wiki"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "L.O.R.E-Harbour\*"; DestDir: "{userappdata}\Lore-Rill\L.O.R.E-Harbour"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "SNAPSHOT.md"; DestDir: "{userappdata}\Lore-Rill"; Flags: ignoreversion
