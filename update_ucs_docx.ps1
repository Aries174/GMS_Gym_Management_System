$ErrorActionPreference = "Stop"
try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    $docFileName = "d:\AI Agent\GMS_Gym_Management_System\Templates\Report3_Software Requirement Specification.docx"
    $doc = $word.Documents.Open($docFileName)
    
    $targetTable = $null
    for ($i = 1; $i -le $doc.Tables.Count; $i++) {
        $table = $doc.Tables.Item($i)
        if ($table.Rows.Count -ge 1 -and $table.Columns.Count -ge 4) {
            $cell2Raw = $table.Cell(1,2).Range.Text
            $cell2 = $cell2Raw -replace '[\x00-\x1F]',''
            $cell3Raw = $table.Cell(1,3).Range.Text
            $cell3 = $cell3Raw -replace '[\x00-\x1F]',''
            
            if ($cell2 -match "Use Case" -and $cell3 -match "Feature") {
                $targetTable = $table
                break
            }
        }
    }
    
    if ($targetTable -ne $null) {
        while ($targetTable.Rows.Count -gt 1) {
            $targetTable.Rows.Item(2).Delete()
        }
        
        $ucs = @(
            @("01", "Check-in Member", "Access Compliance", "The Front-Desk Receptionist scans a Virtual Barcode or inputs a phone number. The system verifies the membership status and instantly returns a binary visual cue (Green: Pass / Red: Denied) in under 1 second."),
            @("02", "Log PT Session", "PT Session Reconciliation", "The Personal Trainer (PT) uses the Mobile-Web application to deduct a session immediately after completing a class, updating the immutable ledger and avoiding disputes."),
            @("03", "Dispatch Automated Notifications", "Notification Pipeline", "The Notification Gateway automatically triggers and sends an SMS or Zalo ZNS alert directly to the Client's device upon a PT session deduction or when entering the 7-day expiration warning window."),
            @("04", "View Administration Dashboard", "Membership Renewal Pipeline", "The Gym Owner or Receptionist accesses the operational dashboard to monitor overall KPIs, active members, PT revenue, and proactively track the spotlighted list of members nearing expiration.")
        )
        
        foreach ($uc in $ucs) {
            $newRow = $targetTable.Rows.Add()
            $newRow.Cells.Item(1).Range.Text = $uc[0]
            $newRow.Cells.Item(2).Range.Text = $uc[1]
            $newRow.Cells.Item(3).Range.Text = $uc[2]
            $newRow.Cells.Item(4).Range.Text = $uc[3]
        }
        
        $doc.Save()
        Write-Output "SUCCESS: UC Table updated successfully."
    } else {
        Write-Output "ERROR: UC Target table not found."
    }
} catch {
    Write-Output "ERROR: $_"
} finally {
    if ($doc) { $doc.Close([ref]0) }
    if ($word) { 
        $word.Quit() 
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
        [System.GC]::Collect()
        [System.GC]::WaitForPendingFinalizers()
    }
}
