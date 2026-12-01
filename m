Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124181;
	b=WDCrhfJy9xesHa+2KQDs1Fj4AEg5vuDOfXfO+0xx1U/DAgJUA6kFQkp6VuqoHeB9Jpac
	 6IBsaSPM7uQt23t8dGslCvDFEEmlDMLhj/SKl/TQW1Ge7HEpDQ2VwfOaJ4QA5fnbGFHYe
	 z4KEPCCcs2uFYjjYb8OdtvbjR8fTBU8p7H40Wxn8Ie2HJRrR54IVJZZxtb3qR0yF76IOX
	 4qL4I28jYTHV/LNrRuqFeWoiGBF5DoIRbBn8ZnMN9ztfYRXvnW9IP0pTtLSszW/cKo7Jp
	 TkQxnxIGZ4hC0Vehowuf2HSt6X8t4xUBLt2VKVQod7nBkkBzlphIg+TUP6UIPO3sqPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124181;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-NV-OnPremToCloud:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1Nt1frhWbmFma9GvuOu5vADlfTwuT4OdSepG4fnMM7U=;
	b=Cq3kr9y3PUuENjpJdqm5OrHcAC/842r5AmbuExHGn9uTp5fjUiUcz7lCVstkps1EJf6p
	 dG/1vErd/gDnGX4Ezwavqdhqw0rzhsPP/i+IvGIxi0vW+ZZMjg2dqiOnFzbSTEXsAgIJz
	 rQYMTzcymG6w4SY6IaF3r5lEri648NdUZ1t4GCSsjomsrmR6OqXEM9elgoIAaENfa8fFM
	 ezF3EiVvZnW02ruEBxZx4NX6zpWKJw0X9rj6mPJUX6LuvaJ9jPRgFONzhJpXQjFQbiojd
	 C5XEkuW37mZr3EozcgwMiRsroPUNQHdlXQua6o/l8VsSh3OCBVNpmTXhp4aFKFV39eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mU2sVU47;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013067.outbound.protection.outlook.com [40.107.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962B6606A329;
	Tue,  1 Dec 2026 11:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mU2sVU47
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=THf00XcuK8wjKslXyzwkl3EQoI9mQhsV/ol/hOdJo8wpNughr9D0sgojunLs8zzo+LrG1D2qPVLzUV+LMPh0xGvpVIGSPaeKWWL9HIQX8wuOX5obDATt9kP4zW698//XfZtVqJwKY/vtdN756xcFXp5ECvZd4fkjAk36Jt5p/sywDtjpEnV11ANDwTEdQ5l7lph/j1bMveTXEWofs16bCveUf4MCJThnNzGzqMcEvhe4DMPJRbSNSE4pTiVyybSf9xiZmU99hcu0kpG6mHkQg0Dpsz5HEgLJqsPSRevMCJ9/Yxh6bb0Z45A0EGhImWUv+xxjB+SW0TD43tzrmvukkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Nt1frhWbmFma9GvuOu5vADlfTwuT4OdSepG4fnMM7U=;
 b=nUR8m6Te0cth1O7RYzQiAsqg863OEfydZoFQ1xcbNUJ/NK04zec9lFWajsPIwlvIbq/xO8VE05IsTlUcPDVO3wtooysc7SHGPza8fVHfoXXgZTShSIxQ4YRssD6u7s+aVy4xkBwm/EdGBNjBmC4ZuNK2r3NSwyTbi9JzxqCgCFijd0Fh4DgO1QoBwk/GPy0LY0doxCoiIR/tJhc4GUrUnxK9XWSwPKqI/JAkqm1TcrXx4+s6FSBSpKvYcbRzzsXDIPqNV+TjzdMhV6ocMoYDluKcg5KC25ARjqoBAvmTkeXVJhoB1HsmmUGjZ88htdI9Udln/aDNI/KyflKQ1v25WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Nt1frhWbmFma9GvuOu5vADlfTwuT4OdSepG4fnMM7U=;
 b=mU2sVU47BA7+LDEFIqrdWIVahemd3AeSzzq67nSS/2K1muVKKAAIAxLLpKNkZSTcqC3rFnul7/soJiL4kRf2EY4obZqBgNXZx8w5r4FbfDiBVnO4YHHufWQUVUBNIuicJ2FC0yxX6P3divAcA0I/I2VsuE5p/cnTWA+3BX4dUdQRfROhCjpYjg8C18IooQzdsYqgrqtHUEsDKY68ZWWynjNBmlc4Kl8ERzgygEHMWme0slk40vnZUL7/6ATgCV91YU64PMDnPeawZCZ407ksWQzA5ZF45VFABhicw0dKDd9zCGBaltxAm2hqMQdAWNl2pMIari7bCeFnCRgR+/TCDQ==
Received: from CY5PR22CA0082.namprd22.prod.outlook.com (2603:10b6:930:80::27)
 by IA1PR12MB8407.namprd12.prod.outlook.com (2603:10b6:208:3d9::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 11:22:56 +0000
Received: from CY5PEPF00000E76.namprd02.prod.outlook.com
 (2603:10b6:930:80:cafe::32) by CY5PR22CA0082.outlook.office365.com
 (2603:10b6:930:80::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 11:22:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CY5PEPF00000E76.mail.protection.outlook.com (10.167.247.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 11:22:55 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 03:22:40 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:22:40 -0800
Received: from [127.0.1.1] (10.127.8.13) by mail.nvidia.com (10.126.190.181)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Tue, 1 Dec
 2026 03:22:35 -0800
From: Kartik Rajput <kkartik@nvidia.com>
Date: Tue, 1 Dec 2026 16:52:10 +0530
Subject: [PATCH v3 3/4] scsi: ufs: hisi: Use VS_DEBUGSAVECONFIGTIME instead
 of a literal address
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-tegra264-ufs-v3-3-1d04d40388a4@nvidia.com>
References: <20261201-tegra264-ufs-v3-0-1d04d40388a4@nvidia.com>
In-Reply-To: <20261201-tegra264-ufs-v3-0-1d04d40388a4@nvidia.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche
	<bvanassche@acm.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Thierry Reding
	<thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, "James
 E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Bean Huo
	<beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>
CC: Thierry Reding <treding@nvidia.com>, =?utf-8?q?Uwe_Kleine-K=C3=B6nig?=
	<u.kleine-koenig@baylibre.com>, <linux-scsi@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-tegra@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Kartik Rajput <kkartik@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124137; l=1550;
 i=kkartik@nvidia.com; s=20260909; h=from:subject:message-id;
 bh=scj/2cVRUbwdCru0rcnG/AI6+Xr25FBYHnr1fHB0pi4=;
 b=cW1E1JOMLrykXiPP9+jFxm8oj74GKZEclbdlChcd2VEHo1uxbb1z5i8p6uG36KoulZb9jP+hd
 x/7+WIyWLkVDSU1Ad2GuxAHkZNFBJYFf/yjkqJ/TgHiZv3deg2wr+d6
X-Developer-Key: i=kkartik@nvidia.com; a=ed25519;
 pk=V+1YkJqxCruxUVxLXtAG3f5k8O5skT0X4/QIB75KZ64=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E76:EE_|IA1PR12MB8407:EE_
X-MS-Office365-Filtering-Correlation-Id: be609db7-75b5-4fac-d351-08df4f9d728d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|7416014|82310400026|376014|921020|56012099006|10067099003|261021121427099003|261102123227099003|261022075727099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	UP7j/gqLurY1A7u7Tl9xSveTp6L/juEMWG6SX6dMtQ0f+Hc2WJDtTZPHfY+D7u4fYSxTBdthn2pWJPVV/zHbeRQb9RLLLV3QWZa9fTuiFVwPX9R7/mNMzhpSqNiwHPCaFu9rberFcu2uRg/qMcByPcWoYqRKLmlFCKKtg3a/YY/sfKPiJKeA5Aku6sT6Nykp1/zKMgo8QjeFfpHVd2TsS+LWTXpvsbE7f4QBvMbGxJhtEq/0AhNIlAqlG8xwNBQd17kzOig006qz44qB+1bCXjMCDFQVsMxOCHjmhGCAEiigHpOKMPJUl+Ex8kAuvOcM2/jbumoprUFUpuBCfn6KN8J6gB98Yt0wLCGr1+YcST8TPORneg6anOB55sJLy79f35lYVzIjbJyHAKiF2b6DM+e3nxMqm2waUMEDtjJUygImLLiOM65+qKa4260jgzW/dOUhN0GmwYDuZZQhPpeoozMpvbN1AB/a3/21kZqXA5O4BG4YXcXAARRrGPOkbLjpdgL1pXWyyErASXKLdHx/t1CMlQt8jgKra4U9dzdLm5xwDs4iO+lRtNHWTbOQHDtslNKJre1mVOTULgL/myKAsqm621sw/BNOrOyHQIS2S4LykDbphJdNQIgjQbrg8E4Ny+F+/osXuSF6i6K6i/OWwv1i9pjgrIX8smCjw6OXzj4g3V+IkKiKLnfLQYA0xsUUYXP47zj/xo5CC/1f8fTTCVHZmTP68FuFOohhP7l6Mml6oF5Jn20eoYYF+C53Ad3k
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(7416014)(82310400026)(376014)(921020)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261022075727099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fcUmUvSEWsSp/aqkZCRo4BsOQsXGGowu49U8qkU3SzIQPeMC+zQ+IgAElAL+Ikn16ImPDQDh7ysgm8coxNdboYaa8Fi7nGjrI5SozhJmmm+pVWmIfjPC+GXKf53Lwv3H7Eyjs4pHTyguCSCQ3TahvL55vngdWXQsMNQ6SU53wjnb7f+INILxKWOhmcSBNlm1a+nx0IrVAWBfvsGMSKRKN784zgQ1wTxi9403YR3Dcck8ewgG4eTsuHP2TxUAwOM04j8B4Iar3hoGwtlgGG3P6Lu2Av4i2J3my7vfSr1lt4GtypsAKxWqheMqX+zTGGme+qt/3Xa4ScYdpUgNSr3me1QnrdTWMdcwxRMyMU5545s4TxMsGXg631jwg332S/OpLl3gzU5aVjyg1O0wY3MXCsKkm9SbHd4U60oX2PjK5tpqSOFVrLpBpZv2ubK4X2Dr
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:22:55.8922
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be609db7-75b5-4fac-d351-08df4f9d728d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E76.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8407

ufs-hisi writes the VS_DebugSaveConfigTime UIC attribute twice by its
literal address, with a comment naming it each time. The attribute now
has a name in the shared UniPro header, so use it and drop the comments
and the redundant (u32) cast.

No functional change.

Signed-off-by: Kartik Rajput <kkartik@nvidia.com>
---
 drivers/ufs/host/ufs-hisi.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index 73eef0e0d278..b1b30d2bb6c3 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -318,8 +318,7 @@ static void ufs_hisi_pwr_change_pre_change(struct ufs_hba *hba)
 		 * Boston platform need to set SaveConfigTime to 0x13,
 		 * and change sync length to maximum value
 		 */
-		/* VS_DebugSaveConfigTime */
-		ufshcd_dme_set(hba, UIC_ARG_MIB((u32)0xD0A0), 0x13);
+		ufshcd_dme_set(hba, UIC_ARG_MIB(VS_DEBUGSAVECONFIGTIME), 0x13);
 		/* g1 sync length */
 		ufshcd_dme_set(hba, UIC_ARG_MIB((u32)0x1552), 0x4f);
 		/* g2 sync length */
@@ -335,8 +334,7 @@ static void ufs_hisi_pwr_change_pre_change(struct ufs_hba *hba)
 
 	if (hba->dev_quirks & UFS_DEVICE_QUIRK_HOST_VS_DEBUGSAVECONFIGTIME) {
 		pr_info("ufs flash device must set VS_DebugSaveConfigTime 0x10\n");
-		/* VS_DebugSaveConfigTime */
-		ufshcd_dme_set(hba, UIC_ARG_MIB(0xD0A0), 0x10);
+		ufshcd_dme_set(hba, UIC_ARG_MIB(VS_DEBUGSAVECONFIGTIME), 0x10);
 		/* sync length */
 		ufshcd_dme_set(hba, UIC_ARG_MIB(0x1556), 0x48);
 	}

-- 
2.43.0

