MapToString(m) {
    str := ''
    for k, v in m {
        str .= '`n' k ' = ' v
    }

    return LTrim(str, '`n')
}

MapToGrid(m, columns := ['key', 'value']) {
    ; Returns key-value pairs aligned as grid.

    ; Calculate the maximum width of each column
    ; based on key name and value content
    maxWidths := []

    maxWidths.Push(StrLen(columns[1]))
    maxWidths.Push(StrLen(columns[2]))

    for key, value in m {
        if (StrLen(key) > maxWidths[1])
            maxWidths[1] := StrLen(key)

        if (StrLen(value) > maxWidths[2])
            maxWidths[2] := StrLen(value)
    }

    ; Align Map contents vertically
    fmt(index, str) => Format("{1:-" maxWidths[index] "}", str) . "   "
    line(key, value) => fmt(1, key) . fmt(2, value) . '`n'

    grid := '`n' . line(columns[1], columns[2])
    for key, value in m {
        grid .= line(key, value)
    }

    return RTrim(grid, ' `t`n')
}

Join(m, sep := ',') {
    str := ''
    for key in m
        str .= sep . key

    return LTrim(str, sep)
}

Map.prototype.DefineProp('ToString',    {call: MapToString})
Map.prototype.DefineProp('ToGrid',      {call: MapToGrid})
Map.prototype.DefineProp('Join',        {call: Join})
Array.prototype.DefineProp('Join',      {call: Join})
Array.prototype.DefineProp('ToString',  {call: Join})

String.Prototype.DefineProp := Object.Prototype.DefineProp
String.prototype.DefineProp('Length',   {get:  StrLen})
String.prototype.DefineProp('Slice',    {call: SubStr})
String.prototype.DefineProp('Split',    {call: StrSplit})
String.prototype.DefineProp('Replace',  {call: StrReplace})
String.prototype.DefineProp('Match',    {call: RegExMatch})
String.prototype.DefineProp('RTrim',    {call: RTrim})
String.prototype.DefineProp('LTrim',    {call: LTrim})
String.prototype.DefineProp('Trim',     {call: Trim})
String.prototype.DefineProp('Normalize',{call: (s) => Trim(s, ' `t`r`n`"`'')})
String.prototype.DefineProp('Find',     {call: (s, needle, pos := 1) => InStr(s, needle, , pos)})
String.prototype.DefineProp('__Item',   {get:  (s, i, len := 1)  => SubStr(s, i, len)})
