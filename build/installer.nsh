!macro customInit
  DetailPrint "Closing old AFTER SPACE processes before install..."
  nsExec::ExecToLog 'taskkill /F /IM "AFTER SPACE.exe"'
  nsExec::ExecToLog 'taskkill /F /IM "AFTER SPACE Setup 1.4.1.exe"'
  nsExec::ExecToLog 'taskkill /F /IM "AFTER SPACE Setup 1.4.2.exe"'
  nsExec::ExecToLog 'taskkill /F /IM "AFTER SPACE Setup 1.4.3.exe"'
!macroend
