; Built by build.ps1, which passes in Version and AppDir.
#ifndef Version
  #error Run build.ps1 instead of compiling this file directly.
#endif

[Setup]
AppId={{B1C7E0F2-5A0E-4B7C-8C0B-6D1D5B8F7A35}
AppName=CrosshairY
AppVersion={#Version}
AppPublisher=CrosshairY contributors
LicenseFile=..\LICENSE
DefaultDirName={autopf}\CrosshairY
DisableProgramGroupPage=yes
DisableDirPage=auto
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputBaseFilename=CrosshairY-Setup-{#Version}
SetupIconFile=..\CrosshairY.ico
UninstallDisplayIcon={app}\CrosshairY.exe
WizardStyle=modern
Compression=lzma2
SolidCompression=yes
; The app holds this mutex while it runs, so files are never replaced under it.
AppMutex=CrosshairYRunning

[Tasks]
Name: desktopicon; Description: "Put an icon on the desktop"
Name: autostart; Description: "Start CrosshairY when I sign in to Windows"; Flags: unchecked

[Files]
Source: "{#AppDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs

[Icons]
Name: "{autoprograms}\CrosshairY"; Filename: "{app}\CrosshairY.exe"
Name: "{autodesktop}\CrosshairY"; Filename: "{app}\CrosshairY.exe"; Tasks: desktopicon

[Registry]
; The same value the app's own "Start CrosshairY when I sign in" checkbox uses.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "CrosshairY"; ValueData: """{app}\CrosshairY.exe"" --hidden"; Tasks: autostart
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none; ValueName: "CrosshairY"; Flags: uninsdeletevalue

[Run]
Filename: "{app}\CrosshairY.exe"; Description: "Open CrosshairY now"; Flags: nowait postinstall skipifsilent
