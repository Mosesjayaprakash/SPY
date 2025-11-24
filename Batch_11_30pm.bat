@echo off
REM === Change to your notebook folder ===
cd /d C:\Users\Moses\Documents\3highs

REM === Create output and log folders if missing ===
if not exist output mkdir output
if not exist logs mkdir logs

REM === Format datetime for filenames (YYYYMMDD_HHMM) ===
set hour=%time:~0,2%
if "%hour:~0,1%"==" " set hour=0%hour:~1,1%
set datetime=%date:~10,4%%date:~4,2%%date:~7,2%_%hour%%time:~3,2%

REM === Run the notebook with papermill ===
"C:\Users\Moses\AppData\Local\Microsoft\WindowsApps\python.exe" -m papermill ^
   "3Month_Percentage_Down.ipynb" output\3Month_%datetime%.ipynb ^
   >> logs\3Month.log 2>&1

echo ✅ Done! Check logs\3Month.log for details.
pause
