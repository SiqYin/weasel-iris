; Iris Shanghainese Keyboard (小鸢吴语输入法 Windows 版) installation script
!include FileFunc.nsh
!include LogicLib.nsh
!include MUI2.nsh
!include x64.nsh
!include winVer.nsh

Unicode true

;--------------------------------
; General

!ifndef WEASEL_VERSION
!define WEASEL_VERSION 0.1.0
!endif

!ifndef WEASEL_BUILD
!define WEASEL_BUILD 0
!endif

!define IRISWU_ROOT $INSTDIR\iriswu-${WEASEL_VERSION}
!define REG_UNINST_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\IrisWu"

; The name of the installer
Name "小鸢吴语输入法 ${WEASEL_VERSION}"

; The file to write
OutFile "archives\IrisWu-Windows-${PRODUCT_VERSION}-setup.exe"

VIProductVersion "${WEASEL_VERSION}.${WEASEL_BUILD}"
VIAddVersionKey /LANG=2052 "ProductName" "小鸢吴语输入法"
VIAddVersionKey /LANG=2052 "Comments" "Powered by RIME | Iris Shanghainese Keyboard"
VIAddVersionKey /LANG=2052 "CompanyName" "SiqYin"
VIAddVersionKey /LANG=2052 "LegalCopyright" "GPL-3.0 SiqYin / RIME Developers"
VIAddVersionKey /LANG=2052 "FileDescription" "小鸢吴语输入法 Windows 安装程序"
VIAddVersionKey /LANG=2052 "FileVersion" "${WEASEL_VERSION}"

!define MUI_ICON ..\resource\iris_app.ico
!define MUI_UNICON ..\resource\iris_app.ico
SetCompressor /SOLID lzma

; Request application privileges for Windows Vista+
RequestExecutionLevel admin

;--------------------------------
; Pages

!insertmacro MUI_PAGE_LICENSE "LICENSE.txt"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_UNPAGE_FINISH

;--------------------------------
; Languages

!insertmacro MUI_LANGUAGE "SimpChinese"
LangString DISPLAYNAME ${LANG_SIMPCHINESE} "小鸢吴语输入法"
LangString LNKFORMANUAL ${LANG_SIMPCHINESE} "【小鸢吴语】说明书"
LangString LNKFORSETTING ${LANG_SIMPCHINESE} "【小鸢吴语】输入法设定"
LangString LNKFORDICT ${LANG_SIMPCHINESE} "【小鸢吴语】用户词典管理"
LangString LNKFORSYNC ${LANG_SIMPCHINESE} "【小鸢吴语】用户资料同步"
LangString LNKFORDEPLOY ${LANG_SIMPCHINESE} "【小鸢吴语】重新部署"
LangString LNKFORSERVER ${LANG_SIMPCHINESE} "小鸢吴语算法服务"
LangString LNKFORUSERFOLDER ${LANG_SIMPCHINESE} "【小鸢吴语】用户文件夹"
LangString LNKFORAPPFOLDER ${LANG_SIMPCHINESE} "【小鸢吴语】程序文件夹"
LangString LNKFORUPDATER ${LANG_SIMPCHINESE} "【小鸢吴语】检查新版本"
LangString LNKFORSETUP ${LANG_SIMPCHINESE} "【小鸢吴语】安装选项"
LangString LNKFORUNINSTALL ${LANG_SIMPCHINESE} "卸载小鸢吴语"
LangString CONFIRMATION ${LANG_SIMPCHINESE} '安装前，请先卸载旧版本的小鸢吴语。$\n$\n点击 "确定" 移除旧版本，或点击 "取消" 放弃本次安装。'
LangString SYSTEMVERSIONNOTOK ${LANG_SIMPCHINESE} "您的系统不被支持，最低系统要求：Windows 8.1！"
LangString AUTOCHKUPDATE ${LANG_SIMPCHINESE} "自动检查版本更新？"

!insertmacro MUI_LANGUAGE "TradChinese"
LangString DISPLAYNAME ${LANG_TRADCHINESE} "小鳶吳語輸入法"
LangString LNKFORMANUAL ${LANG_TRADCHINESE} "【小鳶吳語】說明書"
LangString LNKFORSETTING ${LANG_TRADCHINESE} "【小鳶吳語】輸入法設定"
LangString LNKFORDICT ${LANG_TRADCHINESE} "【小鳶吳語】用戶詞典管理"
LangString LNKFORSYNC ${LANG_TRADCHINESE} "【小鳶吳語】用戶資料同步"
LangString LNKFORDEPLOY ${LANG_TRADCHINESE} "【小鳶吳語】重新部署"
LangString LNKFORSERVER ${LANG_TRADCHINESE} "小鳶吳語算法服務"
LangString LNKFORUSERFOLDER ${LANG_TRADCHINESE} "【小鳶吳語】用戶文件夾"
LangString LNKFORAPPFOLDER ${LANG_TRADCHINESE} "【小鳶吳語】程序文件夾"
LangString LNKFORUPDATER ${LANG_TRADCHINESE} "【小鳶吳語】檢查新版本"
LangString LNKFORSETUP ${LANG_TRADCHINESE} "【小鳶吳語】安裝選項"
LangString LNKFORUNINSTALL ${LANG_TRADCHINESE} "卸載小鳶吳語"
LangString CONFIRMATION ${LANG_TRADCHINESE} "安裝前，請先卸載舊版本的小鳶吳語。$\n$\n按下「確定」移除舊版本，按下「取消」放棄本次安裝。"
LangString SYSTEMVERSIONNOTOK ${LANG_TRADCHINESE} "您的系統不被支持，最低系統要求：Windows 8.1！"
LangString AUTOCHKUPDATE ${LANG_TRADCHINESE} "自動檢查版本更新？"

!insertmacro MUI_LANGUAGE "Japanese"
LangString DISPLAYNAME ${LANG_JAPANESE} "小鳶呉越語入力法"
LangString LNKFORMANUAL ${LANG_JAPANESE} "【小鳶呉越語】説明書"
LangString LNKFORSETTING ${LANG_JAPANESE} "【小鳶呉越語】設定"
LangString LNKFORDICT ${LANG_JAPANESE} "【小鳶呉越語】ユーザー辞書管理"
LangString LNKFORSYNC ${LANG_JAPANESE} "【小鳶呉越語】ユーザーデータ同期"
LangString LNKFORDEPLOY ${LANG_JAPANESE} "【小鳶呉越語】再デプロイ"
LangString LNKFORSERVER ${LANG_JAPANESE} "小鳶呉越語サービス"
LangString LNKFORUSERFOLDER ${LANG_JAPANESE} "【小鳶呉越語】ユーザーフォルダ"
LangString LNKFORAPPFOLDER ${LANG_JAPANESE} "【小鳶呉越語】プログラムフォルダ"
LangString LNKFORUPDATER ${LANG_JAPANESE} "【小鳶呉越語】更新を確認"
LangString LNKFORSETUP ${LANG_JAPANESE} "【小鳶呉越語】インストール設定"
LangString LNKFORUNINSTALL ${LANG_JAPANESE} "小鳶呉越語をアンインストール"
LangString CONFIRMATION ${LANG_JAPANESE} "インストール前に旧バージョンの小鳶呉越語を削除します。$\n$\n「OK」で続行、「キャンセル」で中止します。"
LangString SYSTEMVERSIONNOTOK ${LANG_JAPANESE} "このシステムはサポートされていません。Windows 8.1 以降が必要です。"
LangString AUTOCHKUPDATE ${LANG_JAPANESE} "自動的に更新を確認しますか？"

!insertmacro MUI_LANGUAGE "English"
LangString DISPLAYNAME ${LANG_ENGLISH} "Iris Shanghainese"
LangString LNKFORMANUAL ${LANG_ENGLISH} "Iris Shanghainese Manual"
LangString LNKFORSETTING ${LANG_ENGLISH} "Iris Shanghainese Settings"
LangString LNKFORDICT ${LANG_ENGLISH} "Iris Shanghainese Dictionary Manager"
LangString LNKFORSYNC ${LANG_ENGLISH} "Iris Shanghainese Sync User Profile"
LangString LNKFORDEPLOY ${LANG_ENGLISH} "Iris Shanghainese Deploy"
LangString LNKFORSERVER ${LANG_ENGLISH} "Iris Shanghainese Server"
LangString LNKFORUSERFOLDER ${LANG_ENGLISH} "Iris Shanghainese User Folder"
LangString LNKFORAPPFOLDER ${LANG_ENGLISH} "Iris Shanghainese App Folder"
LangString LNKFORUPDATER ${LANG_ENGLISH} "Iris Shanghainese Check for Updates"
LangString LNKFORSETUP ${LANG_ENGLISH} "Iris Shanghainese Installation Preference"
LangString LNKFORUNINSTALL ${LANG_ENGLISH} "Uninstall Iris Shanghainese"
LangString CONFIRMATION ${LANG_ENGLISH} "Before installation, please uninstall the old version of Iris Shanghainese.$\n$\nPress 'OK' to remove the old version, or 'Cancel' to abort installation."
LangString SYSTEMVERSIONNOTOK ${LANG_ENGLISH} "Your system is not supported, minimum system required: Windows 8.1!"
LangString AUTOCHKUPDATE ${LANG_ENGLISH} "Automatically check for updates?"

;--------------------------------

Function .onInit
  ${IfNot} ${AtLeastWin8.1}
    IfSilent toquit
    MessageBox MB_OK '$(SYSTEMVERSIONNOTOK)'
toquit:
    Quit
  ${EndIf}

  ReadRegStr $R0 HKLM "Software\SiqYin\IrisWu" "InstallDir"
  StrCmp $R0 "" 0 skip
  ${If} ${AtLeastWin11}
    ${If} ${IsNativeARM64}
      StrCpy $INSTDIR "$PROGRAMFILES64\IrisWu"
    ${ElseIf} ${IsNativeAMD64}
      StrCpy $INSTDIR "$PROGRAMFILES64\IrisWu"
    ${Else}
      StrCpy $INSTDIR "$PROGRAMFILES\IrisWu"
    ${Endif}
  ${Else}
    ${If} ${IsNativeAMD64}
      StrCpy $INSTDIR "$PROGRAMFILES64\IrisWu"
    ${Else}
      StrCpy $INSTDIR "$PROGRAMFILES\IrisWu"
    ${Endif}
  ${Endif}
skip:
  ReadRegStr $R0 HKLM \
  "Software\Microsoft\Windows\CurrentVersion\Uninstall\IrisWu" \
  "UninstallString"
  StrCmp $R0 "" done

  StrCpy $0 "Upgrade"
  IfSilent uninst 0
  MessageBox MB_OKCANCEL|MB_ICONINFORMATION "$(CONFIRMATION)" IDOK uninst
  Abort

uninst:
  ReadRegStr $R1 HKLM SOFTWARE\SiqYin\IrisWu "WeaselRoot"
  StrCmp $R1 "" call_uninstaller
  IfFileExists $R1\data\*.* 0 call_uninstaller
  CreateDirectory $TEMP\iriswu-backup
  CopyFiles $R1\data\*.* $TEMP\iriswu-backup

call_uninstaller:
  ExecWait '"$R1\IrisWuServer.exe" /quit'
  ; Keep TSF profiles during upgrades so Windows does not add a default IME.
  ; NEVER touch HKLM SOFTWARE\Rime (coexistence isolation with official Weasel)!
  DeleteRegKey HKLM SOFTWARE\SiqYin\IrisWu
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\IrisWu"
  ${If} ${IsNativeARM64}
    SetRegView 64
  ${ElseIf} ${IsNativeAMD64}
    SetRegView 64
  ${Endif}
  DeleteRegValue HKLM "Software\Microsoft\Windows\CurrentVersion\Run" "IrisWuServer"
  SetRegView 32
  Delete  "$R1\data\opencc\*.*"
  Delete  "$R1\data\*.*"
  Delete  "$R1\*.*"
  RMDir   "$R1\data\opencc"
  RMDir   "$R1\data"
  RMDir   "$R1"
  SetShellVarContext all
  Delete  "$SMPROGRAMS\$(DISPLAYNAME)\*.*"
  RMDir  "$SMPROGRAMS\$(DISPLAYNAME)"
  SetRebootFlag true
  Sleep 800

done:
FunctionEnd

InstallDirRegKey HKLM "Software\SiqYin\IrisWu" "InstallDir"

Section "IrisWu"

  SectionIn RO

  WriteRegStr HKLM SOFTWARE\SiqYin\IrisWu "InstallDir" "$INSTDIR"

  StrCpy $INSTDIR "${IRISWU_ROOT}"

  ${If} $0 != "Upgrade"
    IfFileExists "$INSTDIR\IrisWuServer.exe" 0 +2
    ExecWait '"$INSTDIR\IrisWuServer.exe" /quit'
  ${EndIf}

  SetOverwrite try
  SetOutPath $INSTDIR

  IfFileExists $TEMP\iriswu-backup\*.* 0 program_files
  CreateDirectory $INSTDIR\data
  CopyFiles $TEMP\iriswu-backup\*.* $INSTDIR\data
  RMDir /r $TEMP\iriswu-backup

program_files:
  File "LICENSE.txt"
  File "README.txt"
  File "7-zip-license.txt"
  File "7z.dll"
  File "7z.exe"
  File "COPYING-curl.txt"
  File "curl.exe"
  File "curl-ca-bundle.crt"
  File "rime-install.bat"
  File "rime-install-config.bat"
  File "start_service.bat"
  File "stop_service.bat"
  File "iriswu.dll"
  ${If} ${RunningX64}
    File "iriswux64.dll"
  ${EndIf}
  ${If} ${IsNativeARM64}
    File /nonfatal "iriswuARM.dll"
    File /nonfatal "iriswuARM64.dll"
    File /nonfatal "iriswuARM64X.dll"
  ${EndIf}
  ${If} ${AtLeastWin11}
    ${If} ${IsNativeARM64}
      File "IrisWuDeployer.exe"
      File "IrisWuServer.exe"
      File "rime.dll"
    ${ElseIf} ${IsNativeAMD64}
      File "IrisWuDeployer.exe"
      File "IrisWuServer.exe"
      File "rime.dll"
    ${Else}
      File "Win32\IrisWuDeployer.exe"
      File "Win32\IrisWuServer.exe"
      File "Win32\rime.dll"
    ${Endif}
  ${Else}
    ${If} ${IsNativeAMD64}
      File "IrisWuDeployer.exe"
      File "IrisWuServer.exe"
      File "rime.dll"
    ${Else}
      File "Win32\IrisWuDeployer.exe"
      File "Win32\IrisWuServer.exe"
      File "Win32\rime.dll"
    ${Endif}
  ${Endif}

  File "IrisWuSetup.exe"
  File "WeaselLanguageProfile.ps1"
  ; shared data files
  SetOutPath $INSTDIR\data
  File "data\*.yaml"
  File /nonfatal "data\*.txt"
  File /nonfatal "data\*.gram"
  File /nonfatal "data\*.ico"
  ; lua scripts (lumozy.lua etc.)
  SetOutPath $INSTDIR\data\lua
  File /nonfatal "data\lua\*.*"
  ; prebuilt Rime dictionaries (免首启编译)
  SetOutPath $INSTDIR\data\build
  File /nonfatal /x "*.table.txt" "data\build\*.*"
  ; opencc data files
  SetOutPath $INSTDIR\data\opencc
  File "data\opencc\*.json"
  File "data\opencc\*.ocd*"
  File /nonfatal "data\opencc\*.txt"

  SetOutPath $INSTDIR

  StrCpy $R2 "/i"
  ${GetParameters} $R0
  ClearErrors
  ${GetOptions} $R0 "/S" $R1
  IfErrors +2 0
  StrCpy $R2 "/s"
  ${GetOptions} $R0 "/T" $R1
  IfErrors +2 0
  StrCpy $R2 "/t"

  ExecWait '"$INSTDIR\IrisWuSetup.exe" $R2'

  WriteRegStr HKLM "${REG_UNINST_KEY}" "DisplayName" "$(DISPLAYNAME)"
  WriteRegStr HKLM "${REG_UNINST_KEY}" "DisplayIcon" '"$INSTDIR\IrisWuServer.exe"'
  WriteRegStr HKLM "${REG_UNINST_KEY}" "DisplayVersion" "${WEASEL_VERSION}.${WEASEL_BUILD}"
  WriteRegStr HKLM "${REG_UNINST_KEY}" "UninstallString" '"$INSTDIR\uninstall.exe"'
  WriteRegStr HKLM "${REG_UNINST_KEY}" "Publisher" "SiqYin"
  WriteRegStr HKLM "${REG_UNINST_KEY}" "URLInfoAbout" "https://github.com/SiqYin/weasel-iris"
  WriteRegStr HKLM "${REG_UNINST_KEY}" "HelpLink" "https://github.com/SiqYin/weasel-iris/issues"
  WriteRegDWORD HKLM "${REG_UNINST_KEY}" "NoModify" 1
  WriteRegDWORD HKLM "${REG_UNINST_KEY}" "NoRepair" 1
  WriteUninstaller "$INSTDIR\uninstall.exe"

  IfSilent deploy_silently
  ExecWait "$INSTDIR\IrisWuDeployer.exe /install"
  GoTo deploy_done

  deploy_silently:
  ExecWait "$INSTDIR\IrisWuDeployer.exe /deploy"
  deploy_done:

  ${If} ${IsNativeARM64}
    SetRegView 64
  ${ElseIf} ${IsNativeAMD64}
    SetRegView 64
  ${Endif}
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Run" "IrisWuServer" "$INSTDIR\IrisWuServer.exe"
  Exec "$INSTDIR\IrisWuServer.exe"

  IfSilent DisableAutoCheckUpdate
  MessageBox MB_YESNO|MB_ICONINFORMATION "$(AUTOCHKUPDATE)" IDYES EnableAutoCheckUpdate
  DisableAutoCheckUpdate:
  WriteRegStr HKCU "Software\SiqYin\IrisWu\Updates" "CheckForUpdates" "0"
  GoTo end
  EnableAutoCheckUpdate:
  WriteRegStr HKCU "Software\SiqYin\IrisWu\Updates" "CheckForUpdates" "1"
  end:

  StrCmp $0 "Upgrade" 0 +2
  SetRebootFlag true

SectionEnd

Section "Start Menu Shortcuts"
  SetShellVarContext all
  CreateDirectory "$SMPROGRAMS\$(DISPLAYNAME)"
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORMANUAL).lnk" "$INSTDIR\README.txt"
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORSETTING).lnk" "$INSTDIR\IrisWuDeployer.exe" "" "$SYSDIR\shell32.dll" 21
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORDICT).lnk" "$INSTDIR\IrisWuDeployer.exe" "/dict" "$SYSDIR\shell32.dll" 6
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORSYNC).lnk" "$INSTDIR\IrisWuDeployer.exe" "/sync" "$SYSDIR\shell32.dll" 26
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORDEPLOY).lnk" "$INSTDIR\IrisWuDeployer.exe" "/deploy" "$SYSDIR\shell32.dll" 144
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORSERVER).lnk" "$INSTDIR\IrisWuServer.exe" "" "$INSTDIR\IrisWuServer.exe" 0
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORUSERFOLDER).lnk" "$INSTDIR\IrisWuServer.exe" "/userdir" "$SYSDIR\shell32.dll" 126
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORAPPFOLDER).lnk" "$INSTDIR\IrisWuServer.exe" "/weaseldir" "$SYSDIR\shell32.dll" 19
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORUPDATER).lnk" "$INSTDIR\IrisWuServer.exe" "/update" "$SYSDIR\shell32.dll" 13
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORSETUP).lnk" "$INSTDIR\IrisWuSetup.exe" "" "$SYSDIR\shell32.dll" 162
  CreateShortCut "$SMPROGRAMS\$(DISPLAYNAME)\$(LNKFORUNINSTALL).lnk" "$INSTDIR\uninstall.exe" "" "$INSTDIR\uninstall.exe" 0
SectionEnd

;--------------------------------
; Uninstaller

Section "Uninstall"

  ExecWait '"$INSTDIR\IrisWuServer.exe" /quit'
  ExecWait '"$INSTDIR\IrisWuSetup.exe" /u'

  ; NEVER delete HKLM SOFTWARE\Rime!
  DeleteRegKey HKLM SOFTWARE\SiqYin\IrisWu
  DeleteRegKey /ifempty HKLM SOFTWARE\SiqYin
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\IrisWu"
  ${If} ${IsNativeARM64}
    SetRegView 64
  ${ElseIf} ${IsNativeAMD64}
    SetRegView 64
  ${Endif}
  DeleteRegValue HKLM "Software\Microsoft\Windows\CurrentVersion\Run" "IrisWuServer"

  SetOutPath $TEMP
  Delete  "$INSTDIR\data\opencc\*.*"
  Delete  "$INSTDIR\data\*.*"
  Delete  "$INSTDIR\*.*"
  RMDir /r "$INSTDIR\data\lua"
  RMDir /r "$INSTDIR\data\build"
  RMDir  "$INSTDIR\data\opencc"
  RMDir  "$INSTDIR\data"
  RMDir  "$INSTDIR"
  SetShellVarContext all
  Delete  "$SMPROGRAMS\$(DISPLAYNAME)\*.*"
  RMDir  "$SMPROGRAMS\$(DISPLAYNAME)"

  SetRebootFlag true

SectionEnd
