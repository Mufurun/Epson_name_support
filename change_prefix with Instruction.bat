@echo off
setlocal enabledelayedexpansion

echo ^<^<^<Instruction^>^>^>
echo    Because the epson scanner does not allow me to name files with periods, 
echo    I make this program to add the prefix ^(For example accession number of image file^).
echo:
echo:
echo How to Use
echo 1. Put all files to be renamed in a folder ^(with short name because you have to type it later^)
echo 2. Move the folder and this file in the same folder 
echo      Leave the files not to be renamed in somewhere else
echo      Or, make a folder in the folder and put those files in the folder
echo 		i.e.^) ______The folder _____ NOT_WANT_TO_RENAME_FOLDER _____ Other_file01.jpg
echo 			^|		 ^|__ rename_img01.tiff	   	 ^|__ Other_file02.txt
echo 			^|		 ^|__ rename_img02.tiff		 ^|__ Other_file03.doc
echo 			^|	    	 ^|__ rename_img03.tiff 		 ^|__ Other_file04.xlsx
echo 			^|
echo 			^|___change_prefix with Instruction (This file)
echo 			^|___other files and folders
echo:
echo:
echo 2. Run this file and Follow the questions
echo 	i: 	Folder name
echo 	ii: 	Whether you want to remove a few characters from all the files 
echo 			Just in case you make a mistake, you can rename it again
echo 	iii:	If yes in step two, the number of characters to be removed 
echo 	iv: 	Chars to be added in the prefix of the file names
echo:
echo:
echo ___________________________________________________________________________

echo ###   Program   ###

set /p dir=Enter the folder name of the files__

if exist !dir! (
  cd ./!dir!
) else (
  echo There is no folder named !dir!
  timeout 30
  exit
)



echo:
echo:
echo Are you fine to change the names of the files??
echo Go back if you are not ready.
echo:
echo:
echo Enter Y/N to remove the first few characters from all the files at the same time.
echo So that you can correct wrong names if you made mistakes.
set /p re=     For example, if you have put wrong name before and change the accession num__


if /i "%re%"=="n" (
    goto :main
)

if /i "%re%"=="y" (
    goto :jmp
)

:jmp
set /p reNum=How many chars should be removed? ^(2025.001. ^>^> Enter 9^)__

for %%f in (*.*) do (
    set "filename=%%~nf"
    set "substring=!filename:~%reNum%!"
    set "newname=!substring!%%~xf"
    ren "%%f" "!newname!"
)


:main
echo:
echo:
set /p num=Enter things to be added to prefix of the files: Accession Number including periods (yyyy.nnn.)__


for %%f in (*.*) do (
    set "newname=!num!%%~nf%%~xf"
    ren "%%f" "!newname!"
)


timeout 30
