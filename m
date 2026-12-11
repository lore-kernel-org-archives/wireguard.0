Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4950606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 10:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=NFsQerYs
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id a0184ca9;
	Sat, 19 Dec 2026 09:04:49 +0000 (UTC)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [2a00:1450:4864:20::334])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id e40ede56
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 20:54:00 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bc1c8e8e73so8052375e9.1
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 12:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797022440; x=1797627240; darn=lists.zx2c4.com;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ymc3Yu3GqDCM9So3Xf4MUGMOaAmIV86VHI4UnDphwwE=;
 b=NFsQerYs+1Z0Dh3eJVTGfxwGNi2IgF9F1McUzUr2aLdt9QOmMM7TtO6lRxy5cu1SVu
 cn23lBd2mfTPtrB7r13naGaYOFkzbCqP2RkJzkui/eGaLVUqVQlw2lcp79GOX6Af5T+M
 JLNlEsBM2OAzELEBFyFUAx4PU4bzQx/faes5amorMKiFWrpj32QbDaKOf84QHzG6aov4
 NjlC+ZZwI2fDJ6HJKlSuyMwpEJV80qwXyQdFMuuCfp974ZFWPHV2gzNEisXs6B2fjL8Q
 4jUuIwAYJhA4X3PrfrsEExRjO/WOdygqqLse0O8LLpoiTuNLHgyrMBZnYA1nsby3Gx5m
 4aeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022440; x=1797627240;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ymc3Yu3GqDCM9So3Xf4MUGMOaAmIV86VHI4UnDphwwE=;
 b=XwuDSd8U7oeQERO+z3XD3+sCAmEch0KPUSc8qfpVLWWtTd+FSg39+uh110zzZTkoE0
 eB22GFkFSEMZXyxU+xWdiCokNuzfiGjuuqB0HN39LHxS+BW9Kz1vpxZR7gUlBOs/oQ9g
 yquhdAcKojnxMmxaGNXcqYep5NZ/LDuWY+A44uPMMqhBM4OPxO/tLBK04i5uux72D8Vk
 taFYEQi+hnIttI1/f3vVTnmuYxvKjzrnn0J6VYAE51xtnHrBV5m/6R8GMIYj7aChI4gj
 fGTZPgxp9x6acnCl7IVK28uz48DDhAd/x1wTtoQCQgG5V/qzoKmNC4/QfvgBzdSpjs1G
 KrBw==
X-Gm-Message-State: APuU4Z93z6SDGPDxThyDLPilHZWpWMEFevDQCxtyF43zMa5B1/6+0lWK
 x+AbofYdI52mxI1hRSPWCBfu/KYR9L10fwj8YTnD4Uv4FzfhhTb46qePuBAOpdn4
X-Gm-Gg: AZFdTZekt2q33TsJ/xVd/SuHzbN2FsgXkGHmW0504pM3e2ynWBMyH9kinN23A0F6XRZ
 DY3QP8kV/YPhl+iOnXndFCHXvoNmW1Md1SF7rBOtoBuUi7LZYy5nV4TkQiIus+tBXCWbjvF/SEy
 qX8a2o7+Qr9Vmi9u+LNwc8DQpIuIDcS3J5sHoBWl9iQ5gyJmiwcTJpbjIM65TXXdi2y99OPzIqu
 10PGXzKWpM2mNQuNFk0Ad5OWaAylAIAq0j/B0hm6MFlilfGt8agaYyCag9a3D4uA+LK8NjPyTqh
 7BYK8UNgfKwMeWRYnOvMXyQ247rUFJIrE6TGCHReQv6e6BIzIPTRY29IGaF4g+UeK+2XlFaENQ3
 hltE8RGDsp+b8A0u5XdhemtKLg/QC/97DMDrqHRNoCOvnwXPRXnZ5yLKQflhFbHJfetgwP0pHLM
 M0W8gDc6xvHVeplM0SquQFwmRBX/OhVIPlvy9QIqdSb6H64jBel7J3F+ROBI9yh6lzWkpdtjdes
 a5BNuSDZgCJj+DvpJ4lIms139vXeqxoDDCYuy9kWFIbtOdhXaSYhRB4MupduLx7fNcgUxR0H2Qd
 l3tf/xK7daC8kqpoSWj6qWKo7/UvH+V0wQHvhxLDd8Tbm4Gr7+r5+sTDC4Y1Ju1/3oGRCazNtFO
 9GuATCIpeJAKDig==
X-Received: by 2002:a05:600c:8519:b0:4bc:1a45:73ed with SMTP id
 5b1f17b1804b1-4bc27a543f3mr83184605e9.35.1797022440091; 
 Fri, 11 Dec 2026 12:54:00 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a80:c30b:be01:202f:cfcd:77b:ec6c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm105487125e9.1.2026.12.11.12.53.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 12:53:59 -0800 (PST)
From: Yoandy Isse <yoandysse@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: razvan.cremenescu@gmail.com
Subject: [PATCH wireguard-apple v2 4/7] App: es: complete and fix the Spanish
 translation
Date: Fri, 11 Dec 2026 21:53:48 +0100
Message-ID: <20261211205351.37143-5-yoandysse@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211205351.37143-1-yoandysse@gmail.com>
References: <20261211205351.37143-1-yoandysse@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:04:38 +0000
X-BeenThere: wireguard@lists.zx2c4.com
X-Mailman-Version: 2.1.30rc1
Precedence: list
List-Id: Development discussion of WireGuard <wireguard.lists.zx2c4.com>
List-Archive: <http://lists.zx2c4.com/pipermail/wireguard/>
List-Post: <mailto:wireguard@lists.zx2c4.com>
List-Help: <mailto:wireguard-request@lists.zx2c4.com?subject=help>
List-Subscribe: <https://lists.zx2c4.com/mailman/listinfo/wireguard>,
 <mailto:wireguard-request@lists.zx2c4.com?subject=subscribe>
Sender: "WireGuard" <wireguard-bounces@lists.zx2c4.com>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Spanish strings were missing 26 keys, which showed up in the UI as
raw keys (e.g. "macFieldKey (Interfaz)"), and 36 more were still in
English, mostly menu items and error alerts.

Translate all of them, and fix "macToggleStatusButtonActivate", which
was translated as the adjective "Activo" ("Active") instead of the verb
"Activar" ("Activate"), so an inactive tunnel's button read "Active".

Every key in Base.lproj now has a Spanish translation.

Signed-off-by: Yoandy Isse <yoandysse@gmail.com>
---
 .../WireGuardApp/es.lproj/Localizable.strings | 102 +++++++++++-------
 1 file changed, 65 insertions(+), 37 deletions(-)

diff --git a/Sources/WireGuardApp/es.lproj/Localizable.strings b/Sources/WireGuardApp/es.lproj/Localizable.strings
index a4ba300..d47ef71 100644
--- a/Sources/WireGuardApp/es.lproj/Localizable.strings
+++ b/Sources/WireGuardApp/es.lproj/Localizable.strings
@@ -2,7 +2,6 @@
 // Copyright © 2018-2023 WireGuard LLC. All Rights Reserved.
 // Generic alert action names
 
-
 "actionOK" = "Aceptar";
 "actionCancel" = "Cancelar";
 "actionSave" = "Guardar";
@@ -55,7 +54,7 @@
 "tunnelStatusRestarting" = "Reiniciando";
 "tunnelStatusWaiting" = "Esperando";
 
-"macToggleStatusButtonActivate" = "Activo";
+"macToggleStatusButtonActivate" = "Activar";
 "macToggleStatusButtonActivating" = "Activando…";
 "macToggleStatusButtonDeactivate" = "Desactivar";
 "macToggleStatusButtonDeactivating" = "Desactivando…";
@@ -356,39 +355,68 @@
 // Donation
 
 "donateLink" = "♥ Donar al Proyecto WireGuard";
-"macAlertNoInterface" = "Configuration must have an ‘Interface’ section.";
-"macConfirmAndQuitAlertInfo" = "If you close the tunnels manager, WireGuard will continue to be available from the menu bar icon.";
-"macUnusableTunnelInfo" = "In case this tunnel was created by another user, only that user can view, edit, or activate this tunnel.";
-"alertTunnelActivationErrorTunnelIsNotInactiveMessage" = "The tunnel is already active or in the process of being activated";
-"alertTunnelActivationSetNetworkSettingsMessage" = "Unable to apply network settings to tunnel object.";
-"macMenuExportTunnels" = "Export Tunnels to Zip…";
-"alertCantOpenInputConfFileTitle" = "Unable to import from file";
-"macConfirmAndQuitAlertMessage" = "Do you want to close the tunnels manager or quit WireGuard entirely?";
-"macAlertInfoUnrecognizedInterfaceKey" = "Valid keys are: ‘PrivateKey’, ‘ListenPort’, ‘Address’, ‘DNS’ and ‘MTU’.";
-"alertTunnelNameEmptyMessage" = "Cannot create tunnel with an empty name";
-"alertTunnelNameEmptyTitle" = "No name provided";
-"macMenuAddEmptyTunnel" = "Add Empty Tunnel…";
-"macViewPrivateData" = "view tunnel private keys";
-"alertTunnelActivationErrorTunnelIsNotInactiveTitle" = "Activation in progress";
-"macAppExitingWithActiveTunnelInfo" = "The tunnel will remain active after exiting. You may disable it by reopening this application or through the Network panel in System Preferences.";
-"macMenuHideOtherApps" = "Hide Others";
-"macAlertPrivateKeyInvalid" = "Private key is invalid.";
-"macMenuNetworksNone" = "Networks: None";
-"alertSystemErrorMessageTunnelConfigurationReadWriteFailed" = "Reading or writing the configuration failed.";
-"macAppExitingWithActiveTunnelMessage" = "WireGuard is exiting with an active tunnel";
-"alertSystemErrorMessageTunnelConfigurationStale" = "The configuration is stale.";
-"alertTunnelDNSFailureMessage" = "One or more endpoint domains could not be resolved.";
-"alertSystemErrorOnListingTunnelsTitle" = "Unable to list tunnels";
-"macAlertMultipleInterfaces" = "Configuration must have only one ‘Interface’ section.";
+"macAlertNoInterface" = "La configuración debe tener una sección ‘Interface’.";
+"macConfirmAndQuitAlertInfo" = "Si cierras el gestor de túneles, WireGuard seguirá disponible desde el icono de la barra de menús.";
+"macUnusableTunnelInfo" = "Si este túnel lo creó otro usuario, solo ese usuario puede verlo, editarlo o activarlo.";
+"alertTunnelActivationErrorTunnelIsNotInactiveMessage" = "El túnel ya está activo o se está activando";
+"alertTunnelActivationSetNetworkSettingsMessage" = "No se pudo aplicar la configuración de red al túnel.";
+"macMenuExportTunnels" = "Exportar túneles a ZIP…";
+"alertCantOpenInputConfFileTitle" = "No se puede importar desde el archivo";
+"macConfirmAndQuitAlertMessage" = "¿Quieres cerrar el gestor de túneles o salir completamente de WireGuard?";
+"macAlertInfoUnrecognizedInterfaceKey" = "Las claves válidas son: ‘PrivateKey’, ‘ListenPort’, ‘Address’, ‘DNS’ y ‘MTU’.";
+"alertTunnelNameEmptyMessage" = "No se puede crear un túnel sin nombre";
+"alertTunnelNameEmptyTitle" = "No se ha indicado un nombre";
+"macMenuAddEmptyTunnel" = "Añadir túnel vacío…";
+"macViewPrivateData" = "ver las claves privadas de los túneles";
+"alertTunnelActivationErrorTunnelIsNotInactiveTitle" = "Activación en curso";
+"macAppExitingWithActiveTunnelInfo" = "El túnel seguirá activo después de salir. Puedes desactivarlo abriendo de nuevo esta aplicación o desde el panel Red de Ajustes del Sistema.";
+"macMenuHideOtherApps" = "Ocultar otros";
+"macAlertPrivateKeyInvalid" = "La clave privada no es válida.";
+"macMenuNetworksNone" = "Redes: ninguna";
+"alertSystemErrorMessageTunnelConfigurationReadWriteFailed" = "Error al leer o escribir la configuración.";
+"macAppExitingWithActiveTunnelMessage" = "WireGuard se está cerrando con un túnel activo";
+"alertSystemErrorMessageTunnelConfigurationStale" = "La configuración está desactualizada.";
+"alertTunnelDNSFailureMessage" = "No se pudieron resolver uno o más dominios de punto final.";
+"alertSystemErrorOnListingTunnelsTitle" = "No se pueden listar los túneles";
+"macAlertMultipleInterfaces" = "La configuración solo puede tener una sección ‘Interface’.";
 "macMenuZoom" = "Zoom";
-"macExportPrivateData" = "export tunnel private keys";
-"alertTunnelAlreadyExistsWithThatNameTitle" = "Name already exists";
-"iosViewPrivateData" = "Authenticate to view tunnel private keys.";
-"macTunnelsMenuTitle" = "Tunnels";
-"alertTunnelAlreadyExistsWithThatNameMessage" = "A tunnel with that name already exists";
-"iosExportPrivateData" = "Authenticate to export tunnel private keys.";
-"alertTunnelActivationBackendFailureMessage" = "Unable to turn on Go backend library.";
-"settingsVersionKeyWireGuardGoBackend" = "WireGuard Go Backend";
-"alertNoTunnelsInImportedZipArchiveMessage" = "No .conf tunnel files were found inside the zip archive.";
-"alertTunnelActivationFileDescriptorFailureMessage" = "Unable to determine TUN device file descriptor.";
-"macAlertNameIsEmpty" = "Name is required";
+"macExportPrivateData" = "exportar las claves privadas de los túneles";
+"alertTunnelAlreadyExistsWithThatNameTitle" = "El nombre ya existe";
+"iosViewPrivateData" = "Autentícate para ver las claves privadas de los túneles.";
+"macTunnelsMenuTitle" = "Túneles";
+"alertTunnelAlreadyExistsWithThatNameMessage" = "Ya existe un túnel con ese nombre";
+"iosExportPrivateData" = "Autentícate para exportar las claves privadas de los túneles.";
+"alertTunnelActivationBackendFailureMessage" = "No se pudo iniciar la biblioteca del backend Go.";
+"settingsVersionKeyWireGuardGoBackend" = "Backend Go de WireGuard";
+"alertNoTunnelsInImportedZipArchiveMessage" = "No se encontraron archivos de túnel .conf dentro del archivo zip.";
+"alertTunnelActivationFileDescriptorFailureMessage" = "No se pudo determinar el descriptor de archivo del dispositivo TUN.";
+"macAlertNameIsEmpty" = "El nombre es obligatorio";
+
+// Missing translations
+
+"tunnelListCaptionOnDemand" = "Bajo demanda";
+"tunnelStatusAddendumOnDemand" = " (bajo demanda)";
+"tunnelStatusOnDemandDisabled" = "Bajo demanda desactivado";
+"tunnelStatusAddendumOnDemandEnabled" = ", bajo demanda activado";
+"tunnelStatusAddendumOnDemandDisabled" = ", bajo demanda desactivado";
+"macToggleStatusButtonEnableOnDemand" = "Activar bajo demanda";
+"macToggleStatusButtonDisableOnDemand" = "Desactivar bajo demanda";
+"macToggleStatusButtonDisableOnDemandDeactivate" = "Desactivar bajo demanda y desactivar";
+"tunnelOnDemandSSIDTextFieldPlaceholder" = "SSID";
+"alertCantOpenInputConfFileMessage (%@)" = "No se ha podido leer el archivo ‘%@’.";
+"macMenuNetworks (%@)" = "Redes: %@";
+"macFieldKey (%@)" = "%@:";
+"macAlertDuplicateName (%@)" = "Ya existe otro túnel con el nombre ‘%@’.";
+"macAlertInvalidLine (%@)" = "Línea no válida: ‘%@’.";
+"macAlertListenPortInvalid (%@)" = "El puerto de escucha ‘%@’ no es válido.";
+"macAlertAddressInvalid (%@)" = "La dirección ‘%@’ no es válida.";
+"macAlertMTUInvalid (%@)" = "La MTU ‘%@’ no es válida.";
+"macAlertUnrecognizedInterfaceKey (%@)" = "La interfaz contiene la clave no reconocida ‘%@’";
+"macAlertAllowedIPInvalid (%@)" = "La IP permitida ‘%@’ no es válida";
+"macAlertUnrecognizedPeerKey (%@)" = "El par contiene la clave no reconocida ‘%@’";
+"macAlertMultipleEntriesForKey (%@)" = "Solo debe haber una entrada por sección para la clave ‘%@’";
+"macAppVersion (%@)" = "Versión de la app: %@";
+"macGoBackendVersion (%@)" = "Versión del backend Go: %@";
+"macConfirmAndQuitInfoWithActiveTunnel (%@)" = "Si cierras el gestor de túneles, WireGuard seguirá disponible desde el icono de la barra de menús.\n\nTen en cuenta que si sales completamente de WireGuard, el túnel activo ('%@') seguirá activo hasta que lo desactives desde esta aplicación o desde el panel Red de Ajustes del Sistema.";
+"macAppStoreUpdatingAlertInfoWithOnDemand (%@)" = "Desactiva el modo bajo demanda del túnel ‘%@’, desactívalo y continúa con la actualización en la App Store.";
+"macAppStoreUpdatingAlertInfoWithoutOnDemand (%@)" = "Desactiva el túnel ‘%@’ y continúa con la actualización en la App Store.";
-- 
2.54.0 (Apple Git-157)

