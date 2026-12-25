REM Run as Administrator from PackagesLocalDirectory\bin
REM Upgrading? Delete the old version of the model first
ModelUtil.exe -delete ^
  -metadatastorepath="C:\AosService\PackagesLocalDirectory" ^
  -modelname="[model name]"

REM Import the model files in this order
ModelUtil.exe -import ^
  -metadatastorepath="C:\AosService\PackagesLocalDirectory" ^
  -file="C:\Temp\DocentricAX\Docentric AX.axmodel"
ModelUtil.exe -import ^
  -metadatastorepath="C:\AosService\PackagesLocalDirectory" ^
  -file="C:\Temp\DocentricAX\Docentric AX Extension.axmodel"
