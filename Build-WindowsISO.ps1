# Variables
$isoSource = "G:\"  # Lettre du lecteur avec l'ISO Windows monté
$workDir = "C:\ISO_Build_o2Cloud"
$outputISO = "C:\Windows_o2CloudVM_KMS_ok.iso"
$autounattendPath = "C:\Users\$env:USERNAME\Downloads\autounattend.xml"

# Créer le dossier de travail
New-Item -Path $workDir -ItemType Directory -Force

# Copier les fichiers de l'ISO
Copy-Item -Path "$isoSource\*" -Destination $workDir -Recurse -Force

# Copier autounattend.xml à la racine
Copy-Item -Path $autounattendPath -Destination "$workDir\autounattend.xml" -Force

# Créer l'ISO avec oscdimg
$oscdimg = "C:\Program Files (x86)\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\amd64\Oscdimg\oscdimg.exe"
$etfsboot = "$workDir\boot\etfsboot.com"
$efisys = "$workDir\efi\microsoft\boot\efisys.bin"

& $oscdimg -m -o -u2 -udfver102 -bootdata:2#p0,e,b$etfsboot#pEF,e,b$efisys $workDir $outputISO

Write-Host "ISO créé : $outputISO"