# flutter_e_firebase

##### OBS: SEMPRE rodar o flutterfire configure no final, pois de TUDO instalado.

##### Sobrescreva TUDO!

A new Flutter project.

## Getting Started no Firebase

https://www.youtube.com/watch?v=mEdijOhwp9k

# Instalando Firebase no projeto

flutter pub add firebase_core

# Instalando Banco de dados Firestore Cloud

flutter pub add cloud_firestore

# Instalando o Auth do firebase

flutter pub add firebase_auth

# Comando para instalar o firebase no flutter

dart pub global activate flutterfire_cli

# Usar o comando CLI do flutterl é igual ao firebase init no angular

###### "flutterfire configure" é iqual ao "firebase init" para Angular

flutterfire configure

## caso de error de path

## Installed executable flutterfire.

## Warning: Pub installs executables into C:\Users\ofici\AppData\Local\Pub\Cache\bin, which is not on your path.

## You can fix that by adding that directory to your system's "Path" environment variable.

## A web search for "configure windows path" will show you how.

## Activated flutterfire_cli 1.3.2.

Passo a passo no Windows:
Copie o caminho que apareceu no seu erro:
C:\Users\ofici\AppData\Local\Pub\Cache\bin
No menu iniciar, digite "Variáveis de ambiente" e selecione "Editar as variáveis de ambiente do sistema".
Clique no botão Variáveis de Ambiente (embaixo, na direita).
Na janela que abrir, procure o quadro Variáveis de utilizador (o de cima) e dê um clique duplo em Path.
Clique no botão Novo e cole o caminho que você copiou no passo 1.
Dê OK em todas as janelas.
Importante: Feche o seu terminal (ou VS Code) e abra-o novamente para as alterações fazerem efeito.

## teremos algo parecido com isto

## OBS: Para todo pacote instalado após a flutter configure rodado, o comando TEM que ser novamente feito.

C:\_Dev\flutter\Flutter-Firebase\flutter_e_firebase>flutterfire configure
i Found 20 Firebase projects.
✔ Select a Firebase project to configure your Flutter application with · fluterweb01 (FluterWeb01)
✔ Which platforms should your configuration support (use arrow keys & space to select)? · android, ios, macos, web, windows
i Firebase android app com.example.flutter_e_firebase is not registered on Firebase project fluterweb01.
i Registered a new Firebase android app on Firebase project fluterweb01.
i Firebase ios app com.example.flutterEFirebase is not registered on Firebase project fluterweb01.
i Registered a new Firebase ios app on Firebase project fluterweb01.
i Firebase macos app com.example.flutterEFirebase registered.
i Firebase web app flutter_e_firebase (web) is not registered on Firebase project fluterweb01.
i Registered a new Firebase web app on Firebase project fluterweb01.
i Firebase windows app flutter_e_firebase (windows) is not registered on Firebase project fluterweb01.
i Registered a new Firebase windows app on Firebase project fluterweb01.

Firebase configuration file lib\firebase_options.dart generated successfully with the following Firebase apps:

Platform Firebase App Id
web 1:42155495380:web:bcc38..............
android 1:42155495380:android:798.............
ios 1:42155495380:ios:178.................
macos 1:42155495380:ios:178f7e96530.........
windows 1:42155495380:web:7f3ae8d803..........

## Documentação

https://firebase.google.com/docs/flutter/setup

## Cloud Firebase Store

https://console.firebase.google.com/u/0/project/fluterweb01/firestore

##### Iniciar o firebase no projeto no main.dart

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// ...

await Firebase.initializeApp(
options: DefaultFirebaseOptions.currentPlatform,
);

#### é preciso ir no android\app\build.gradle.kts eediar o defaultConfig

defaultConfig {
// TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
applicationId = "com.example.flutter_e_firebase"
// You can update the following values to match your application needs.
// For more information, see: https://flutter.dev/to/review-gradle-config.
// minSdk = flutter.minSdkVersion
minSdk = 19 ///versão minima do firebase.
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
multiDeskEnabled true

    }
