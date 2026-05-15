<#
  .SYNOPSIS
  Sets the default Firefox profile by updating the profiles.ini file.

  .DESCRIPTION
  The AdvancedFirefoxLauncher.ps1 script sets the default Firefox profile by updating
  the profiles.ini file.

  .PARAMETER Profile
  Specifies the name of the Firefox profile to set as default.

  .INPUTS
  None. You can't pipe objects to AdvancedFirefoxLauncher.ps1.

  .EXAMPLE
  PS> AdvancedFirefoxLauncher.ps1 -Profile "work"
  Successfully updated Firefox default profile to: work
  Profile path: Profiles/xxxxxxx1.work

#>

param(
    [Parameter(Mandatory = $true)]
    [string]$Profile
)

# Path to Firefox profiles.ini
$profilesIniPath = Join-Path $env:APPDATA 'Mozilla\Firefox\profiles.ini'

# Check if the file exists
if (-not (Test-Path $profilesIniPath)) {
    Write-Error "Firefox profiles.ini not found at: $profilesIniPath"
    exit 1
}

# Function to read INI files
# Copied by: https://devblogs.microsoft.com/scripting/use-powershell-to-work-with-any-ini-file
function Get-IniContent {
    param(
        [Parameter(Mandatory = $true)] 
        [string]$FilePath
    )

    $ini = @{}
    switch -regex -file $FilePath {
        "^\[(.+)\]" { # Section
            $section = $matches[1]
            $ini[$section] = @{}
            $CommentCount = 0
        }
        "^(;.*)$" { # Comment
            $value = $matches[1]
            $CommentCount = $CommentCount + 1
            $name = "Comment" + $CommentCount
            $ini[$section][$name] = $value
        }
        "(.+?)\s*=(.*)" { # Key
            $name, $value = $matches[1..2]
            $ini[$section][$name] = $value
        }
    }
    return $ini
}

# Function to write INI files
# Copied by: https://devblogs.microsoft.com/scripting/use-powershell-to-work-with-any-ini-file
function Out-IniFile {
    param(
        [Parameter(Mandatory = $true)] 
        [Hashtable]$InputObject,
        [Parameter(Mandatory = $true)] 
        [string]$FilePath,
        [switch]$Force
    )

    $outFile = New-Item -ItemType file -Path $FilePath -Force:$Force
    foreach ($i in $InputObject.keys) {
        if (!($($InputObject[$i].GetType().Name) -eq "Hashtable")) {
            #No Sections
            Add-Content -Path $outFile -Value "$i=$($InputObject[$i])"
        }
        else {
            #Sections
            Add-Content -Path $outFile -Value "[$i]"
            Foreach ($j in ($InputObject[$i].keys | Sort-Object)) {
                if ($j -match "^Comment[\d]+") {
                    Add-Content -Path $outFile -Value "$($InputObject[$i][$j])"
                }
                else {
                    Add-Content -Path $outFile -Value "$j=$($InputObject[$i][$j])"
                }

            }
            Add-Content -Path $outFile -Value ""
        }
    }
}


# Parse the INI file
$ini = Get-IniContent -FilePath $profilesIniPath
Write-Verbose "Parsed INI file with $(($ini.Keys | Measure-Object).Count) sections"

# Find the profile section matching the provided name
$targetProfilePath = $null
foreach ($section in $ini.Keys) {
    if ($section -match '^Profile\d+$' -and $ini[$section]['Name'] -eq $Profile) {
        $targetProfilePath = $ini[$section]['Path']
        Write-Verbose "Found matching profile: $section with Path: $targetProfilePath"
        break
    }
}

if (-not $targetProfilePath) {
    Write-Error "Profile '$Profile' not found in profiles.ini"
    exit 1
}

# Find the topmost Install section (first one encountered)
$topInstallSection = $null
foreach ($section in $ini.Keys) {
    if ($section -match '^Install.+$') {
        $topInstallSection = $section
        break
    }
}

if (-not $topInstallSection) {
    Write-Error "No Install section found in profiles.ini"
    exit 1
}

# Update the Default value in the Install section
$ini[$topInstallSection]['Default'] = $targetProfilePath

Write-Verbose "Updated $topInstallSection Default to: $targetProfilePath"

# Write the updated INI file
Out-IniFile -InputObject $ini -FilePath $profilesIniPath -Force

Write-Host "Successfully updated Firefox default profile to: $Profile"
Write-Host "Profile path: $targetProfilePath"

# Start Firefox with the specified profile
& "C:\Program Files\Mozilla Firefox\firefox.exe" -P "$Profile"