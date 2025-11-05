# PowerShell script to export AD group ownership to a CSV file

# Set the output CSV file path to the user's Documents folder
$outputCsv = Join-Path -Path ([Environment]::GetFolderPath('MyDocuments')) -ChildPath "AD_Group_Ownership.csv"

# Get all the AD groups
$groups = Get-ADGroup -Filter *

# Prepare an array to store results
$results = @()

foreach ($group in $groups) {
    $ownerDn = (Get-ADGroup -Identity $group.DistinguishedName -Properties ManagedBy).ManagedBy
    if ($ownerDn) {
        try {
            $owner = Get-ADUser -Identity $ownerDn -Properties SamAccountName, Name -ErrorAction Stop
            $ownerName = $owner.Name
            $ownerSam = $owner.SamAccountName
        } catch {
            $ownerName = "<Not found>"
            $ownerSam = "<Not found>"
        }
        $results += [PSCustomObject]@{
            GroupName = $group.Name
            GroupSamAccountName = $group.SamAccountName
            OwnerName = $ownerName
            OwnerSamAccountName = $ownerSam
            OwnerDistinguishedName = $ownerDn
        }
    } else {
        $results += [PSCustomObject]@{
            GroupName = $group.Name
            GroupSamAccountName = $group.SamAccountName
            OwnerName = "<Not found>"
            OwnerSamAccountName = "<Not found>"
            OwnerDistinguishedName = "<Not set>"
        }
    }
}

# Export results to CSV (incluindo o DN do owner)
$results | Export-Csv -Path $outputCsv -NoTypeInformation

Write-Host "AD group ownership exported to $outputCsv"
