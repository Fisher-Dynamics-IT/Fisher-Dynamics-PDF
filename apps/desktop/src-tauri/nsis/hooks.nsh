!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr SHCTX "Software\Classes\FisherDynamics.PDF" "" "Fisher Dynamics PDF Document"
  WriteRegStr SHCTX "Software\Classes\FisherDynamics.PDF" "FriendlyTypeName" "Fisher Dynamics PDF Document"
  WriteRegStr SHCTX "Software\Classes\FisherDynamics.PDF\DefaultIcon" "" "$INSTDIR\fisher-dynamics-pdf.exe,0"
  WriteRegStr SHCTX "Software\Classes\FisherDynamics.PDF\shell\open\command" "" '"$INSTDIR\fisher-dynamics-pdf.exe" "%1"'
  WriteRegStr SHCTX "Software\Classes\.pdf\OpenWithProgids" "FisherDynamics.PDF" ""
  WriteRegStr SHCTX "Software\Classes\Applications\fisher-dynamics-pdf.exe\SupportedTypes" ".pdf" ""
  WriteRegStr SHCTX "Software\Classes\Applications\fisher-dynamics-pdf.exe\shell\open\command" "" '"$INSTDIR\fisher-dynamics-pdf.exe" "%1"'
  WriteRegStr SHCTX "Software\Fisher Dynamics PDF\Capabilities" "ApplicationName" "Fisher Dynamics PDF"
  WriteRegStr SHCTX "Software\Fisher Dynamics PDF\Capabilities" "ApplicationDescription" "Free offline PDF viewer and editor"
  WriteRegStr SHCTX "Software\Fisher Dynamics PDF\Capabilities\FileAssociations" ".pdf" "FisherDynamics.PDF"
  WriteRegStr SHCTX "Software\RegisteredApplications" "Fisher Dynamics PDF" "Software\Fisher Dynamics PDF\Capabilities"
  System::Call 'shell32.dll::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
!macroend

!macro NSIS_HOOK_POSTUNINSTALL
  DeleteRegValue SHCTX "Software\RegisteredApplications" "Fisher Dynamics PDF"
  DeleteRegKey SHCTX "Software\Fisher Dynamics PDF"
  DeleteRegValue SHCTX "Software\Classes\.pdf\OpenWithProgids" "FisherDynamics.PDF"
  DeleteRegKey SHCTX "Software\Classes\FisherDynamics.PDF"
  DeleteRegKey SHCTX "Software\Classes\Applications\fisher-dynamics-pdf.exe"
  System::Call 'shell32.dll::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
!macroend
