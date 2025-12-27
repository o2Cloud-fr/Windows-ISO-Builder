# Windows-ISO-Builder
Script PowerShell permettant de créer automatiquement des images ISO Windows personnalisées avec configuration automatique (autounattend.xml). Idéal pour les déploiements automatisés, les environnements VM et les installations d'entreprise.
# Windows ISO Builder

Script PowerShell permettant de créer automatiquement des images ISO Windows personnalisées avec configuration automatique (autounattend.xml). Idéal pour les déploiements automatisés, les environnements VM et les installations d'entreprise.

![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-blue.svg)
![Windows](https://img.shields.io/badge/Windows-10%2F11-blue.svg)
![License](https://img.shields.io/badge/License-o2Cloud-yellow.svg)

## 📋 Description

Ce script automatise la création d'ISO Windows personnalisées en intégrant un fichier de réponse autounattend.xml pour une installation entièrement automatisée. Il utilise l'outil oscdimg du Windows ADK pour générer des images ISO bootables compatibles UEFI et BIOS.

## ✨ Fonctionnalités

- **🔄 Copie automatisée** : Extraction complète des fichiers depuis l'ISO source
- **⚙️ Intégration autounattend.xml** : Configuration d'installation automatique
- **💿 ISO bootable** : Support UEFI et BIOS Legacy
- **🚀 Déploiement rapide** : Génération d'ISO prête à l'emploi
- **🔧 Personnalisable** : Variables configurables pour s'adapter à vos besoins

## 🎯 Cas d'usage

- **Déploiements d'entreprise** : Installation standardisée sur plusieurs machines
- **Environnements VM** : Création rapide de machines virtuelles
- **Configuration automatique** : Installation Windows sans intervention

## 📦 Pré-requis

- **Windows 10/11** ou Windows Server 2016+
- **PowerShell 5.1** ou supérieur
- **Windows ADK** (Assessment and Deployment Kit) installé
  - Composant requis : **Deployment Tools**
- **ISO Windows** montée ou extraite
- **Privilèges administrateur** pour l'exécution du script
- **Espace disque** : ~10 GB pour le dossier de travail + taille de l'ISO finale

## 🚀 Installation

### 1. Installer Windows ADK

Téléchargez et installez le Windows ADK depuis le site Microsoft :
- [Windows ADK pour Windows 11](https://go.microsoft.com/fwlink/?linkid=2243390)
- [Windows ADK pour Windows 10](https://go.microsoft.com/fwlink/?linkid=2120254)

**Important** : Lors de l'installation, sélectionnez au minimum le composant **"Deployment Tools"**

### 2. Cloner le dépôt

```powershell
git clone https://github.com/o2Cloud-fr/Windows-ISO-Builder.git
cd Windows-ISO-Builder
```

### 3. Préparer l'environnement

1. **Montez votre ISO Windows** (clic droit > Monter) ou notez la lettre du lecteur
2. **Préparez votre fichier autounattend.xml** avec vos configurations
3. **Modifiez les variables** dans le script selon vos chemins

## 💻 Utilisation

### Configuration des variables

Éditez le script et ajustez les chemins selon votre environnement :

```powershell
$isoSource = "G:\"  # Lettre du lecteur avec l'ISO Windows monté
$workDir = "C:\ISO_Build_o2Cloud"  # Dossier de travail temporaire
$outputISO = "C:\Windows_o2CloudVM.iso"  # Chemin de l'ISO finale
$autounattendPath = "C:\Users\$env:USERNAME\Downloads\autounattend.xml"  # Fichier de réponse
```

### Exécution

Lancez le script **en tant qu'administrateur** :

```powershell
# Depuis PowerShell avec privilèges élevés
.\Build-WindowsISO.ps1
```

### Étapes du processus

1. ✅ Création du dossier de travail
2. ✅ Copie des fichiers depuis l'ISO source
3. ✅ Intégration du fichier autounattend.xml
4. ✅ Génération de l'ISO bootable avec oscdimg
5. ✅ ISO finale créée et prête à l'emploi

## 📁 Structure du projet

```
Windows-ISO-Builder/
├── Build-WindowsISO.ps1       # Script principal
├── README.md                   # Documentation
├── autounattend.xml.example   # Exemple de fichier de réponse
├── LICENSE                     # Licence du projet
└── docs/                       # Documentation additionnelle
    ├── autounattend-guide.md  # Guide de configuration
    └── troubleshooting.md     # Résolution de problèmes
```

## ⚙️ Configuration autounattend.xml

Le fichier `autounattend.xml` permet d'automatiser l'installation Windows. Voici les éléments clés à configurer :

### Éléments essentiels

```xml
<!-- Clé de produit -->
<ProductKey>XXXXX-XXXXX-XXXXX-XXXXX-XXXXX</ProductKey>

<!-- Configuration régionale -->
<InputLocale>fr-FR</InputLocale>
<SystemLocale>fr-FR</SystemLocale>

<!-- Compte utilisateur -->
<UserAccounts>
    <AdministratorPassword>
        <Value>VotreMotDePasse</Value>
    </AdministratorPassword>
</UserAccounts>

<!-- Configuration réseau -->
<NetworkLocation>Work</NetworkLocation>
```

### Exemples de configurations

Consultez le fichier `autounattend.xml.example` pour des exemples complets incluant :
- Configuration KMS
- Paramètres réseau
- Installation de logiciels
- Scripts post-installation

## 🔍 Résolution des problèmes

### Erreur : oscdimg introuvable

**Solution** : Vérifiez que Windows ADK est installé correctement et que le chemin vers oscdimg.exe est correct dans le script.

```powershell
# Vérifier la présence d'oscdimg
Test-Path "C:\Program Files (x86)\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\amd64\Oscdimg\oscdimg.exe"
```

### Erreur : Fichiers boot manquants

**Solution** : Assurez-vous que l'ISO source est complète et non corrompue. Les fichiers `etfsboot.com` et `efisys.bin` doivent être présents.

### ISO non bootable

**Solution** : Vérifiez que les chemins vers les fichiers boot sont corrects :
- `$workDir\boot\etfsboot.com` (BIOS Legacy)
- `$workDir\efi\microsoft\boot\efisys.bin` (UEFI)

### Espace disque insuffisant

**Solution** : Libérez de l'espace ou modifiez la variable `$workDir` pour pointer vers un disque avec plus d'espace disponible.

## 🛠️ Options avancées

### Personnalisation de l'ISO

Le script utilise oscdimg avec les options suivantes :

```powershell
-m        # Active le maximum de compatibilité
-o        # Optimise le stockage en détectant les fichiers dupliqués
-u2       # Produit une image ISO UDF
-udfver102  # Spécifie la version UDF 1.02
-bootdata:2  # Spécifie un double boot (BIOS + UEFI)
```

### Ajouter des drivers

Pour intégrer des drivers dans l'ISO :

```powershell
# Après la copie des fichiers, avant la création de l'ISO
$driversPath = "C:\Drivers"
Copy-Item -Path "$driversPath\*" -Destination "$workDir\sources\$OEM$\$$\Drivers" -Recurse -Force
```

### Intégrer des mises à jour

```powershell
# Utiliser DISM pour intégrer les mises à jour
$wimPath = "$workDir\sources\install.wim"
Mount-WindowsImage -ImagePath $wimPath -Index 1 -Path "$workDir\mount"
Add-WindowsPackage -Path "$workDir\mount" -PackagePath "C:\Updates"
Dismount-WindowsImage -Path "$workDir\mount" -Save
```

## 📊 Performances

| Opération | Temps moyen | Espace disque |
|-----------|-------------|---------------|
| Copie des fichiers | 5-10 min | ~6 GB |
| Création ISO | 2-5 min | ~4-5 GB |
| **Total** | **7-15 min** | **~10 GB** |

*Temps indicatifs sur un SSD avec Windows 11 ISO standard*

## 🤝 Contributing

Les contributions sont les bienvenues ! Voici comment participer :

1. **Fork** le projet
2. **Créez** votre branche de fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. **Committez** vos changements (`git commit -m 'Add some AmazingFeature'`)
4. **Push** vers la branche (`git push origin feature/AmazingFeature`)
5. **Ouvrez** une Pull Request

## 🔗 Projets connexes

- [DNS4EU - Configuration DNS automatisée](https://github.com/o2Cloud-fr/DNS4EU)
- [CheckSec - Vérification Windows Defender](https://github.com/o2Cloud-fr/CheckSec)

## 👥 Authors

- [@o2Cloud](https://www.github.com/o2Cloud-fr)

## 📧 Support

Pour obtenir de l'aide ou signaler un problème :

- **Email** : github@o2cloud.fr
- **Issues** : [GitHub Issues](https://github.com/o2Cloud-fr/Windows-ISO-Builder/issues)
- **Discussions** : [GitHub Discussions](https://github.com/o2Cloud-fr/Windows-ISO-Builder/discussions)

## 📄 License

[Apache-2.0 license](https://github.com/o2Cloud-fr/Windows-ISO-Builder/blob/main/LICENSE)

```
Copyright 2025 o2Cloud

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0
```

## 🏢 Used By

Ce projet est utilisé par :

- **o2Cloud** - Déploiements d'infrastructure

## 🛠️ Tech Stack

**Scripting:** PowerShell 5.1+

**Tools:** Windows ADK, oscdimg, DISM

**Platform:** Windows 10/11, Windows Server 2016+

## 🔗 Links

[![portfolio](https://img.shields.io/badge/my_portfolio-000?style=for-the-badge&logo=ko-fi&logoColor=white)](https://vcard.o2cloud.fr/)
[![linkedin](https://img.shields.io/badge/linkedin-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/remi-simier-2b30142a1/)

## 📚 Ressources

- [Documentation Windows ADK](https://docs.microsoft.com/en-us/windows-hardware/get-started/adk-install)
- [Guide autounattend.xml](https://docs.microsoft.com/en-us/windows-hardware/customize/desktop/unattend/)
- [Référence oscdimg](https://docs.microsoft.com/en-us/windows-hardware/manufacture/desktop/oscdimg-command-line-options)

---

![Logo](https://o2cloud.fr/logo/0.png)

**Made with ❤️ by o2Cloud**