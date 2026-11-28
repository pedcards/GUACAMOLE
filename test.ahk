#Requires AutoHotkey v1.1
#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
Clipboard = 	; Empty the clipboard
SendMode Input ; Recommended for new scripts due to its superior speed and reliability.
SetTitleMatchMode, 2
SetWorkingDir %A_ScriptDir% ; Ensures a consistent starting directory.
#Include %A_ScriptDir%\Includes

fileIn := A_WorkingDir "\devfiles\Tuesday_Conference\guac.xlsx"
	; oWorkbook := ComObjGet(fileIn)
	oWorkbook := ComObjActive("Excel.application")
	xls_sheet := oWorkbook.Worksheets("New Draft")
	tmp := xls_sheet.AutoFilterMode
	xls_range := xls_sheet.Range("E2","E25")
	xls_range.AutoFilter
	; sel := xls_sheet.Range("E2","E25")
	; sel.AutoFilter(5,"02/03/2026")
	; xls_sheet.UsedRange.AutoFilter()	
	; xls_sheet.UsedRange.ShowAllData
	; xls_sheet.UsedRange.AutoFilter(5,"2026-02-03")
	; xls_visible := xls_sheet.UsedRange.SpecialCells(12)									; SpecialCells(12) = visible cells
