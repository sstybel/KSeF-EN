Clear-Host # Clear the screen

$QUIET = "" # Show messages on the screen
#$QUIET = "--quiet" # Uncomment to enable quiet mode - without showing messages on the screen

# Welcome screen
if ($QUIET -eq "") {
    Write-Host "Downloading Invoices from the KSeF System"
    Write-Host "Copyright (c) 2025 - 2026 by Sebastian Stybel, www.BONO-IT.pl"
    Write-Host "----------------------------------------------------------------------"
}

$LocDIR = (Get-Location).Path # Enter the path to the base directory where KSeF invoices will be downloaded (default: the directory the script was run from)
$ROK = (Get-Date).ToString("yyyy") # Current year (e.g. 2026)
$MIE = (Get-Date).ToString("MM") # Current month (e.g. 03)
$DZI = "01" # First (01) day of the month

$KSeFNIP = "1234567890" # Enter the company NIP (Tax ID) here
$KSeFToken = "20260201-EC-1A2B3C4D5E-1122334455-AB|nip-1234567890|11aa22bb33cc44dd55ee66ff77aa88bb99cc00dd11ee22ff33aa44bb55cc66dd" # Enter the KSeF Token here

$KSeFDownloadStart = $ROK + "-" + $MIE + "-" + $DZI # Date (e.g. 2026-03-01) from which invoices are to be downloaded
$KSeFJSONStateDIR = "$LocDIR/$ROK/$MIE/_KSeF_/State/JSON/" # Path to the directory with the KSeF invoice download state for the JSON format
$KSeFJSONOutputDIR = "$LocDIR/$ROK/$MIE/_KSeF_/" # Path to the output directory for the invoice list in JSON format
$KSeFCSVStateDIR = "$LocDIR/$ROK/$MIE/_KSeF_/State/CSV/" # Path to the directory with the KSeF invoice download state for the CSV format
$KSeFCSVOutputDIR = "$LocDIR/$ROK/$MIE/_KSeF_/" # Path to the output directory for the invoice list in CSV format
$KSeFOutputFileNameJSON = "ksef_output_$ROK$MIE.json"  # Name of the output file with the invoice list in JSON format
$KSeFUPOOutputFileNameJSON = "ksef_upo_output_$ROK$MIE.json"  # Name of the output file with the list of sent UPO in JSON format
$KSeFOutputFileNameCSV = "ksef_output_$ROK$MIE.csv" # Name of the output file with the invoice list in CSV format
$KSeFUPOOutputFileNameCSV = "ksef_upo_output_$ROK$MIE.csv" # Name of the output file with the list of sent UPO in CSV format
$KSeFUPOJSONOutputDIR = "$LocDIR/$ROK/$MIE/_KSeF_/" # Path to the directory with the KSeF UPO download state for the CSV format
$KSeFUPOCSVOutputDIR = "$LocDIR/$ROK/$MIE/_KSeF_/" # Path to the directory with the KSeF UPO download state for the CSV format
$KSeFStateJSON = "$LocDIR/$ROK/$MIE/_KSeF_/State/JSON/ksef_state.json" # Location and name of the state file (ksef_state.json) of UPO and invoices downloaded from KSeF in JSON format - used by the program (ksef-pdf-generator.exe) that generates UPO and invoices in PDF format
$KSeFInvSub1DIR = "$LocDIR/$ROK/$MIE/Faktury-Sprzedaz/" # Path to the directory where sales invoices are to be downloaded (KSeF - Subject1)
$KSeFInvSub2DIR = "$LocDIR/$ROK/$MIE/Faktury-Zakupowe/" # Path to the directory where purchase invoices are to be downloaded (KSeF - Subject2)
$KSeFInvSub3DIR = "$LocDIR/$ROK/$MIE/Faktury-InnychFirm/" # Path to the directory where purchase invoices are to be downloaded (KSeF - Subject3)
$KSeFInvSubAuthDIR = "$LocDIR/$ROK/$MIE/Faktury-Autoryzowane/" # Path to the directory where purchase invoices are to be downloaded (KSeF - SubjectAuthorized)
$KSeFUPODIR = "$LocDIR/$ROK/$MIE/UPO/" # Path to the directory where UPO confirmations of sent sessions and invoices are to be downloaded

$KSeFWatermark = "Generated locally at www.BONO-IT.pl" # Watermark text to be added to invoices and UPO in PDF format

# Creating the directory structure
$NewDir = New-Item -ItemType Directory -Path $KSeFCSVOutputDIR -Force -ErrorAction SilentlyContinue
$NewDir = New-Item -ItemType Directory -Path $KSeFJSONOutputDIR -Force -ErrorAction SilentlyContinue
$NewDir = New-Item -ItemType Directory -Path $KSeFCSVStateDIR -Force -ErrorAction SilentlyContinue
$NewDir = New-Item -ItemType Directory -Path $KSeFJSONStateDIR -Force -ErrorAction SilentlyContinue
$NewDir = New-Item -ItemType Directory -Path $KSeFInvSub1DIR -Force -ErrorAction SilentlyContinue
$NewDir = New-Item -ItemType Directory -Path $KSeFInvSub2DIR -Force -ErrorAction SilentlyContinue
$NewDir = New-Item -ItemType Directory -Path $KSeFInvSub3DIR -Force -ErrorAction SilentlyContinue
$NewDir = New-Item -ItemType Directory -Path $KSeFInvSubAuthDIR -Force -ErrorAction SilentlyContinue
$NewDir = New-Item -ItemType Directory -Path $KSeFUPODIR -Force -ErrorAction SilentlyContinue

# Downloading sales, purchase, other companies' and authorized invoices in KSeF XML format
& $LocDIR/ksef-xml-download.exe --nip $KSeFNIP --token $KSeFToken --action InvoiceList --subject-type Subject1and2and3andAuth --download-xml --xml-sub1-output-dir $KSeFInvSub1DIR --xml-sub2-output-dir $KSeFInvSub2DIR --xml-sub3-output-dir $KSeFInvSub3DIR --xml-subauth-output-dir $KSeFInvSubAuthDIR --ksef-state-dir $KSeFJSONStateDIR --output json --output-filename $KSeFOutputFileNameJSON --output-append --output-dir $KSeFJSONOutputDIR --date-from $KSeFDownloadStart $QUIET

# Downloading the list of sales, purchase, other companies' and authorized invoices in CSV format
& $LocDIR/ksef-xml-download.exe --nip $KSeFNIP --token $KSeFToken --action InvoiceList --subject-type Subject1and2and3andAuth --download-xml --xml-sub1-output-dir $KSeFInvSub1DIR --xml-sub2-output-dir  $KSeFInvSub2DIR --xml-sub3-output-dir $KSeFInvSub3DIR --xml-subauth-output-dir $KSeFInvSubAuthDIR --ksef-state-dir $KSeFCSVStateDIR --output csv --output-filename $KSeFOutputFileNameCSV --output-append --output-dir $KSeFCSVOutputDIR --date-from $KSeFDownloadStart $QUIET

# Downloading the list of sent sessions and UPO XML invoices in CSV format
& $LocDIR/ksef-xml-download.exe --nip $KSeFNIP --token $KSeFToken --action SessionHistory --download-upo-xml --xml-upo-output-dir $KSeFUPODIR --ksef-state-dir $KSeFJSONStateDIR --output csv --output-filename $KSeFUPOOutputFileNameCSV --output-append --output-dir $KSeFUPOCSVOutputDIR --date-from $KSeFDownloadStart $QUIET

# Downloading the list of sent sessions and UPO XML invoices in JSON format
& $LocDIR/ksef-xml-download.exe --nip $KSeFNIP --token $KSeFToken --action SessionHistory --download-upo-xml --xml-upo-output-dir $KSeFUPODIR --ksef-state-dir $KSeFCSVStateDIR --output json --output-filename $KSeFUPOOutputFileNameJSON --output-append --output-dir $KSeFUPOJSONOutputDIR --date-from $KSeFDownloadStart $QUIET

# Generating visualizations of invoices and UPO in PDF format (PDF/A-3 standard - ISO 19005-3:2012) based on the invoices and UPO XML downloaded from the KSeF system
& $LocDIR/ksef-pdf-generator.exe --state $KSeFStateJSON -m $KSeFWatermark $QUIET
