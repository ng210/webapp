@echo off

set SITE=Pilot
set APPCMD=%windir%\system32\inetsrv\appcmd.exe
set PROJ=.\AdventQuest\src\api\AdventApi.csproj
set DESTDE=\www\adventde
set DESTEN=\www\adventen


echo Stopping %SITE%...
"%APPCMD%" stop site /site.name:"%SITE%"

echo publish API
dotnet publish %PROJ% -c Release --self-contained false -o "%DESTEN%\api"
xcopy "%DESTEN%\api" "%DESTDE%\api" /E /I /Y /Q

move /Y "%DESTEN%\api\appsettings.en.json" "%DESTEN%\api\appsettings.json"
del "%DESTDE%\api\appsettings.en.json"

move /Y "%DESTDE%\api\appsettings.de.json" "%DESTDE%\api\appsettings.json"
del "%DESTEN%\api\appsettings.de.json"

echo publish adventDE
xcopy ".\AdventQuest\src\ui" "%DESTDE%\ui" /E /I /Y /Q
move "%DESTDE%\ui\appsettings.de.json" "%DESTDE%\ui\appsettings.json"
del "%DESTDE%\ui\appsettings.en.json"

echo publish adventEN
xcopy ".\AdventQuest\src\ui" "%DESTEN%\ui" /E /I /Y /Q
move "%DESTEN%\ui\appsettings.en.json" "%DESTEN%\ui\appsettings.json"
del "%DESTEN%\ui\appsettings.de.json"

echo Start website
"%APPCMD%" start site /site.name:"%SITE%"
