; Inno Setup script for the MBSA Athlete Hub Windows installer.
; GitHub Actions passes AppVersion and SourceDir on the command line:
;   ISCC /DAppVersion=0.1.0 /DSourceDir=..\..\build\windows\x64\runner\Release installer.iss

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "..\..\build\windows\x64\runner\Release"
#endif

[Setup]
; AppId must never change, or Windows treats new versions as a different app.
AppId={{FB814A70-8205-4368-8507-D3BA25692261}
AppName=MBSA Athlete Hub
AppVersion={#AppVersion}
AppPublisher=MBSA
DefaultDirName={autopf}\MBSA Athlete Hub
DefaultGroupName=MBSA Athlete Hub
DisableProgramGroupPage=yes
; Installs for the current user only, so no admin password is needed.
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
OutputDir=..\..\build\installer
OutputBaseFilename=MBSA-Athlete-Hub-Setup-{#AppVersion}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
SetupIconFile=..\..\windows\runner\resources\app_icon.ico
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
UninstallDisplayIcon={app}\mbsa_athlete_hub.exe

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Shortcuts:"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\MBSA Athlete Hub"; Filename: "{app}\mbsa_athlete_hub.exe"
Name: "{autodesktop}\MBSA Athlete Hub"; Filename: "{app}\mbsa_athlete_hub.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\mbsa_athlete_hub.exe"; Description: "Open MBSA Athlete Hub"; Flags: nowait postinstall skipifsilent
; When the app updates itself it runs this installer silently; reopen the app afterwards.
Filename: "{app}\mbsa_athlete_hub.exe"; Flags: nowait; Check: WizardSilent
