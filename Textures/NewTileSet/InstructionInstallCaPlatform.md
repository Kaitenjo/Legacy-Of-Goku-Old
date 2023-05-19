# CAEP - Code Architects Enterprise Platform

## Cos'è CAEP

Il CAEP è un ambiente di sviluppo sviluppato da Code Architects integrato in Visual Studio e Visual Studio Code, gli IDE di sviluppo Microsoft.

## Quali sono i requisiti tecnici per poter usare il CAEP

Il CAEP puà essere installato su:

Windows 10 (**non** la versione _Windows Insider_) con minimo 16 GB di RAM e 4 core (1,8 GHz min) e un disco SSD con 40 GB di spazio disponibile.
> Attenzione: non è considerato lo spazio disco da dedicare ai progetti di sviluppo.

> (NB: In caso si voglia controllare che la versione installata non sia _Windows Insider_, andare [qui](CheckWindowsInsider.md)).

Per il momento è supportata anche l'installazione in ambiente virtualizzato, purchè sia un ambiente Microsoft Hyper-v.
> (NB: In caso si lavori su una Virtual Machine bisognerà abilitare la funzionalità di **_Nested Virtualization_** eseguendo il comando `Set-VMProcessor -VMName < VMName > -ExposeVirtualizationExtensions $true`, sostituendo **< VMName >** con il nome della Virtual Machine su cui si sta cercando di installare il CA Platform.)

Il processo di installazione richiede che il Windows 10 sia:

- collegato ad internet
- che l'esecuzione del processo di installazione sia avviato in modalità "_run as Administrator_"
- che sia possibile scaricare alcuni programmi da internet (citati in seguito) e che non vi siano policy aziendali che ne blocchino l'installazione
- che il repository di Code Architects sia raggiungibile sulla porta TCP 444 in modalità HTTPS
- che siano raggiungibili i registry pubblici di NuGet e NPM
- che non vi siano antivirus che blocchino il processo di installazione e successivamente l'uso dei programmi installati
- che non vi siano firewall che blocchino il processo di installazione e successivamente l'uso dei programmi installati
- che sia possibile eseguire degli script Powershell, quindi che sia stata fatta la seguente abilitazione:  ```Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned```;
![Set Execution Policy](.\Images\SetExecutionPolicyRemoteSigned.png)

Sul Windows 10 saranno abilitate le seguenti funzionalità:

- Windows Subsystem Linux 2 (WSL)
- Virtual Machine Platform

e verranno inoltre utilizzate le seguenti variabili di ambiente:

- PATH:
  - C:\windows\system32
  - C:\windows\system32\wbem
  - C:\windows
  - C:\windows\system32\windowspowershell\v1.0

Per poter usare il CAEP è necessario installare una serie di tools indispensabili al funzionamento dell'ambiente di sviluppo:

- Git
- Node.js
- npm
- DotNet Core
- Visual Studio Code
- Visual Studio
- Una distribuzione Linux (default Ubuntu)
- Docker Desktop

> **NB: Ambienti vmware non possono funzionare. E' necessario Hyper-V.**

## Powershell output properties

Per evitare che l'output si blocchi:
- aprire Powershell come amministratore
- cliccare sulla barra in alto col destro e dopo su *properties*
  ![Powershell properties](.\Images\PowershellProperties.png)
- disabilitare i due check
  ![Powershell properties edit options](.\Images\PowershellPropertiesEditSettings.png)

## Istruzioni installazione CA Framework

Il processo di installazione può essere effettuato manualmente oppure si può usare il wizard di isntallazione. Nel presente documento verrà fatti riferimento solo a Wizard, per il dettaglio delle installazioni dei sincoli componenti si dovrà fare riferimento alla documentazione dettagliata.
Il wizard esegue cinque step principali:

- verifica dei requisiti
- installazione dei requisiti non soddisfatti (opzionale)
- installazione del CAEP
- verifica del funzionamento
- raccolta dei log di installazione

### Download e lancio del programma di installazione

1. Andare sul link [https://github.com/codearchitects/Ca-Tools](https://github.com/codearchitects/Ca-Tools);

2. Premere il tasto verde **Code** per aprire il menu a tendina; ![Code Button](.\Images\CodeButton.png)

3. Dal menu a tendina premere il tasto **Download ZIP** per scaricare il progetto;
   ![Github Download Zip](.\Images\GithubDownloadZIP.png)

4. Una volta scaricato il pacchetto ZIP bisogna estrarne il contenuto. Per fare ciò si può premere il pulsante **Estrai tutto** che si trova nella barra degli strumenti di **Strumenti per Cartelle Compresse** del File Explorer;
   ![Extract Zip](.\Images\ExtractZIP.png)

5. Dopo aver estratto il contenuto del pacchetto ZIP, bisognerà passare nella cartella estratta e sbloccare il file **caep-installer.ps1**.
   ![Unblock script](.\Images\UnblockScript.png)

6. Successivamente, sarà necessario aprire powershell come **Amministratore**;
   ![Run PS as Admin](.\Images\RunPowershellAsAdmin.png)
   > PS: Nel nostro esempio utilizzeremo _Windows PowerShell con la versione 5.1_, ma **è indifferente** la versione di PowerShell utilizzata;

7. Una volta aperto PowerShell come Amministratore bisogna utilizzare il comando **`cd $HOME\Downloads\Ca-Tools-main`** per passare nella cartella estratta nel punto _4_;
   ![cd Ca-Tools-main](.\Images\CdCa-Tools-main.png)
   > PS: In caso si sia selezionato un altro percorso per l'estrazione dei contenuti del ZIP, sarà necessario **utilizzare il proprio percorso** e **non** quello definito nelle istruzioni (quindi utilizzare il comando **`cd C:\mio\percorso`**). Si può ottenere il percorso della cartella estratta seguendo l'isruzione mostrata nell'immagine successiva;
   ![Find Path Ca-Tools-main](.\Images\FindPathCa-Tools-main.png)

8. Dopo che si è passati nella cartella CaTools-main bisogna eseguire il comando **`Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`** e selezionare **`Y`** alla ***Execution Policy Change***;
   ![Set Execution Policy](.\Images\SetExecutionPolicyRemoteSigned.png)

9. Una volta che si è impostato _l'Execution Policy_ si potrà avviare lo script eseguendo il comando **`.\caep-installer.ps1`**. In caso venga eseguito per la prima volta sarà necessario autorizzare l'esecuzione del software (si consiglia di scegliere **`A`**);
    ![Run script](.\Images\RunScriptWithAccept.png)

### Verifica dei prerequisiti

### Installazione dei requisiti

### Installazione di CAEP

### Verifica del funzionamento

### Raccolta dei log

## Per effettuare l'installazione del CA Enterprise Framework è necessario seguire i seguenti passi

1. Con l'accettazione all'esecuzione dello script _**caep-installer.ps1**_ si aprirà una finestra con i Check Requirments, con uno dei seguenti casi:

    - Non si è soddisfatto nessun requisito. In questo caso si chiederà di scaricare e installare ognuno dei requisiti;
     ![Check Requirements None](.\Images\InstallCaPlatformCheckRequirementsNone.png)
    - Si è soddisfatto qualche requisito. In questo caso si chiederà di scaricare e installare solo i requisiti non soddisfatti;
     ![Check Requirements Some](.\Images\InstallCaPlatformCheckRequirementsSome.png)
    - Si sono soddisfatti tutti i requisiti, In questo caso si passerà diretamente all'installazione del Ca Tools (**step 8**).
     ![Check Requirements All](.\Images\InstallCaPlatformCheckRequirementsAll.png)

2. Se uno dei Software Requirement non è soddisfatto (avente _**Status KO**_), l’installer chiederà se lo si vuole installare automaticamente tramite esso, alla quale si potrà rifiutare o accettare;
![Download Requirment](.\Images\InstallCaPlatformDownloadRequirement.png)
    - In caso si rifiuta l'installazione dell'applicazione, l'installer si bloccherà e chiederà di installarlo manualmente per poter procedere con l'installazione del CA Enterprise Platform;
![Download Requirment Declined](.\Images\InstallCaPlatformDownloadRequirementDeclined.png)
    - In caso si accetta l'installazione dell'applicazione, l'installer scaricherà l'applicazione necessaria e lo installerà;
![Download Requirment Accepted](.\Images\InstallCaPlatformDownloadRequirementAccepted.png)

> NB: Lo **step 2** verrà effettuato per **ogni Requirement non soddisfatto**.

3. Nel caso dei Requirement _Windows Subsystem Linux_ e _Virtual Machine Platform_ anziché scaricare e installare un Software, verranno abilitate delle Feature di Windows. Ogni volta che una Feature è stata abilitata l'installer chiederà di riavviare il Sistema per completare la loro abilitazione. Le immagini successive mostrano i passaggi effettuati per l'abilitazione delle Feature;
![Enable WSL](.\Images\InstallCaPlatformEnableWSL.png)
![Install Ca Platform Enable WSL Complete](.\Images\InstallCaPlatformEnableWSLComplete.png)
![Install Ca Platform Enable VMP](.\Images\InstallCaPlatformEnableVMP.png)
![Install Ca Platform Enable VMP Complete](.\Images\InstallCaPlatformEnableVMPComplete.png)

4. Dopo il riavvio del Sistema lo script verrà eseguito automaticamente con i permessi da amministratore, pertanto comparirà un alert per la sua esecuzione alla quale bisogna confermare. Una volta avviato lo script si noterà che gli **Status KO** che si avevano prima sono stati sostituiti da un **OK**;
![Check Requirements after step 11](.\Images\InstallCaPlatformCheckRequirementsVMP.png)

5. Dopo aver fatto l'update di WSL sarà necessario installarsi la Distribuzione Linux, che di default è _**Ubuntu 20.04 LTS**_;
![Download Linux Distro](.\Images\InstallCaPlatformDownloadLinuxDistro.png)
![Download Linux Distro](.\Images\InstallCaPlatformDownloadLinuxDistroComplete.png)

> NB: In caso si voglia utilizzare un'altra Distribuzione Linux, per ottenere la lista delle Distribuzioni compatibili bisogna utilizzare il comando **`wsl -l -o`** (eseguito su un'altro PowerShell o CMD). Una volta scelto la Distribuzione Linux preferita, la si può installare utilizzando il comando **`wsl --install -d < DistroLinux >`** e sostituendo il **< DistroLinux >** con il nome della Distribuzione Linux che si è scelto.

6. Una volta che si è installato la Distribuzione Linux, esso si aprirà automaticamente e richiederà la creazione di un account inserendo username e password a scelta. Dopo la creazione dell'account si potrà chiudere _**Ubuntu**_;
![Ubuntu Create Account](.\Images\Ubuntu.png)

7. L'ultimo Software Requirement da soddisfare è _Docker_. Il quale procedimento automatico di installazione è uguale alle precedenti, l'unica differenza che si ha, è che a fine installazione è necessario effettuare il ***Logout dall'account***. Al Login successivo verrà avviato di nuovo lo script di installazione in maniera automatica;
![Download Docker](.\Images\InstallCaPlatformDownloadDocker.png)
    - Se si dispone di un Proxy è necessario configurarlo in ***Resources > Proxies***. ![Docker Wsl Integration](.\Images\DockerProxies.png)

8. Dopo aver _soddisfatto tutti i Requirement_ si passerà alla vera e propria installazione del CAEP. Il primo step da effettuare è quello di installare il Ca-Tools, il quale contiene strumenti necessari per l'installazione del CAEP;
![Ca Tools](.\Images\InstallCaPlatformInstallCaTools.png)

9. Dopo aver installato il Ca-Tools, l'installer cercherà le credenziali di Azure DevOps sul computer.
    - **Se non li trova** l'utente dovrà inserirli manualmente nelle caselle corrispondenti;
   ![Npm Login No Cretential](.\Images\InstallCaPlatformLoginNpmNoAccount.png)
   > NB: Alla casella **Username** non bisogna inserire nè _email_ nè _collaboration\username_, ma semplicemente lo username (Esempio: Mario Rossi = mrossi). Invece nella casella **Token** non bisogna inserire la propria password, ma il Token generato da Azure DevOps.
    - **Se li trova**, le credenziali di Azure DevOps verranno inserite automaticamente nelle caselle e chiederà se si vuole effettuare il login con quelle credenziali o meno;
    ![Npm Login With Credential](.\Images\InstallCaPlatformLoginNpmWithAccount.png)
    > NB: In caso non si disponga del Token di Azure DevOps lo si può generare dal link [https://devops.codearchitects.com:444](https://devops.codearchitects.com:444), accedendo con le credenziali fornite da noi.

10. Una volta effettuato il login su npm si potrà installare effettivamente il CA Platform; ![Install CA Platform](.\Images\InstallCaPlatformInstallCaPlatform.png)

11. Dopo che si è installato il CA Enterprise Platform si sarà conclusa l'installazione e si passerà all'esecuzione del comando `ca scar` per controllare che il CAEP sia stato installato correttamente. Tuttavia, prima di fare ciò, si chiederà di scaricare un file di configurazione per il progetto di prova che verrà realizzato. ![Install CA Platform](.\Images\InstallCaPlatformDownloadScarfaceConfigJson.png)

12. Infine si eseguirà il comando `ca scar`.
![Install CA Platform](.\Images\InstallCaPlatformExecuteCaScar.png)

> NB: Il tasto _**End**_ compare dopo che il progetto è stao buildato e Visual Studio Code si è aperto.

> NB: In caso **dopo 30 minuti** non compare ancora il tasto _**End**_, chiudere forzatamente il processo premendo 2/3 volte _**Ctrl+C**_ dalla console PowerShell, eseguire lo script _**send-logs.ps1**_ che si trova sempre nella cartella _Ca-Tools-main_ e mandare un'email di assistenza presso l'indirizzo email _**supportoframework@codearchitects.com**_

13. Una volta che si sarà premuto il tasto _**End**_, bisognerà aspettare qualche istante, affinché i log inerenti l'installazione vengano inviati ai nostri server. Dopodiché l'installazione del CAEP potrà ritenersi conclusa con successo.
