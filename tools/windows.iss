; Inno-Setup-Skript für das JamMan Card Tool (Windows)
;
; Anlaß 1.12.2026: Julius — »lässt sich auch ein komfortabler jamman installer für mac und
; win realisieren«. Bisher gab es nur ein ZIP zum Entpacken; der Nutzer musste selbst
; Verknüpfungen anlegen.
;
; Dieser Setup installiert in den Programmordner, legt Startmenü- und (auf Wunsch)
; Schreibtisch-Verknüpfung an, bringt einen Deinstallierer mit und prüft, ob Python 3
; vorhanden ist — ohne Python startet das Werkzeug nicht, und das soll der Installer
; sagen, nicht erst der Doppelklick.
;
; Datei ist UTF-8 MIT BOM — Inno liest die Umlaute sonst falsch.
;
; Bauen:  ISCC.exe /DAppVersion=3.145.6 tools\windows.iss
; Dateien müssen vorher im Ordner ..\paket\ liegen (macht der Bau-Ablauf).

[Setup]
AppId={{5B7D2E91-3C24-4F58-9A61-0D2E7C48B3F2}
AppName=JamMan Card Tool
AppVersion={#AppVersion}
AppVerName=JamMan Card Tool {#AppVersion}
AppPublisher=Julius Krause
AppPublisherURL=https://www.julius-k.de/tool/
AppSupportURL=https://github.com/Suilui1/jamman-card-tool/issues
; EIGENER BENUTZERORDNER, nicht Program Files (1.12.2026).
; Das Werkzeug aktualisiert sich selbst: es holt das neue ZIP und ersetzt seine
; Programmdateien. In »Program Files« dürfte es das nicht (kein Schreibrecht ohne
; Administrator), und die Selbstaktualisierung meldete »Die Programmdateien lassen sich
; hier nicht ersetzen«. Im Benutzerordner geht es ohne Nachfrage.
DefaultDirName={localappdata}\Programs\JamMan Card Tool
DefaultGroupName=JamMan Card Tool
DisableProgramGroupPage=yes
OutputDir=..\dist-installer
OutputBaseFilename=JamMan-Card-Tool-windows-setup
SetupIconFile=..\jamman.ico
UninstallDisplayIcon={app}\jamman.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
; Ohne Administratorrechte: der Installer schreibt nur in den eigenen Ordner.
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog

[Languages]
Name: "german"; MessagesFile: "compiler:Languages\German.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
; Programmdateien — der Ordner ..\paket\ wird vom Bau-Ablauf gefüllt.
; Ein .exe gibt es (noch) nicht: das Werkzeug ist Python und startet über die
; Verknüpfung auf starte-jamman.vbs (ohne Konsolenfenster).
Source: "..\paket\JamMan-Windows.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\paket\starte-jamman.vbs"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\paket\jamman.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\paket\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\paket\README.de.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\paket\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\paket\.jamman\*"; DestDir: "{app}\.jamman"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\paket\Hilfe-Help-Aide-Ayuda-帮助\*"; DestDir: "{app}\Hilfe"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
; Verknüpfung auf die .vbs: startet ohne schwarzes Konsolenfenster (22.11.2026).
Name: "{group}\JamMan Card Tool"; Filename: "{app}\starte-jamman.vbs"; WorkingDir: "{app}"; IconFilename: "{app}\jamman.ico"
Name: "{group}\Deinstallieren"; Filename: "{uninstallexe}"
Name: "{autodesktop}\JamMan Card Tool"; Filename: "{app}\starte-jamman.vbs"; WorkingDir: "{app}"; IconFilename: "{app}\jamman.ico"; Tasks: desktopicon

[Run]
Filename: "{app}\starte-jamman.vbs"; Description: "{cm:LaunchProgram,JamMan Card Tool}"; Flags: nowait postinstall skipifsilent shellexec

[Code]
// Python 3 prüfen: Das Werkzeug braucht Python mit tkinter. Fehlt es, sagt der Installer
// es beim Start deutlich — statt daß später ein Fenster kurz aufblitzt und wieder zugeht.
function PythonFehlt(): Boolean;
var
  Ergebnis: Integer;
begin
  Result := not (
    Exec('python.exe', '-c "import tkinter"', '', SW_HIDE, ewWaitUntilTerminated, Ergebnis) and (Ergebnis = 0)
  );
end;

procedure InitializeWizard();
begin
  if PythonFehlt() then
  begin
    if MsgBox('Auf diesem Rechner wurde kein Python 3 mit tkinter gefunden.' + #13#10#13#10 +
              'Das JamMan Card Tool braucht Python. Auf python.org gibt es den Installer;' + #13#10 +
              'achte dort auf »Add python.exe to PATH«.' + #13#10#13#10 +
              'Trotzdem fortfahren?', mbConfirmation, MB_YESNO) = IDNO then
      Abort;
  end;
end;
