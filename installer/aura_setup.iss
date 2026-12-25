; =========================================================================
; Aura Home Security Matrix — Windows 11 Inno Setup Installer
; By Haistellar
; =========================================================================

#ifndef MyAppVersion
  #define MyAppVersion "1.0.0"
#endif

#define MyAppName "Aura"
#define MyAppPublisher "Haistellar"
#define MyAppURL "https://haistellar.com/products/aura"
#define MyAppSupportURL "https://github.com/hrak109/aura/issues"
#define MyAppUpdatesURL "https://github.com/hrak109/aura/releases"
#define MyAppExeName "Aura.exe"

[Setup]
AppId={{A7E4C910-5F3B-4E2A-9B61-3C8F2D1A7E04}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppSupportURL}
AppUpdatesURL={#MyAppUpdatesURL}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
LicenseFile=..\LICENSE
OutputDir=..\dist-installer
OutputBaseFilename=Aura-Setup-v{#MyAppVersion}
SetupIconFile=..\aura.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"
Name: "firewall"; Description: "Configure Windows Defender Firewall for LAN streaming (Ports 8000, 1984, 8555)"; GroupDescription: "Network Options:"
Name: "autostart"; Description: "Launch Aura automatically when Windows starts"; GroupDescription: "Startup Options:"; Flags: unchecked

[Files]
Source: "..\dist\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\aura.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: ".installed"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\aura.ico"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\aura.ico"; Tasks: desktopicon

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "{#MyAppName}"; ValueData: """{app}\{#MyAppExeName}"""; Flags: uninsdeletevalue; Tasks: autostart

[Run]
; Clean up any prior rules before adding fresh ones so upgrades stay idempotent
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Aura Web Portal"""; Flags: runhidden; Tasks: firewall
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall add rule name=""Aura Web Portal"" dir=in action=allow protocol=TCP localport=8000"; Flags: runhidden; Tasks: firewall; StatusMsg: "Configuring Windows Defender Firewall rules..."
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Aura WebRTC Stream"""; Flags: runhidden; Tasks: firewall
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall add rule name=""Aura WebRTC Stream"" dir=in action=allow protocol=TCP localport=1984"; Flags: runhidden; Tasks: firewall
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Aura WebRTC Media (TCP)"""; Flags: runhidden; Tasks: firewall
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall add rule name=""Aura WebRTC Media (TCP)"" dir=in action=allow protocol=TCP localport=8555"; Flags: runhidden; Tasks: firewall
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Aura WebRTC Media (UDP)"""; Flags: runhidden; Tasks: firewall
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall add rule name=""Aura WebRTC Media (UDP)"" dir=in action=allow protocol=UDP localport=8555"; Flags: runhidden; Tasks: firewall
; Launch as the original (non-elevated) user so %APPDATA%\Aura maps to their profile
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent runasoriginaluser

[UninstallRun]
Filename: "{sys}\taskkill.exe"; Parameters: "/F /IM Aura.exe"; Flags: runhidden; RunOnceId: "KillAura"
Filename: "{sys}\taskkill.exe"; Parameters: "/F /IM go2rtc.exe"; Flags: runhidden; RunOnceId: "KillGo2rtc"
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Aura Web Portal"""; Flags: runhidden; RunOnceId: "DelAuraFirewall8000"
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Aura WebRTC Stream"""; Flags: runhidden; RunOnceId: "DelAuraFirewall1984"
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Aura WebRTC Media (TCP)"""; Flags: runhidden; RunOnceId: "DelAuraFirewall8555TCP"
Filename: "{sys}\netsh.exe"; Parameters: "advfirewall firewall delete rule name=""Aura WebRTC Media (UDP)"""; Flags: runhidden; RunOnceId: "DelAuraFirewall8555UDP"

[Code]
function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  ResultCode: Integer;
begin
  Exec(ExpandConstant('{sys}\taskkill.exe'), '/F /IM Aura.exe', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  Exec(ExpandConstant('{sys}\taskkill.exe'), '/F /IM go2rtc.exe', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  Result := '';
end;
