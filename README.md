# AD Group Ownership Export

This PowerShell script exports the ownership information of all Active Directory groups to a CSV file.

## What it does
- Retrieves all AD groups in the domain.
- For each group, fetches the `ManagedBy` property (the owner of the group).
- Attempts to resolve the owner as a user and exports the user's name and SamAccountName.
- If the owner is not a user or is not set, the script records this information.
- Outputs the results to a CSV file named `AD_Group_Ownership.csv`.

## Output
The CSV file contains the following columns:
- `GroupName`: Name of the AD group
- `GroupSamAccountName`: SamAccountName of the group
- `OwnerName`: Name of the owner (user) or `<Not found>`
- `OwnerSamAccountName`: SamAccountName of the owner (user) or `<Not found>`
- `OwnerDistinguishedName`: Distinguished Name of the owner (from the ManagedBy property) or `<Not set>`

## Usage
1. Open PowerShell with sufficient privileges to query Active Directory.
2. Make sure the Active Directory module is installed and imported (`Import-Module ActiveDirectory`).
3. Run the script:
   ```powershell
   .\Get-ADGroupOwnership.ps1
   ```
4. The output file `AD_Group_Ownership.csv` will be created in the same directory.

## Requirements
- Windows PowerShell
- Active Directory module for Windows PowerShell
- Permissions to read group and user information in AD

## Notes
- Some groups may not have an owner set (ManagedBy property is empty).
- Some owners may not be users (could be groups, computers, or deleted objects).
- The script handles these cases and records them in the output.