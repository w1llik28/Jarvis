!macro customInstall
  WriteRegStr HKCU "Software\Classes\JarvisBrowser" "" "URL:Jarvis Browser"
  WriteRegStr HKCU "Software\Classes\JarvisBrowser" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\JarvisBrowser\shell\open\command" "" "$\"$INSTDIR\Jarvis Browser.exe$\" $\"%1$\""

  WriteRegStr HKCU "Software\Classes\http\OpenWithProgids" "JarvisBrowser" ""
  WriteRegStr HKCU "Software\Classes\https\OpenWithProgids" "JarvisBrowser" ""
  WriteRegStr HKCU "Software\Classes\.html\OpenWithProgids" "JarvisBrowser" ""
  WriteRegStr HKCU "Software\Classes\.htm\OpenWithProgids" "JarvisBrowser" ""
  WriteRegStr HKCU "Software\Classes\.pdf\OpenWithProgids" "JarvisBrowser" ""

  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser" "" "Jarvis Browser"
  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser\shell\open\command" "" "$\"$INSTDIR\Jarvis Browser.exe$\""
  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser\Capabilities" "ApplicationName" "Jarvis Browser"
  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser\Capabilities" "ApplicationDescription" "Webový prohlížeč s lokálním Ollama asistentem"
  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser\Capabilities" "ApplicationIcon" "$INSTDIR\Jarvis Browser.exe,0"
  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser\Capabilities\FileAssociations" ".html" "JarvisBrowser"
  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser\Capabilities\FileAssociations" ".htm" "JarvisBrowser"
  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser\Capabilities\FileAssociations" ".pdf" "JarvisBrowser"
  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser\Capabilities\URLAssociations" "http" "JarvisBrowser"
  WriteRegStr HKCU "Software\Clients\StartMenuInternet\JarvisBrowser\Capabilities\URLAssociations" "https" "JarvisBrowser"
  WriteRegStr HKCU "Software\RegisteredApplications" "Jarvis Browser" "Software\Clients\StartMenuInternet\JarvisBrowser\Capabilities"
!macroend

!macro customUnInstall
  DeleteRegKey HKCU "Software\Clients\StartMenuInternet\JarvisBrowser"
  DeleteRegValue HKCU "Software\RegisteredApplications" "Jarvis Browser"
  DeleteRegKey HKCU "Software\Classes\JarvisBrowser"
  DeleteRegValue HKCU "Software\Classes\http\OpenWithProgids" "JarvisBrowser"
  DeleteRegValue HKCU "Software\Classes\https\OpenWithProgids" "JarvisBrowser"
  DeleteRegValue HKCU "Software\Classes\.html\OpenWithProgids" "JarvisBrowser"
  DeleteRegValue HKCU "Software\Classes\.htm\OpenWithProgids" "JarvisBrowser"
  DeleteRegValue HKCU "Software\Classes\.pdf\OpenWithProgids" "JarvisBrowser"
!macroend
