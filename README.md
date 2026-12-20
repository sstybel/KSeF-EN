# 📬 KSeF Invoice Download System - English version / [*Polish version*](https://github.com/sstybel/KSeF-PL)

<a href="https://github.com/sstybel/KSeF-EN/releases/latest"><img alt="Static Badge" src="https://img.shields.io/badge/download-red?style=for-the-badge&label=stable&color=%23FF0000&link=https%3A%2F%2Fgithub.com%2Fsstybel%2FKSeF-EN%2Freleases%2Flatest"></a> ![GitHub Release](https://img.shields.io/github/v/release/sstybel/KSeF-EN?sort=date&display_name=release&style=for-the-badge&logo=github&label=release&link=https%3A%2F%2Fgithub.com%2Fsstybel%2FKSeF-EN) ![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/sstybel/KSeF-EN/total?style=for-the-badge&logo=github&link=https%3A%2F%2Fgithub.com%2Fsstybel%2FKSeF-EN)

---

## 📘 Table of Contents

- [📬 KSeF Invoice Download System - English version / *Polish version*](#-ksef-invoice-download-system---english-version--polish-version)
  - [📘 Table of Contents](#-table-of-contents)
  - [📜 Introduction](#-introduction)
  - [💵 Creating a token in the KSeF system](#-creating-a-token-in-the-ksef-system)
  - [🛠️ Required tools](#️-required-tools)
  - [🧾 Downloading invoices in KSeF XML format](#-downloading-invoices-in-ksef-xml-format)
  - [📋 Downloading the invoice list in CSV format](#-downloading-the-invoice-list-in-csv-format)
  - [👌 Downloading the list of session and invoice UPO confirmations in CSV format](#-downloading-the-list-of-session-and-invoice-upo-confirmations-in-csv-format)
  - [📑 Generating invoice and UPO visualizations in PDF format](#-generating-invoice-and-upo-visualizations-in-pdf-format)
  - [📝 Script automating the process of downloading and generating KSeF documents in Windows PowerShell](#-script-automating-the-process-of-downloading-and-generating-ksef-documents-in-windows-powershell)
  - [📆 Creating a Windows scheduled task to run the automation](#-creating-a-windows-scheduled-task-to-run-the-automation)
  - [💾 Download](#-download)
  - [🧑‍💻 GitHub](#-github)
  - [©️ Copyright © 2025 - 2026 by Sebastian Stybel, www.BONO-IT.pl](#️-copyright--2025---2026-by-sebastian-stybel-wwwbono-itpl)

## 📜 Introduction

This document describes the use of two tools for:
1.	Downloading **invoices** and **UPO** in **XML KSeF** format - [**KSeF XML Download**](https://github.com/sstybel/ksef-xml-download)
2.	Generating visualizations of **invoices** and **UPO** in **PDF** format based on **XML KSeF** **invoices** and **XML KSeF** **UPO** - [**KSeF PDF Generator**](https://github.com/sstybel/ksef-pdf-generator)

The study focuses on creating an automation that periodically (every 4 hours) checks the **KSeF** system for new invoices (sales, purchase, other companies' and authorized) and UPO. If new invoices (sales and/or purchase) appear in the **KSeF** system, the automation script performs the following **6 steps**:
1.	Downloads sales and/or purchase and/or other companies' and/or authorized **XML KSeF** **invoices**, as well as **XML KSeF** **UPO** of sent sessions and invoices, into the appropriate folders, i.e.:
    1. Sales (**Subject1**): `[DRIVE]:\[LOCATION]\[YEAR]\[MONTH]\Faktury-Sprzedaz\` (e.g. `C:\KSeF\2026\03\Faktury-Sprzedaz\`);
    2. Purchase (**Subject2**): `[DRIVE]:\[LOCATION]\[YEAR]\[MONTH]\Faktury-Zakupowe\` (e.g. `C:\KSeF\2026\03\Faktury-Zakupowe\`);
    3. Other companies' (**Subject3**): `[DRIVE]:\[LOCATION]\[YEAR]\[MONTH]\Faktury-InnychFirm\` (e.g. `C:\KSeF\2026\03\Faktury-InnychFirm\`);
    4. Authorized (**SubjectAuthorized**): `[DRIVE]:\[LOCATION]\[YEAR]\[MONTH]\Faktury-Autoryzowane\` (e.g. `C:\KSeF\2026\03\Faktury-Autoryzowane\`);
    5. **UPO** of sessions and invoices sent to **KSeF**: `[DRIVE]:\[LOCATION]\[YEAR]\[MONTH]\UPO\` (e.g. `C:\KSeF\2026\03\UPO\`);
2. Updates the current (for the given month) list of **invoices** in a **CSV** file and places it in the directory: `[DRIVE]:\[LOCATION]\[YEAR]\[MONTH]\_KSeF_\ksef_output[YEAR][MONTH].csv` (e.g. `C:\KSeF\2026\03\_KSeF_\ksef_output202603.csv`);
3. Updates the current (for the given month) list of **invoices** in a **JSON** file and places it in the directory: `[DRIVE]:\[LOCATION]\[YEAR]\[MONTH]\_KSeF_\ksef_output[YEAR][MONTH].json` (e.g. `C:\KSeF\2026\03\_KSeF_\ksef_output202603.json`);
4. Updates the current (for the given month) list of sent sessions and invoice **UPO** in a **CSV** file and places it in the directory: `[DRIVE]:\[LOCATION]\[YEAR]\[MONTH]\_KSeF_\ksef_upo_output[YEAR][MONTH].csv` (e.g. `C:\KSeF\2026\03\_KSeF_\ksef_upo_output202603.csv`);
5. Updates the current (for the given month) list of sent sessions and invoice **UPO** in a **JSON** file and places it in the directory: `[DRIVE]:\[LOCATION]\[YEAR]\[MONTH]\_KSeF_\ksef_upo_output[YEAR][MONTH].json` (e.g. `C:\KSeF\2026\03\_KSeF_\ksef_upo_output202603.json`);
6. Generates visualizations of **invoices** and **UPO** in **PDF** format according to the [**PDF/A-3**](https://en.wikipedia.org/wiki/PDF/A#PDF/A-3) standard ([**ISO 19005-3:2012**](https://www.iso.org/standard/57229.html)) based on the downloaded **invoices** and **UPO** in **XML KSeF** format and places them in the same location – see item 1.

Each month will have its own independent directory structure containing the **KSeF XML** **invoices** and **UPO**, the list of documents in **CSV** and **JSON** files, and their visual representation (invoices and UPO) in **PDF** format.

## 💵 Creating a token in the KSeF system

For the [**KSeF XML Download**](https://github.com/sstybel/ksef-xml-download) tool to work correctly, you must configure one of two authentication mechanisms in the **KSeF** system:

1. **Certificate** authentication;
2. **Token** authentication;

For the purposes of this automation, the **Token authentication** method was chosen.

You can use a token you already have or, for security reasons, generate a new token for the needs of the script.

To do this, go to the [**National e-Invoice System**](https://ksef.podatki.gov.pl/) website – [**https://ksef.podatki.gov.pl/**](https://ksef.podatki.gov.pl/) and click the **“[`Log in to KSeF`](https://ap.ksef.mf.gov.pl/web/)”** button.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/01.png)

This takes us to the login page, where we choose the **“[`Authenticate in the National e-Invoice System`](https://ap.ksef.mf.gov.pl/web/)”** tile.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/02.png)

As the login method we choose **“[`Log in via login.gov.pl`](https://ap.ksef.mf.gov.pl/web/login)”**.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/03.png)

Next, we enter the **NIP** (Tax ID) of the entity for which we will be downloading **KSeF** invoices and click the **“`Authenticate`”** button.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/04.png)

In the next step, we choose how to log in to the services of the [**Ministry of Finance**](https://www.gov.pl/web/finanse), e.g. using the [**mObywatel**](https://www.gov.pl/web/mobywatel) app.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/05.png)

After authentication, we are logged in to the **National e-Invoice System – KSeF Taxpayer Application**, where we go to the **“`Tokens`”** section and select **“`Generate token`”**.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/06.png)

We fill in the form by providing:
1.	The token name;
2.	Setting the token's permissions – we tick ***“viewing invoices”*** and ***viewing session history (generating UPO)***;
3.	Clicking the **“`Generate token`”** button.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/07.png)

If the token does not appear, keep pressing the **“`Refresh`”** button until you see the token.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/08.png)

Usually after one or two refreshes we will see our new token. The token is displayed only once, so you must copy it (the **“`Copy`”** button) and save it in a safe place; otherwise you will have to revoke it and generate it again – repeating the whole token generation procedure from scratch.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/09.png)

You now have a generated token and can proceed to testing and configuring the script.

## 🛠️ Required tools

To build the automation, as mentioned in the introduction, we need two tools, which we download from the [**GitHub**](https://github.com/sstybel) repository:

1.	[**KSeF XML Download**](https://github.com/sstybel/ksef-xml-download/) - https://github.com/sstybel/ksef-xml-download/releases/latest (min. **version 1.90**)
2.	[**KSeF PDF Generator**](https://github.com/sstybel/ksef-pdf-generator/) - https://github.com/sstybel/ksef-pdf-generator/releases/latest (min. **version 1.15.0**)

To do this, we create, for example, a **`KSeF-Firma`** directory in the root directory of drive **`M:\`**, where we save the `.exe` executable files downloaded earlier from the [**GitHub**](https://github.com/sstybel) repository. For this purpose I use the [**Windows PowerShell**](https://learn.microsoft.com/en-us/powershell/scripting/what-is-windows-powershell?view=powershell-7.5) shell.

```
PS C:\> m:

PS M:\> cd \

PS M:\> mkdir KSeF-Firma

PS M:\> cd KSeF-Firma

PS M:\KSeF-Firma> Invoke-WebRequest https://github.com/sstybel/ksef-xml-download/releases/download/1.90/ksef-xml-download.exe `
-OutFile .\ksef-xml-download.exe

PS M:\KSeF-Firma> Invoke-WebRequest https://github.com/sstybel/ksef-pdf-generator/releases/download/1.5.0/ksef-pdf-generator.exe `
-OutFile .\ksef-pdf-generator.exe

PS M:\KSeF-Firma> dir

PS M:\KSeF-Firma> dir

    Directory: M:\KSeF-Firma

Mode                  LastWriteTime         Length     Name
-----                 -------------         -------    -----
-a----                18.03.2026  12:00     41685797   ksef-pdf-generator.exe
-a----                18.03.2026  12:00     19273120   ksef-xml-download.exe

PS M:\KSeF-Firma>
```

This way we have the environment prepared for further work.

## 🧾 Downloading invoices in KSeF XML format

The first thing we will do is download the purchase (**Subject2**) and sales (**Subject1**) invoices for March 2026 (i.e. 2026-03-01). The invoices in **XML KSeF** format will be saved to the appropriate directories, e.g.:

1. Purchase (**Subject2**) - `M:\KSeF-Firma\Faktury-Zakupy\`
2. Sales (**Subject1**) - `M:\KSeF-Firma\Faktury-Sprzedaz\`
3. Other companies' (**Subject3**) - `M:\KSeF-Firma\Faktury-InnychFirm\`
4. Authorized (**SubjectAuthorized**) - `M:\KSeF-Firma\Faktury-Autoryzowane\`
5. **UPO** of sessions and invoices sent to **KSeF** (**UPOSession** and **UPOInvoices**): `M:\KSeF-Firma\UPO\`

To do this, we run the following commands:

```
PS M:\KSeF-Firma> mkdir Faktury-Sprzedaz

PS M:\KSeF-Firma> mkdir Faktury-Zakupy

PS M:\KSeF-Firma> mkdir Faktury-InnychFirm

PS M:\KSeF-Firma> mkdir Faktury-Autoryzowane

PS M:\KSeF-Firma> mkdir UPO

PS M:\KSeF-Firma> dir


    Directory: M:\KSeF-Firma


Mode         LastWriteTime     Length  Name
----         -------------     ------  ----
d-----   18.03.2026  18:19             Faktury-Sprzedaz
d-----   18.03.2026  18:19             Faktury-Zakupy
d-----   18.03.2026  18:19             Faktury-InnychFirm
d-----   18.03.2026  18:19             Faktury-Autoryzowane
d-----   18.03.2026  18:19             UPO
-a----   18.03.2026  17:01   41685797  ksef-pdf-generator.exe
-a----   18.03.2026  16:58   19273120  ksef-xml-download.exe


PS M:\KSeF-Firma> .\ksef-xml-download.exe `
  --nip 1234567890 `
  --token "20260201-EC-1A2B3C4D5E-1122334455-AB|nip-1234567890|11aa22bb33cc44dd55ee66ff77aa88bb99cc00dd11ee22ff33aa44bb55cc66dd" `
  --action InvoiceList `
  --subject-type Subject1and2and3andAuth `
  --download-xml `
  --xml-sub1-output-dir .\Faktury-Sprzedaz `
  --xml-sub2-output-dir .\Faktury-Zakupy `
  --xml-sub3-output-dir .\Faktury-InnychFirm `
  --xml-subauth-output-dir .\Faktury-Autoryzowane `
  --ksef-state-dir .\Stan `
  --output json `
  --output-filename marzec_2026.json `
  --output-append `
  --output-dir .\ `
  --date-from "2026-03-01"

KSeF XML Invoices and UPO Downloader - ver. 1.90
Copyright (c) 2025 - 2026 by Sebastian Stybel, www.BONO-IT.pl
--------------------------------------------------------------------

Connecting to KSeF system (environment: prod)...
NIP (Tax ID): 1234567890
Authentication method: token
Session initialized. Reference number: 20260318-AA-1122334455-AABBCCDDEE-FF
Action: Download invoices list

Downloading invoices issued (sales) and received (purchases) - Subject1 and Subject2...
No existing KSeF state found at: .\Stan\ksef_state.json. A new state file will be created at: .\Stan\ksef_state.json
KSeF state saved to: .\Stan\ksef_state.json
{
    "Subject1": [
        {
.....
		}
    ],
    "Subject2": [
        {
.....
        },
    "Subject3": [
        {
.....
        },
    "SubjectAuthorized": [
        {
.....
        }
    ]
}

Downloading KSeF XML file(s) from issued (sales) - Subject1 to: .\Faktury-Sprzedaz
  Downloaded: .\Faktury-Sprzedaz\1234567890-20260220-112233440000-12.xml
  Downloaded: .\Faktury-Sprzedaz\1234567890-20260228-445566770000-34.xml
  Downloaded: .\Faktury-Sprzedaz\1234567890-20260309-889900AA0000-56.xml
  Downloaded: .\Faktury-Sprzedaz\1234567890-20260312-BBCCDDEE0000-78.xml

Downloading KSeF XML file(s) from received (purchases) - Subject2 to: .\Faktury-Zakupy
  Downloaded: .\Faktury-Zakupy\1122334455-20260216-AA11BB22CC33-55.xml
  Downloaded: .\Faktury-Zakupy\6677889900-20260221-BB00CC99DD88-44.xml
  Downloaded: .\Faktury-Zakupy\1112223334-20260303-321123321123-33.xml
  Downloaded: .\Faktury-Zakupy\5556667778-20260309-456654456654-22.xml
  Downloaded: .\Faktury-Zakupy\1133557799-20260312-778899998877-11.xml

Downloading KSeF XML file(s) from another company - Subject3 to: .\Faktury-InnychFirm
  Downloaded: .\Faktury-InnychFirm\1122334455-20260216-AA11BB22CC33-55.xml
  Downloaded: .\Faktury-InnychFirm\6677889900-20260221-BB00CC99DD88-44.xml
  Downloaded: .\Faktury-InnychFirm\1112223334-20260303-321123321123-33.xml
  Downloaded: .\Faktury-InnychFirm\5556667778-20260309-456654456654-22.xml
  Downloaded: .\Faktury-InnychFirm\1133557799-20260312-778899998877-11.xml

Downloading KSeF XML file(s) from authorised company - SubjectAuthorized to: .\Faktury-Autoryzowane
  Downloaded: .\Faktury-Autoryzowane\1122334455-20260216-AA11BB22CC33-55.xml
  Downloaded: .\Faktury-Autoryzowane\6677889900-20260221-BB00CC99DD88-44.xml
  Downloaded: .\Faktury-Autoryzowane\1112223334-20260303-321123321123-33.xml
  Downloaded: .\Faktury-Autoryzowane\5556667778-20260309-456654456654-22.xml
  Downloaded: .\Faktury-Autoryzowane\1133557799-20260312-778899998877-11.xml

Ending session...
Session ended.

PS M:\KSeF-Firma> tree /f

Folder PATH listing for volume DataSS
Volume serial number is A4F7-F767
M:.
│   ksef-pdf-generator.exe
│   ksef-xml-download.exe
│   marzec_2026.json
│
├───Faktury-Sprzedaz
│       1234567890-20260220-112233440000-12.xml
│       1234567890-20260228-445566770000-34.xml
│       1234567890-20260309-889900AA0000-56.xml
│       1234567890-20260312-BBCCDDEE0000-78.xml
│
├───Faktury-Zakupy
│       1122334455-20260216-AA11BB22CC33-55.xml
│       6677889900-20260221-BB00CC99DD88-44.xml
│       1112223334-20260303-321123321123-33.xml
│       5556667778-20260309-456654456654-22.xml
│       1133557799-20260312-778899998877-11.xml
│
├───Faktury-InnychFirm
│       1122334455-20260216-AA11BB22CC33-55.xml
│       6677889900-20260221-BB00CC99DD88-44.xml
│       1112223334-20260303-321123321123-33.xml
│       5556667778-20260309-456654456654-22.xml
│       1133557799-20260312-778899998877-11.xml
│
├───Faktury-Autoryzowane
│       1122334455-20260216-AA11BB22CC33-55.xml
│       6677889900-20260221-BB00CC99DD88-44.xml
│       1112223334-20260303-321123321123-33.xml
│       5556667778-20260309-456654456654-22.xml
│       1133557799-20260312-778899998877-11.xml
│
└───Stan
        ksef_state.json

PS M:\KSeF-Firma>
```

The invoices in **XML KSeF** format have been downloaded.

## 📋 Downloading the invoice list in CSV format

The next thing we will do is download the invoice list for March 2026 (i.e. 2026-03-01). The invoice list will be saved to a file in **CSV** format (**`marzec_2026.csv`**), which can be opened in **Excel** for further analysis.

To do this, we run the following commands:

```
PS M:\KSeF-Firma> .\ksef-xml-download.exe `
  --nip 1234567890 `
  --token "20260201-EC-1A2B3C4D5E-1122334455-AB|nip-1234567890|11aa22bb33cc44dd55ee66ff77aa88bb99cc00dd11ee22ff33aa44bb55cc66dd" `
  --action InvoiceList `
  --subject-type Subject1and2and3andAuth `
  --download-xml `
  --output csv `
  --output-filename marzec_2026.csv `
  --output-append `
  --output-dir .\ `
  --xml-sub1-output-dir .\Faktury-Sprzedaz `
  --xml-sub2-output-dir .\Faktury-Zakupy `
  --xml-sub3-output-dir .\Faktury-InnychFirm `
  --xml-subauth-output-dir .\Faktury-Autoryzowane `
  --date-from "2026-03-01"

KSeF XML Invoices and UPO Downloader - ver. 1.90
Copyright (c) 2025 - 2026 by Sebastian Stybel, www.BONO-IT.pl
--------------------------------------------------------------------

Connecting to KSeF system (environment: prod)...
NIP (Tax ID): 1234567890
Authentication method: token
Session initialized. Reference number: 20260318-CC-9988776655-FFAADDEECC-55
Action: Download invoices list

Downloading invoices issued (sales) and received (purchases) - Subject1 and Subject2...
"ksefSubjectType";"ksefNumber";"formSystemCode";"formSchemaVersion";"formValue";"invoiceNumber";"invoiceIssueDate";"invoiceCurrency";"invoiceType";"invoicingMode";"invoiceHash";"sellerNIP";"sellerName";"buyerIdType";"buyerIdValue";"buyerName";"netAmount";"vatAmount";"grossAmount";"qrCode";"fileName"

.....

Ending session...
Session ended.

PS M:\KSeF-Firma> dir

    Directory: M:\KSeF-Firma

Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
d-----        18.03.2026     19:27                Faktury-Sprzedaz
d-----        18.03.2026     19:27                Faktury-Zakupy
d-----        18.03.2026     19:27                Faktury-InnychFirm
d-----        18.03.2026     19:27                Faktury-Autoryzowane
d-----        18.03.2026     19:27                Stan
-a----        18.03.2026     17:01       41685797 ksef-pdf-generator.exe
-a----        18.03.2026     16:58       19273120 ksef-xml-download.exe
-a----        18.03.2026     19:31           4608 marzec_2026.csv
-a----        18.03.2026     19:27          14325 marzec_2026.json
```

The invoice list has been downloaded (or updated) in the **`marzec_2026.csv`** file.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/10.png)

The description of the **CSV** header fields is as follows:
- **ksefSubjectType** - **KSeF** invoice type: **Subject1** (sales invoice), **Subject2** (purchase invoice), **Subject3** (other companies'), **SubjectAuthorized** (authorized);
- **ksefNumber** - Invoice number assigned by the **KSeF** system;
- **formSystemCode** - **KSeF** invoice code (version);
- **formSchemaVersion** - **KSeF** invoice schema version;
- **formValue** - **KSeF** form type;
- **invoiceNumber** - Invoice number assigned by the invoice issuer;
- **invoiceIssueDate** - Invoice issue date;
- **invoiceInvoicingDate** - Date the **KSeF** number was assigned;
- **invoiceCurrency** - Currency, e.g. PLN;
- **invoiceType** - Invoice type, e.g. VAT;
- **invoicingMode** - Invoice issuing mode: **Online**, **Offline**;
- **invoiceHash** - Invoice hash (digest / "fingerprint");
- **sellerNIP** - Seller's NIP (Tax ID);
- **sellerName** - Seller's name;
- **buyerIdType** - Buyer identifier type, e.g. NIP;
- **buyerIdValue** - Buyer identifier. If the buyer identifier type is NIP, the buyer identifier is the NIP number;
- **buyerName** - Buyer's name;
- **netAmount** - Net value, total net amount of the invoice;
- **vatAmount** - VAT value, total VAT amount of the invoice;
- **grossAmount** - Gross value, total gross amount of the invoice - Net value + VAT value;
- **qrCode** - Link to the **KSeF** website that verifies the issuing of the invoice in the **KSeF** system;
- **fileName** - Location of the **XML KSeF** invoice file.

## 👌 Downloading the list of session and invoice UPO confirmations in CSV format

The next thing we will do is download the list of session and invoice UPO for March 2026 (i.e. 2026-03-01). The list of session and invoice UPO will be saved to a file in **CSV** format (**`upo_marzec_2026.csv`**), which can be opened in **Excel** for further analysis.

To do this, we run the following commands:

```
PS M:\KSeF-Firma> .\ksef-xml-download.exe `
  --nip 1234567890 `
  --token "20260201-EC-1A2B3C4D5E-1122334455-AB|nip-1234567890|11aa22bb33cc44dd55ee66ff77aa88bb99cc00dd11ee22ff33aa44bb55cc66dd" `
  --action SessionHistory `
  --download-upo-xml `
  --output csv `
  --output-filename upo_marzec_2026.csv `
  --output-append `
  --output-dir .\ `
  --xml-upo-output-dir .\Faktury-Autoryzowane `
  --date-from "2026-03-01"

KSeF XML Invoices and UPO Downloader - ver. 1.90
Copyright (c) 2025 - 2026 by Sebastian Stybel, www.BONO-IT.pl
--------------------------------------------------------------------

Connecting to KSeF system (environment: prod)...
NIP (Tax ID): 1234567890
Authentication method: token
Session initialized. Reference number: 20260318-CC-9988776655-FFAADDEECC-55
Action: Download session history - UPO

Downloading session history (UPO)...
Date range: 2026-03-01 - 2026-03-31
Delay between requests: 0.15 seconds

.....

Total UPO session: 4
Total UPO invoice: 4
Total UPO history sessions: 8

"SessionSubjectType";"SessionRefNum";"SessionStatusRefNum";"SessionInvoicesRefNum";"SessionInvoicesKsefNum";"SessionInvoicesInvNum";"SessionDateCreation";"SessionDateUpdated";"SessionInvoicesCount";"SessionInvoicesSuccessfulCount";"SessionStatusUri";"SessionStatusUriExpiration";"SessionInvoicesInvHash";"SessionInvoicesIssueDate";"SessionInvoicesInvoicingDate";"SessionInvoicesUri";"SessionInvoicesUriExpiration";"SessionInvoicesMode"

.....

Ending session...
Session ended.

PS M:\KSeF-Firma> dir

    Directory: M:\KSeF-Firma

Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
d-----        18.03.2026     19:27                UPO
d-----        18.03.2026     19:27                Stan
-a----        18.03.2026     17:01       41685797 ksef-pdf-generator.exe
-a----        18.03.2026     16:58       19273120 ksef-xml-download.exe
-a----        18.03.2026     19:31           4608 upo_marzec_2026.csv
-a----        18.03.2026     19:27          14325 upo_marzec_2026.json
```

The list of session and invoice UPO has been downloaded (or updated) in the **`upo_marzec_2026.csv`** file.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/13.png)

The description of the **CSV** header fields is as follows:
- **SessionSubjectType** - **KSeF** **UPO** session type: **UPOSession** (session UPO), **UPOInvoice** (invoice UPO);
- **SessionRefNum** - session reference number;
- **SessionStatusRefNum** - **UPO** page reference number;
- **SessionInvoicesRefNum** - invoice reference number;
- **SessionInvoicesKsefNum** - **KSeF** invoice number;
- **SessionInvoicesInvNum** - invoice number;
- **SessionDateCreation** - session creation date;
- **SessionDateUpdated** - date of the last activity within the session;
- **SessionInvoicesCount** - number of invoices accepted within the session;
- **SessionInvoicesSuccessfulCount** - number of invoices successfully processed within the session;
- **SessionStatusUri** - address for downloading the **UPO** page. The link is generated on every status query;
- **SessionStatusUriExpiration** - date and time the address expires;
- **SessionInvoicesInvHash** - **SHA256** hash of the invoice, encoded in **Base64** format;
- **SessionInvoicesIssueDate** - date the **KSeF** number was assigned;
- **SessionInvoicesInvoicingDate** - date the invoice was accepted in the **KSeF** system (for further processing);
- **SessionInvoicesUri** - address for downloading the invoice **UPO**. The link is generated on every query;
- **SessionInvoicesUriExpiration** - date and time the address expires;
- **SessionInvoicesMode** - invoicing mode (**online**/**offline**).

## 📑 Generating invoice and UPO visualizations in PDF format

The last thing we will do is generate visualizations of invoices and UPO in **PDF** format according to the [**PDF/A-3**](https://en.wikipedia.org/wiki/PDF/A#PDF/A-3) standard ([**ISO 19005-3:2012**](https://www.iso.org/standard/57229.html)) for March 2026 (i.e. 2026-03-01). 

The invoice and UPO visualizations will be saved in the same folders as the invoices and UPO downloaded in **XML KSeF** format. In addition, the invoices and UPO generated in [**PDF/A-3**](https://en.wikipedia.org/wiki/PDF/A#PDF/A-3) format contain the embedded **XML** file of the **KSeF** invoice.

The invoice and UPO visualizations in **PDF** format additionally contain a watermark with the text: “ ***Generated locally at www.BONO-IT.pl*** ”

To do this, we run the following commands:

```
PS M:\KSeF-Firma> .\ksef-pdf-generator.exe `
  -s .\marzec_2026.json `
  -m "Generated locally at www.BONO-IT.pl"

KSeF PDF Generator - ver. 1.5.0
Copyright (c) 2025 - 2026 by Sebastian Stybel, www.BONO-IT.pl
------------------------------------------------------------------------------

State file provided: .\marzec_2026.json
Processing state file: .\marzec_2026.json
Added XML file from state: .\Faktury-Sprzedaz\1234567890-20260220-112233440000-12.xml

.....

Invoice version: FA (3)
Generating PDF...
PDF generated successfully: .\Faktury-Zakupy\1133557799-20260312-778899998877-11. pdf

.....

Invoice version: FA (3)
Generating PDF...
PDF generated successfully: .\Faktury-InnychFirm\1133557799-20260312-778899998877-11. pdf

.....

Invoice version: FA (3)
Generating PDF...
PDF generated successfully: .\Faktury-Autoryzowane\1133557799-20260312-778899998877-11. pdf

PS M:\KSeF-Firma> tree /f

Folder PATH listing for volume DataSS
Volume serial number is A4F7-F767
M:.
│   ksef-pdf-generator.exe
│   ksef-xml-download.exe
│   marzec_2026.csv
│   marzec_2026.json
│
├───Faktury-Sprzedaz
│       1234567890-20260220-112233440000-12.pdf
│       1234567890-20260220-112233440000-12.xml
│       1234567890-20260228-445566770000-34.pdf
│       1234567890-20260228-445566770000-34.xml
│       1234567890-20260309-889900AA0000-56.pdf
│       1234567890-20260309-889900AA0000-56.xml
│       1234567890-20260312-BBCCDDEE0000-78.pdf
│       1234567890-20260312-BBCCDDEE0000-78.xml
│
├───Faktury-Zakupy
│       1122334455-20260216-AA11BB22CC33-55.pdf
│       1122334455-20260216-AA11BB22CC33-55.xml
│       6677889900-20260221-BB00CC99DD88-44.pdf
│       6677889900-20260221-BB00CC99DD88-44.xml
│       1112223334-20260303-321123321123-33.pdf
│       1112223334-20260303-321123321123-33.xml
│       5556667778-20260309-456654456654-22.pdf
│       5556667778-20260309-456654456654-22.xml
│       1133557799-20260312-778899998877-11.pdf
│       1133557799-20260312-778899998877-11.xml
│
├───Faktury-InnychFirm
│       1122334455-20260216-AA11BB22CC33-55.pdf
│       1122334455-20260216-AA11BB22CC33-55.xml
│       6677889900-20260221-BB00CC99DD88-44.pdf
│       6677889900-20260221-BB00CC99DD88-44.xml
│       1112223334-20260303-321123321123-33.pdf
│       1112223334-20260303-321123321123-33.xml
│       5556667778-20260309-456654456654-22.pdf
│       5556667778-20260309-456654456654-22.xml
│       1133557799-20260312-778899998877-11.pdf
│       1133557799-20260312-778899998877-11.xml
│
├───Faktury-Autoryzowane
│       1122334455-20260216-AA11BB22CC33-55.pdf
│       1122334455-20260216-AA11BB22CC33-55.xml
│       6677889900-20260221-BB00CC99DD88-44.pdf
│       6677889900-20260221-BB00CC99DD88-44.xml
│       1112223334-20260303-321123321123-33.pdf
│       1112223334-20260303-321123321123-33.xml
│       5556667778-20260309-456654456654-22.pdf
│       5556667778-20260309-456654456654-22.xml
│       1133557799-20260312-778899998877-11.pdf
│       1133557799-20260312-778899998877-11.xml
│
├───UPO
│       UPO_20260309-SO-1111111100-11AA22BB55-11.pdf
│       UPO_20260309-SO-1111111100-11AA22BB55-11.xml
│       UPO_20260309-SO-1111111100-11AA22BB55-11_20260309-EE-11AA77BB00-66CC77DD22-11.pdf
│       UPO_20260309-SO-1111111100-11AA22BB55-11_20260309-EE-11AA77BB00-66CC77DD22-11.xml
│       UPO_20260312-SO-2222222200-33AA44BB88-22.pdf
│       UPO_20260312-SO-2222222200-33AA44BB88-22.xml
│       UPO_20260312-SO-2222222200-33AA44BB88-22_20260312-EE-22AA77BB00-77CC77DD22-22.pdf
│       UPO_20260312-SO-2222222200-33AA44BB88-22_20260312-EE-22AA77BB00-77CC77DD22-22.xml
│       UPO_20260319-SO-5555555500-33AA33BB99-33.pdf
│       UPO_20260319-SO-5555555500-33AA33BB99-33.xml
│       UPO_20260319-SO-5555555500-33AA33BB99-33_20260319-EE-55AA77BB00-88CC77DD22-44.pdf
│       UPO_20260319-SO-5555555500-33AA33BB99-33_20260319-EE-55AA77BB00-88CC77DD22-44.xml
│       UPO_20260330-SO-9999999900-66AA77BB00-44.pdf
│       UPO_20260330-SO-9999999900-66AA77BB00-44.xml
│       UPO_20260330-SO-9999999900-66AA77BB00-44_20260330-EE-66AA77BB00-99CC77DD22-33.pdf
│       UPO_20260330-SO-9999999900-66AA77BB00-44_20260330-EE-66AA77BB00-99CC77DD22-33.xml
│
└───Stan
        ksef_state.json

PS M:\KSeF-Firma>
```

The invoices and UPO in **PDF** format have been generated.

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/11.png)

## 📝 Script automating the process of downloading and generating KSeF documents in Windows PowerShell

To sum up the whole procedure described above, all that remains is to script it.

As the shell for the script I chose [**Windows PowerShell**](https://learn.microsoft.com/en-us/powershell/scripting/what-is-windows-powershell?view=powershell-7.5), because it is available without any additional installation in [**Microsoft Windows**](https://www.microsoft.com/en-us/windows) starting with **Windows 10**.

To begin with, let's define variables for all the necessary parameters, so that we can quickly modify the script's behavior in the future.

**File: `KSeF.ps1`**
```
Clear-Host # Clear the screen

$QUIET = "" # Show messages on the screen
#$QUIET = "--quiet" # Uncomment to enable quiet mode - without showing messages on the screen

# Welcome screen
if ($QUIET -eq "") {
    Write-Host "Downloading invoices from the KSeF system"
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
```

Next, let's create the necessary directory structure in which the data downloaded from the **KSeF** system will be stored.

```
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
```

Finally, we run five commands, in line with what we planned above, using the variables defined earlier.

```
# Downloading sales, purchase, other companies' and authorized invoices in KSeF XML format

& $LocDIR/ksef-xml-download.exe `
  --nip $KSeFNIP `
  --token $KSeFToken `
  --action InvoiceList `
  --subject-type Subject1and2and3andAuth `
  --download-xml `
  --xml-sub1-output-dir $KSeFInvSub1DIR `
  --xml-sub2-output-dir $KSeFInvSub2DIR `
  --xml-sub3-output-dir $KSeFInvSub3DIR `
  --xml-subauth-output-dir $KSeFInvSubAuthDIR `
  --ksef-state-dir $KSeFJSONStateDIR `
  --output json `
  --output-filename $KSeFOutputFileNameJSON `
  --output-append `
  --output-dir $KSeFJSONOutputDIR `
  --date-from $KSeFDownloadStart `
  $QUIET

# Downloading the list of sales, purchase, other companies' and authorized invoices in CSV format

& $LocDIR/ksef-xml-download.exe `
  --nip $KSeFNIP `
  --token $KSeFToken `
  --action InvoiceList `
  --subject-type Subject1and2and3andAuth `
  --download-xml `
  --xml-sub1-output-dir $KSeFInvSub1DIR `
  --xml-sub2-output-dir  $KSeFInvSub2DIR `
  --xml-sub3-output-dir $KSeFInvSub3DIR `
  --xml-subauth-output-dir $KSeFInvSubAuthDIR `
  --ksef-state-dir $KSeFCSVStateDIR `
  --output csv `
  --output-filename $KSeFOutputFileNameCSV `
  --output-append `
  --output-dir $KSeFCSVOutputDIR `
  --date-from $KSeFDownloadStart `
  $QUIET

# Downloading the list of sent sessions and UPO XML invoices in CSV format

& $LocDIR/ksef-xml-download.exe `
  --nip $KSeFNIP `
  --token $KSeFToken `
  --action SessionHistory `
  --download-upo-xml `
  --xml-upo-output-dir $KSeFUPODIR `
  --ksef-state-dir $KSeFJSONStateDIR `
  --output csv `
  --output-filename $KSeFUPOOutputFileNameCSV `
  --output-append `
  --output-dir $KSeFUPOCSVOutputDIR `
  --date-from $KSeFDownloadStart `
  $QUIET

# Downloading the list of sent sessions and UPO XML invoices in JSON format

& $LocDIR/ksef-xml-download.exe `
  --nip $KSeFNIP `
  --token $KSeFToken `
  --action SessionHistory `
  --download-upo-xml `
  --xml-upo-output-dir $KSeFUPODIR `
  --ksef-state-dir $KSeFCSVStateDIR `
  --output json `
  --output-filename $KSeFUPOOutputFileNameJSON `
  --output-append `
  --output-dir $KSeFUPOJSONOutputDIR `
  --date-from $KSeFDownloadStart `
  $QUIET

# Generating visualizations of invoices and UPO in PDF format (PDF/A-3 standard - ISO 19005-3:2012) based on the invoices and UPO XML downloaded from the KSeF system, together with a watermark

& $LocDIR/ksef-pdf-generator.exe `
  --state $KSeFStateJSON `
  -m $KSeFWatermark `
  $QUIET
```

The complete script can be downloaded from the [**KSeF.ps1**](https://github.com/sstybel/KSeF-EN/blob/main/KSeF.ps1) repository.

## 📆 Creating a Windows scheduled task to run the automation

Finally, the script needs to be set *"in motion"*, i.e. triggered (run) periodically. In [**Microsoft Windows**](https://www.microsoft.com/en-us/windows) we have Task Scheduler, in which we will create a recurring task.

The task cannot be run too frequently, because the **KSeF** system has a safeguard against being overloaded with an excessive number of calls. The most reasonable interval between runs is **2h** - **4h**, i.e. from 12 to 6 runs per day - if the computer is switched on 24 hours a day.

As for invoking a script written in [**Windows PowerShell**](https://learn.microsoft.com/en-us/powershell/scripting/what-is-windows-powershell?view=powershell-7.5) in a Task Scheduler task, on the task's **Actions** tab you need to fill in the form as follows:

- Program/script: **`Powershell.exe`**
- Add arguments (optional): **`-ExecutionPolicy Bypass M:\KSeF-Firma\KSeF.ps1`**
- Start in (optional): **`M:\KSeF-Firma\`**

You can download the exported Task Scheduler task from the repository: [**BONO-IT_KSeF.xml**](https://github.com/sstybel/KSeF-EN/blob/main/KSeF.ps1).

![Screen-Shot](https://github.com/sstybel/KSeF-EN/blob/main/images/12.png)

---

## 💾 Download

<a href="https://github.com/sstybel/KSeF-EN/releases/latest"><img alt="Static Badge" src="https://img.shields.io/badge/download-red?style=for-the-badge&label=stable&color=%23FF0000&link=https%3A%2F%2Fgithub.com%2Fsstybel%2FKSeF-EN%2Freleases%2Flatest"></a> ![GitHub Release](https://img.shields.io/github/v/release/sstybel/KSeF-EN?sort=date&display_name=release&style=for-the-badge&logo=github&label=release&link=https%3A%2F%2Fgithub.com%2Fsstybel%2FKSeF-EN) ![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/sstybel/KSeF-EN/total?style=for-the-badge&logo=github&link=https%3A%2F%2Fgithub.com%2Fsstybel%2FKSeF-EN)

## 🧑‍💻 GitHub

[![GitHub Stats](https://github-stats-extended.vercel.app/api?username=sstybel&rank_icon=github&show=reviews%2Cdiscussions_started%2Cdiscussions_answered%2Cprs_merged%2Cprs_merged_percentage%2Cprs_commented%2Cprs_reviewed%2Cissues_commented%2Ccontributions%2Call_time_contribs&show_icons=true&include_all_commits=true&theme=aura_dark)](https://github-stats-extended.vercel.app/api?username=sstybel&rank_icon=github&show=reviews%2Cdiscussions_started%2Cdiscussions_answered%2Cprs_merged%2Cprs_merged_percentage%2Cprs_commented%2Cprs_reviewed%2Cissues_commented%2Ccontributions%2Call_time_contribs&show_icons=true&include_all_commits=true&theme=aura_dark)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[![GitHub Stats](https://github-stats-extended.vercel.app/api/top-langs?username=sstybel&langs_count=6&theme=monokai)](https://github-stats-extended.vercel.app/api/top-langs?username=sstybel&langs_count=6&theme=monokai)

&nbsp;

---

## ©️ Copyright &copy; 2025 - 2026 by Sebastian Stybel, [www.BONO-IT.pl](https://www.bono-it.pl/)
