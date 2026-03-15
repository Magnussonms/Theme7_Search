@echo off
cd /d c:\Github\Theme7_Clean
rm -Force dcu\* -ErrorAction SilentlyContinue
"C:\Program Files (x86)\Embarcadero\Studio\37.0\bin\dcc64.exe" Theme7.dpr -q -b -Z 2>&1
