echo off
:begin
set filetype=%~x1
echo IMGMAGICK-CONVERT
echo =================
echo select output filetype:
echo 1) jpg
echo 2) gif
set /p op=your selection: 
if %op%==1 goto jpg
if %op%==2 goto gif
if %op%==exit goto eof

echo please make a selection or type "exit"
goto begin

:jpg
set /p compression=compression level (0-100): 
if %filetype%==.jpg (
    magick %1 -quality %compression% "%~p1%~n1_compress.jpg"
) else (
    magick %1 -quality %compression% "%~p1%~n1.jpg"
)
goto eof

:gif
if %filetype%==.gif (
    magick %1 "%~p1%~n1-1.gif"
) else (
    if %filetype%==.webp (
        magick mogrify -dispose previous -coalesce -format gif "%1"
    ) else (
        magick %1 "%~p1%~n1.gif"
    )
)
goto eof

:eof
