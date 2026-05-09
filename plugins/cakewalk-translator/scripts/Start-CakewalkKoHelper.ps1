Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent (Split-Path -Parent $PSCommandPath)
$glossaryPath = Join-Path $root 'assets\cakewalk-ko-glossary.csv'

if (-not (Test-Path -LiteralPath $glossaryPath)) {
    [System.Windows.Forms.MessageBox]::Show("Glossary not found:`n$glossaryPath", 'Cakewalk Korean Helper') | Out-Null
    exit 1
}

$rows = Import-Csv -LiteralPath $glossaryPath

function Search-Rows {
    param([string]$Query)

    if ([string]::IsNullOrWhiteSpace($Query)) {
        return $rows | Select-Object -First 80
    }

    $tokens = $Query.ToLowerInvariant().Split(' ', [System.StringSplitOptions]::RemoveEmptyEntries)
    return $rows | Where-Object {
        $haystack = "$($_.English) $($_.Korean) $($_.Category) $($_.Note)".ToLowerInvariant()
        foreach ($token in $tokens) {
            if (-not $haystack.Contains($token)) { return $false }
        }
        return $true
    } | Select-Object -First 80
}

$form = New-Object System.Windows.Forms.Form
$form.Text = 'Cakewalk Korean Helper'
$form.Size = New-Object System.Drawing.Size(720, 480)
$form.MinimumSize = New-Object System.Drawing.Size(560, 360)
$form.StartPosition = 'CenterScreen'
$form.TopMost = $true

$font = New-Object System.Drawing.Font('Segoe UI', 10)
$form.Font = $font

$searchBox = New-Object System.Windows.Forms.TextBox
$searchBox.Anchor = 'Top,Left,Right'
$searchBox.Location = New-Object System.Drawing.Point(12, 14)
$searchBox.Size = New-Object System.Drawing.Size(430, 28)
$searchBox.PlaceholderText = 'English or Korean term, e.g. Track View, 녹음, VST'

$clipboardButton = New-Object System.Windows.Forms.Button
$clipboardButton.Anchor = 'Top,Right'
$clipboardButton.Location = New-Object System.Drawing.Point(452, 12)
$clipboardButton.Size = New-Object System.Drawing.Size(100, 32)
$clipboardButton.Text = 'Clipboard'

$copyButton = New-Object System.Windows.Forms.Button
$copyButton.Anchor = 'Top,Right'
$copyButton.Location = New-Object System.Drawing.Point(558, 12)
$copyButton.Size = New-Object System.Drawing.Size(72, 32)
$copyButton.Text = 'Copy'

$topMostCheck = New-Object System.Windows.Forms.CheckBox
$topMostCheck.Anchor = 'Top,Right'
$topMostCheck.Location = New-Object System.Drawing.Point(638, 17)
$topMostCheck.Size = New-Object System.Drawing.Size(64, 24)
$topMostCheck.Text = 'Top'
$topMostCheck.Checked = $true

$list = New-Object System.Windows.Forms.ListView
$list.Anchor = 'Top,Bottom,Left,Right'
$list.Location = New-Object System.Drawing.Point(12, 54)
$list.Size = New-Object System.Drawing.Size(690, 340)
$list.View = 'Details'
$list.FullRowSelect = $true
$list.GridLines = $true
$list.HideSelection = $false
[void]$list.Columns.Add('English', 180)
[void]$list.Columns.Add('Korean', 180)
[void]$list.Columns.Add('Category', 100)
[void]$list.Columns.Add('Note', 220)

$status = New-Object System.Windows.Forms.Label
$status.Anchor = 'Bottom,Left,Right'
$status.Location = New-Object System.Drawing.Point(12, 405)
$status.Size = New-Object System.Drawing.Size(690, 24)
$status.Text = 'Type to search. Double-click a row or press Copy to copy the Korean term.'

function Refresh-List {
    $list.BeginUpdate()
    $list.Items.Clear()
    $matches = @(Search-Rows -Query $searchBox.Text)
    foreach ($row in $matches) {
        $item = New-Object System.Windows.Forms.ListViewItem($row.English)
        [void]$item.SubItems.Add($row.Korean)
        [void]$item.SubItems.Add($row.Category)
        [void]$item.SubItems.Add($row.Note)
        $item.Tag = $row
        [void]$list.Items.Add($item)
    }
    $list.EndUpdate()
    $status.Text = "$($matches.Count) result(s). Double-click a row or press Copy to copy the Korean term."
}

function Copy-SelectedKorean {
    if ($list.SelectedItems.Count -eq 0) { return }
    $text = $list.SelectedItems[0].SubItems[1].Text
    [System.Windows.Forms.Clipboard]::SetText($text)
    $status.Text = "Copied: $text"
}

$searchBox.Add_TextChanged({ Refresh-List })
$clipboardButton.Add_Click({
    if ([System.Windows.Forms.Clipboard]::ContainsText()) {
        $searchBox.Text = [System.Windows.Forms.Clipboard]::GetText()
        $searchBox.SelectAll()
        $searchBox.Focus()
    }
})
$copyButton.Add_Click({ Copy-SelectedKorean })
$list.Add_DoubleClick({ Copy-SelectedKorean })
$topMostCheck.Add_CheckedChanged({ $form.TopMost = $topMostCheck.Checked })
$form.Add_Shown({ $searchBox.Focus(); Refresh-List })

[void]$form.Controls.AddRange(@($searchBox, $clipboardButton, $copyButton, $topMostCheck, $list, $status))
[void][System.Windows.Forms.Application]::Run($form)
