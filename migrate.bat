@echo off
set MYSQL_BIN="C:\Program Files\MySQL\MySQL Server 8.0\bin"

:: Dump complet
%MYSQL_BIN%\mysqldump.exe -u root -p --single-transaction universite_dev > "C:\Users\HP\3D Objects\BASE DONNEES\Tp8\Dump20251227\dump.sql"

:: Import en prod
%MYSQL_BIN%\mysql.exe -u root -p universite_prod < "C:\Users\HP\3D Objects\BASE DONNEES\Tp8\Dump20251227\dump.sql"

:: Export CSV
%MYSQL_BIN%\mysql.exe -u root -p -e "SELECT * INTO OUTFILE 'C:/Users/HP/3D Objects/BASE DONNEES/Tp8/Dump20251227/ins.csv' FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '\"' LINES TERMINATED BY '\n' FROM universite_dev.INSCRIPTION;"

echo Migration et export CSV terminés.
pause
