; ==========================================================
;  MyOffice Windows installer (NSIS 3.x, Modern UI 2)
;
;  Build (from the repository root):
;    makensis installer\MyOffice.nsi
;  Options (all optional):
;    /DPRODUCT_VERSION=0.5.0        must be a.b.c
;    /DSRC_DIR=..\dist\MyOffice      folder that holds MyOffice.exe + Qt DLLs
;
;  All paths below are relative to this file (installer\).
;  Needs:  assets\setup.bmp  assets\header.bmp  assets\icons\*.ico
;          ..\logo.ico  ..\LICENSE
;  See docs/INSTALLER.md.
; ==========================================================

Unicode true
ManifestDPIAware true
SetCompressor /SOLID lzma
RequestExecutionLevel admin

; ---------- Settings (edit only this block) ----------
!define ASSETS_DIR    "assets"
!ifndef SRC_DIR
  !define SRC_DIR     "..\dist\MyOffice"
!endif

!define PRODUCT_NAME      "MyOffice"
!ifndef PRODUCT_VERSION
  !define PRODUCT_VERSION "0.5.0"
!endif
!define PRODUCT_PUBLISHER "Arsh"
!define PRODUCT_WEB_SITE  "https://github.com/arshc0der/myoffice"
!define APP_EXE           "MyOffice.exe"

!define PRODUCT_DIR_REGKEY      "Software\Microsoft\Windows\CurrentVersion\App Paths\${APP_EXE}"
!define PRODUCT_UNINST_KEY      "Software\Microsoft\Windows\CurrentVersion\Uninstall\${PRODUCT_NAME}"
!define PRODUCT_UNINST_ROOT_KEY "HKLM"

; ---------- Includes ----------
!include "MUI2.nsh"
!include "LogicLib.nsh"
!include "x64.nsh"

; ---------- General ----------
Name "${PRODUCT_NAME} ${PRODUCT_VERSION}"
OutFile "MYOFFICE_WIN_${PRODUCT_VERSION}.exe"
InstallDir "$PROGRAMFILES64\${PRODUCT_NAME}"
ShowInstDetails nevershow
ShowUnInstDetails nevershow
BrandingText "${PRODUCT_NAME} ${PRODUCT_VERSION} - free and open source"

VIProductVersion "${PRODUCT_VERSION}.0"
VIAddVersionKey "ProductName"     "${PRODUCT_NAME}"
VIAddVersionKey "FileVersion"     "${PRODUCT_VERSION}"
VIAddVersionKey "ProductVersion"  "${PRODUCT_VERSION}"
VIAddVersionKey "CompanyName"     "${PRODUCT_PUBLISHER}"
VIAddVersionKey "LegalCopyright"  "(c) ${PRODUCT_PUBLISHER}"
VIAddVersionKey "FileDescription" "${PRODUCT_NAME} Setup"

; ---------- Modern UI look ----------
!define MUI_ABORTWARNING
!define MUI_ICON   "..\logo.ico"
!define MUI_UNICON "..\logo.ico"

; Sidebar on Welcome / Finish pages (164x314, 24-bit BMP)
!define MUI_WELCOMEFINISHPAGE_BITMAP   "${ASSETS_DIR}\setup.bmp"
!define MUI_UNWELCOMEFINISHPAGE_BITMAP "${ASSETS_DIR}\setup.bmp"

; Banner on the inner pages (150x57, 24-bit BMP)
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_BITMAP   "${ASSETS_DIR}\header.bmp"
!define MUI_HEADERIMAGE_UNBITMAP "${ASSETS_DIR}\header.bmp"
!define MUI_HEADERIMAGE_RIGHT

; Welcome page text
!define MUI_WELCOMEPAGE_TITLE "Welcome to ${PRODUCT_NAME} ${PRODUCT_VERSION}"
!define MUI_WELCOMEPAGE_TEXT "This wizard will install ${PRODUCT_NAME} on your computer.$\r$\n$\r$\n${PRODUCT_NAME} lets you create and edit documents (MyWord), spreadsheets (MyExcel) and presentations (MyPowerPoint) - free and open source.$\r$\n$\r$\nClick Next to continue."

; Components page: show the description under the list
!define MUI_COMPONENTSPAGE_SMALLDESC

; Finish page
!define MUI_FINISHPAGE_TITLE "${PRODUCT_NAME} is ready"
!define MUI_FINISHPAGE_RUN ""
!define MUI_FINISHPAGE_RUN_TEXT "Launch ${PRODUCT_NAME}"
!define MUI_FINISHPAGE_RUN_FUNCTION LaunchApp
!define MUI_FINISHPAGE_SHOWREADME ""
!define MUI_FINISHPAGE_SHOWREADME_TEXT "Choose ${PRODUCT_NAME} as the default app for Office files"
!define MUI_FINISHPAGE_SHOWREADME_FUNCTION OpenDefaultApps
!define MUI_FINISHPAGE_SHOWREADME_NOTCHECKED
!define MUI_FINISHPAGE_LINK "Visit the ${PRODUCT_NAME} project on GitHub"
!define MUI_FINISHPAGE_LINK_LOCATION "${PRODUCT_WEB_SITE}"

; ---------- Installer pages ----------
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "..\LICENSE"
!insertmacro MUI_PAGE_COMPONENTS
; Always keep the install folder named MyOffice (applies to the next page only)
!define MUI_PAGE_CUSTOMFUNCTION_LEAVE DirLeave
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

; ---------- Uninstaller pages ----------
!insertmacro MUI_UNPAGE_WELCOME
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_UNPAGE_FINISH

!insertmacro MUI_LANGUAGE "English"

; ----------------------------------------------------------
;  Macros: register / remove one file type
;    ext   = ".docx"      key = icon name "docx"   desc = shown in Explorer
;  ProgID is MyOffice.<ext without dot>, e.g. MyOffice.docx
; ----------------------------------------------------------
!macro RegisterType ext key desc
  WriteRegStr HKLM "Software\Classes\MyOffice${ext}" "" "${desc}"
  WriteRegStr HKLM "Software\Classes\MyOffice${ext}\DefaultIcon" "" "$INSTDIR\icons\${key}.ico"
  WriteRegStr HKLM "Software\Classes\MyOffice${ext}\shell\open" "" "Open with ${PRODUCT_NAME}"
  WriteRegStr HKLM "Software\Classes\MyOffice${ext}\shell\open\command" "" '"$INSTDIR\${APP_EXE}" "%1"'
  WriteRegStr HKLM "Software\Classes\Applications\${APP_EXE}\SupportedTypes" "${ext}" ""
  WriteRegStr HKLM "Software\Classes\${ext}\OpenWithProgids" "MyOffice${ext}" ""
!macroend

!macro UnregisterType ext
  DeleteRegValue HKLM "Software\Classes\${ext}\OpenWithProgids" "MyOffice${ext}"
  DeleteRegKey   HKLM "Software\Classes\MyOffice${ext}"
!macroend

; ==========================================================
;  Install sections
; ==========================================================
Section "${PRODUCT_NAME} (required)" SecMain
  SectionIn RO
  SetOutPath "$INSTDIR"
  SetOverwrite on

  File /r "${SRC_DIR}\*.*"

  WriteUninstaller "$INSTDIR\uninst.exe"

  ; Add/Remove Programs entry
  WriteRegStr   ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayName"     "${PRODUCT_NAME}"
  WriteRegStr   ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayVersion"  "${PRODUCT_VERSION}"
  WriteRegStr   ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "Publisher"       "${PRODUCT_PUBLISHER}"
  WriteRegStr   ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "URLInfoAbout"    "${PRODUCT_WEB_SITE}"
  WriteRegStr   ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayIcon"     "$INSTDIR\${APP_EXE}"
  WriteRegStr   ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr   ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "UninstallString" "$INSTDIR\uninst.exe"
  WriteRegDWORD ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "NoModify" 1
  WriteRegDWORD ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "NoRepair" 1

  SectionGetSize ${SecMain} $0
  WriteRegDWORD ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "EstimatedSize" $0

  ; "Run" dialog / App Paths
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_DIR_REGKEY}" "" "$INSTDIR\${APP_EXE}"
SectionEnd

Section "Start Menu shortcuts" SecStartMenu
  CreateDirectory "$SMPROGRAMS\${PRODUCT_NAME}"
  CreateShortCut "$SMPROGRAMS\${PRODUCT_NAME}\${PRODUCT_NAME}.lnk" "$INSTDIR\${APP_EXE}"
  WriteIniStr "$INSTDIR\${PRODUCT_NAME}.url" "InternetShortcut" "URL" "${PRODUCT_WEB_SITE}"
  CreateShortCut "$SMPROGRAMS\${PRODUCT_NAME}\Website.lnk" "$INSTDIR\${PRODUCT_NAME}.url"
  CreateShortCut "$SMPROGRAMS\${PRODUCT_NAME}\Uninstall.lnk" "$INSTDIR\uninst.exe"
SectionEnd

Section "Desktop shortcut" SecDesktop
  CreateShortCut "$DESKTOP\${PRODUCT_NAME}.lnk" "$INSTDIR\${APP_EXE}"
SectionEnd

Section "File types and icons (DOCX, XLSX, PPTX, CSV, HTML)" SecAssoc
  ; Copy the file-type icons
  SetOutPath "$INSTDIR\icons"
  File "${ASSETS_DIR}\icons\*.ico"
  SetOutPath "$INSTDIR"

  ; "Open with" support
  WriteRegStr HKLM "Software\Classes\Applications\${APP_EXE}" "FriendlyAppName" "${PRODUCT_NAME}"
  WriteRegStr HKLM "Software\Classes\Applications\${APP_EXE}\shell\open\command" "" '"$INSTDIR\${APP_EXE}" "%1"'

  ; One entry per file type: name + icon + open command.
  ; Windows shows the icon once MyOffice is the default app for that type.
  !insertmacro RegisterType ".docx" "docx" "MyOffice Word Document"
  !insertmacro RegisterType ".xlsx" "xlsx" "MyOffice Excel Workbook"
  !insertmacro RegisterType ".pptx" "pptx" "MyOffice PowerPoint Presentation"
  !insertmacro RegisterType ".csv"  "csv"  "MyOffice CSV Spreadsheet"
  !insertmacro RegisterType ".html" "html" "MyOffice HTML Document"
  !insertmacro RegisterType ".htm"  "html" "MyOffice HTML Document"

  ; Tell Explorer that associations changed
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, i 0, i 0)'
SectionEnd

; Component descriptions (shown on the Components page)
!insertmacro MUI_FUNCTION_DESCRIPTION_BEGIN
  !insertmacro MUI_DESCRIPTION_TEXT ${SecMain}      "The ${PRODUCT_NAME} application: MyWord, MyExcel and MyPowerPoint."
  !insertmacro MUI_DESCRIPTION_TEXT ${SecStartMenu} "Add ${PRODUCT_NAME} to the Start Menu."
  !insertmacro MUI_DESCRIPTION_TEXT ${SecDesktop}   "Create a ${PRODUCT_NAME} shortcut on the desktop."
  !insertmacro MUI_DESCRIPTION_TEXT ${SecAssoc}     "Give DOCX, XLSX, PPTX, CSV and HTML files the ${PRODUCT_NAME} icons and list ${PRODUCT_NAME} under 'Open with'. Your default programs are not changed. Everything is removed when you uninstall."
!insertmacro MUI_FUNCTION_DESCRIPTION_END

; ==========================================================
;  Installer functions
; ==========================================================
Function .onInit
  ; Only allow one installer at a time
  System::Call 'kernel32::CreateMutex(i 0, i 0, t "MyOfficeSetupMutex") i .r1 ?e'
  Pop $R0
  ${If} $R0 != 0
    MessageBox MB_OK|MB_ICONEXCLAMATION "The ${PRODUCT_NAME} installer is already running."
    Abort
  ${EndIf}

  ; 64-bit Windows only (the app installs into Program Files)
  ${IfNot} ${RunningX64}
    MessageBox MB_OK|MB_ICONSTOP "${PRODUCT_NAME} requires a 64-bit version of Windows."
    Abort
  ${EndIf}

  SetRegView 64
  SetShellVarContext all

  ; Upgrade: offer to remove the previous version first
  ReadRegStr $R1 ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "InstallLocation"
  ReadRegStr $R2 ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "UninstallString"
  ${If} $R1 != ""
    StrCpy $INSTDIR $R1
  ${EndIf}

  ${If} $R2 != ""
  ${AndIf} ${FileExists} "$R2"
    MessageBox MB_YESNO|MB_ICONQUESTION "${PRODUCT_NAME} is already installed.$\r$\n$\r$\nRemove the old version and continue?" IDYES upgrade_go
    Abort
    upgrade_go:
    ExecWait '"$R2" /S _?=$R1'
    Delete "$R2"
    RMDir "$R1"
  ${EndIf}
FunctionEnd

; Make sure the chosen folder ends in "MyOffice" (keeps uninstall safe)
Function DirLeave
  StrLen $0 "${PRODUCT_NAME}"
  StrCpy $1 "$INSTDIR" "" -$0
  ${If} $1 != "${PRODUCT_NAME}"
    StrCpy $INSTDIR "$INSTDIR\${PRODUCT_NAME}"
  ${EndIf}
FunctionEnd

; Opens Windows "Default apps" so the user can pick MyOffice
Function OpenDefaultApps
  Exec '"$WINDIR\explorer.exe" ms-settings:defaultapps'
FunctionEnd

; Start the app as the normal user, not elevated
Function LaunchApp
  Exec '"$WINDIR\explorer.exe" "$INSTDIR\${APP_EXE}"'
FunctionEnd

; ==========================================================
;  Uninstaller
; ==========================================================
Function un.onInit
  SetRegView 64
  SetShellVarContext all
FunctionEnd

Section Uninstall
  ; Shortcuts
  Delete "$DESKTOP\${PRODUCT_NAME}.lnk"
  RMDir /r "$SMPROGRAMS\${PRODUCT_NAME}"

  ; Registry
  DeleteRegKey ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}"
  DeleteRegKey ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_DIR_REGKEY}"
  DeleteRegKey HKLM "Software\Classes\Applications\${APP_EXE}"

  ; File types: remove icons, names, open commands and "Open with" entries
  !insertmacro UnregisterType ".docx"
  !insertmacro UnregisterType ".xlsx"
  !insertmacro UnregisterType ".pptx"
  !insertmacro UnregisterType ".csv"
  !insertmacro UnregisterType ".html"
  !insertmacro UnregisterType ".htm"
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, i 0, i 0)'

  ; Files: only wipe the whole folder if it is really the MyOffice folder
  StrLen $0 "${PRODUCT_NAME}"
  StrCpy $1 "$INSTDIR" "" -$0
  ${If} $1 == "${PRODUCT_NAME}"
    RMDir /r "$INSTDIR"
  ${Else}
    Delete "$INSTDIR\${APP_EXE}"
    Delete "$INSTDIR\${PRODUCT_NAME}.url"
    Delete "$INSTDIR\uninst.exe"
    RMDir "$INSTDIR"
  ${EndIf}

  SetAutoClose false
SectionEnd
