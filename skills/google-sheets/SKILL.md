---
name: google-sheets
description: "Create, edit, and manage Google Sheets spreadsheets using the browser. Use when the user asks to work with spreadsheets, enter data, create formulas, format cells, make charts, or organize tabular data."
emoji: 📊
---

# Google Sheets Browser Automation

## When to Use
Use this skill when the user asks to:
- Create a new spreadsheet
- Enter, edit, or delete data in cells
- Write formulas or functions
- Format cells (colors, fonts, borders)
- Create charts or graphs
- Sort or filter data

## Prerequisites
- User must be logged into Google account in Chrome
- Browser extension attached to the Sheets tab
- Navigate to https://sheets.google.com for sheet list

## Key Actions

### Creating New Sheet
1. Go to https://sheets.google.com
2. Click the "+" (Blank) tile at top
3. New sheet opens with default "Untitled spreadsheet" name
4. Click on the title to rename it

### Cell Navigation
- Click a cell to select it
- Type to enter data into selected cell
- Press Enter to confirm and move down
- Press Tab to confirm and move right
- Double-click a cell to edit existing content
- Cell reference: Column letter + Row number (e.g., A1, B5, C10)

### Entering Formulas
- Click target cell, type = followed by the formula
- Common formulas:
  - =SUM(A1:A10) - sum of range
  - =AVERAGE(A1:A10) - average
  - =COUNT(A1:A10) - count numbers
  - =IF(A1>10, "Yes", "No") - conditional
  - =VLOOKUP(value, range, col, false) - lookup
- Press Enter to confirm

### Formatting
- Bold: Select cells then Ctrl+B
- Font size: Toolbar dropdown (default 10)
- Cell color: Select cells then paint bucket icon
- Text color: Select cells then "A" with color bar
- Borders: Select cells then borders icon
- Number format: Format menu then Number then choose format

### Charts
1. Select data range (including headers)
2. Click Insert menu then Chart
3. Chart editor panel opens on right
4. Choose chart type (bar, line, pie, etc.)
5. Customize in "Customize" tab

### Sorting & Filtering
- Sort: Select column then Data menu then Sort sheet by column
- Filter: Select range then Data menu then Create a filter

## Important Notes
- Sheets auto-saves constantly
- Double-click column border in header to auto-fit width
- Right-click for context menu with many useful options
- Multiple sheets: tabs at bottom, click "+" to add new sheet
