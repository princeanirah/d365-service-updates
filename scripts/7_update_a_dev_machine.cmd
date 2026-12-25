REM Cloud-hosted development machine only. Lifecycle Services does this for you in sandbox and production.
REM See what is installed
AXUpdateInstaller.exe list

REM Create the runbook, then import and run it
AXUpdateInstaller.exe generate -runbookid="Update" ^
  -topologyfile="DefaultTopologyData.xml" ^
  -servicemodelfile="DefaultServiceModelData.xml" ^
  -runbookfile="Update-runbook.xml"
AXUpdateInstaller.exe import -runbookfile="Update-runbook.xml"
AXUpdateInstaller.exe execute -runbookid="Update"

REM If a step fails, fix the cause and run only that step again
REM AXUpdateInstaller.exe execute -runbookid="Update" -rerunstep=[step]
