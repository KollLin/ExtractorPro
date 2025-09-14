; Inno Setup Script for AutoExtract Installer
; Save this as AutoExtractSetup.iss and open with Inno Setup Compiler

[Setup]
AppName=AutoExtract
AppVersion=1.0
DefaultDirName={pf}\AutoExtract
DefaultGroupName=AutoExtract
OutputBaseFilename=AutoExtractInstaller
PrivilegesRequired=admin

[Files]
Source: "extract.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\AutoExtract"; Filename: "{app}\extract.exe"

[Registry]
; Add context menu for .zip files
Root: HKCR; Subkey: "SystemFileAssociations\.zip\shell\Extract with AutoExtract"; ValueType: string; ValueName: ""; ValueData: "Extract with AutoExtract"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.zip\shell\Extract with AutoExtract"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\extract.exe"; Flags: uninsdeletevalue
Root: HKCR; Subkey: "SystemFileAssociations\.zip\shell\Extract with AutoExtract\command"; ValueType: string; ValueName: ""; ValueData: """{app}\extract.exe"" ""%1"""; Flags: uninsdeletekey

; Add context menu for .zip files under default handler
Root: HKCR; Subkey: "zipfile\shell\Extract with AutoExtract"; ValueType: string; ValueName: ""; ValueData: "Extract with AutoExtract"; Flags: uninsdeletekey
Root: HKCR; Subkey: "zipfile\shell\Extract with AutoExtract"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\extract.exe"; Flags: uninsdeletevalue
Root: HKCR; Subkey: "zipfile\shell\Extract with AutoExtract\command"; ValueType: string; ValueName: ""; ValueData: """{app}\extract.exe"" ""%1"""; Flags: uninsdeletekey

; Add context menu for .7z files
Root: HKCR; Subkey: "SystemFileAssociations\.7z\shell\Extract with AutoExtract"; ValueType: string; ValueName: ""; ValueData: "Extract with AutoExtract"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.7z\shell\Extract with AutoExtract"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\extract.exe"; Flags: uninsdeletevalue
Root: HKCR; Subkey: "SystemFileAssociations\.7z\shell\Extract with AutoExtract\command"; ValueType: string; ValueName: ""; ValueData: """{app}\extract.exe"" ""%1"""; Flags: uninsdeletekey

; Add context menu for .7z files under default handler
Root: HKCR; Subkey: "7zfile\shell\Extract with AutoExtract"; ValueType: string; ValueName: ""; ValueData: "Extract with AutoExtract"; Flags: uninsdeletekey
Root: HKCR; Subkey: "7zfile\shell\Extract with AutoExtract"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\extract.exe"; Flags: uninsdeletevalue
Root: HKCR; Subkey: "7zfile\shell\Extract with AutoExtract\command"; ValueType: string; ValueName: ""; ValueData: """{app}\extract.exe"" ""%1"""; Flags: uninsdeletekey
[Tasks]
Name: "contextmenu"; Description: "Add right-click context menu for zip/7z files"; GroupDescription: "Additional Options:"; Flags: checkedonce
[Code]
function AddContextMenu: Boolean;
begin
	Result := IsTaskSelected('contextmenu');
end;

[UninstallDelete]
Type: dirifempty; Name: "{app}"

[Run]
Filename: "{app}\extract.exe"; Description: "Run AutoExtract"; Flags: postinstall nowait skipifsilent; Check: IsPostInstall

[Code]
function IsPostInstall: Boolean;
begin
	Result := True;
end;
