Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124162;
	b=z7+4AWmKPFOPUgE6+bWtH3PGcOp7X1pgc5UoUfgFXbaEfQHMyXMRpKaJ5ncTTNJKhBJ6
	 47CGSBySE39LDXhbvdG32oOR+1+hIjzpaZ3CoFp40D74qpvdO8JCJSY5PqZXFRObLerCI
	 MdifCeNbbWQFrCJ4YiACD7egRlCRVfg8VY4tjmt/IwIzusWUfNQ9i8JuiK/TtGlLmt+zD
	 F3ANzHQK1mjmS1FkhxewXp2yhHdJp8VZpNC+/sbI0XOoK0DrKDjfrFCSmNhxqMChpdVs8
	 InSk1TGkGnKrXysq9vD5QMDBXtQ4BHgt01SxKBVTpGlMAbsyVq+v0ctciIaFdv2K4Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124162;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:X-NV-OnPremToCloud:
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
	bh=EbrgZTXB4syuL2klKd2S+ZPBLcHCAtsixkX7ByZXEo4=;
	b=W7Y23XjMMUvk2woFCxxn2FjdyPxH78qUNcmn4s5gOAJ5kZ+p00PDz+pfDQZKFh1NTjwC
	 R0qEh4zV+49M/oBWsbVT19xW9yRZj1jXWSbtPIdgMfqqjag/F9t+j1rMg15QDG3NpKAjO
	 gq8VeomaN++BtmeK2neQSUhCgivBzXmO7D0cWp5XE5f/B+kjJRTBkX39XYcubUepJzFZT
	 Mt1awV2xcqaPY/XQsTyvv31QVGBYkjaPZCWZsN1I9wUKJ8bUNnSonSQQD9MUKPwrHSisJ
	 nxcM9NngpA5/52bZs9rF0jCku1QicJWKi5gcCJDkbxvOvIk9+Wd6BrVDm+EYB87nnDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gCkxIuKy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.23
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011023.outbound.protection.outlook.com [52.101.52.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4D7606A31A;
	Tue,  1 Dec 2026 11:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gCkxIuKy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p6Opfnw9lEQxXsj+NfiaHD482Cr6WFiTU9r66h3hmRn9kpkTaBqC2tmcb4vaa0MtCRvPGBmkB+m3Eda9l9zzAnBLa7I/bLV8hEoSwzJ1x6szb0xArrHPfzEmA1IZDk89o8ojfN7uaArDr+atg9eZa3J6s6SfZjnczI3PINIh/bP0PBgAzFJlsTqUT4FRvc8pmhRxCdu1NNjHHkMtS9waGh/+P328lwhDkYb5p/GA04phGR24kx7QxURT7rm/siV6PsaudwS5h7oGobGdWfwDwogbNAgvUENH9Ivw4sHJfHuxGepfk0vdHDwV17OEryL59h8B1+GP5DBFVYKRt55f5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EbrgZTXB4syuL2klKd2S+ZPBLcHCAtsixkX7ByZXEo4=;
 b=TJZP02WUDPDj2qM2/lFgC5q4iUbGb7q5TlicGOOUCQiPbwfzw1saNfYEK7Oc+x+7lV7SzQTS4Z8FTHK1G2O4ossRJmMyD5M6WcmwikxHP0wgAslCulr4zJv7kunBbMwozxxkScSEgQkxX0Lh6w5jev3qcbeNG48MyoQgHUVZDmQ6uM8viMOf6kjGj5+GMvS2pz1ryRBCDcDJ4dHXuHMsZ/AZZEbRCKqkxzuZx3/XuYafdo771Qqd2wXC/KCimeRcJkaRKOerLuydRexSbh3HxIXhquJk0+WtbsRekfO0lJPME9lpi7TTJQEz/pRlBje0H2Z1b/BGHUhhXub6ANRqbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EbrgZTXB4syuL2klKd2S+ZPBLcHCAtsixkX7ByZXEo4=;
 b=gCkxIuKyR8f87K+0iU7nYYTjdho/dpoxBAxldxKZSpvBhZwmpGElE1JZnVJJMFhTsb6OSFhw9LjL0f6b74ufehFiV/jEsl+Ma3Kc4/hD+KCpXkS9HYr6cdiOD05wAMUZpXRHiBxh5n6Mdvbi2GnBI7eDlm3tRvUZy+QHRyfUGMoXVGeYFOD62RBSkCShCWvL1nHDXAhTvP8KYlZjAnbTQpAhOCuOPra3KNvvz8DdAxC8MtZ/6tGw7doEN7IRy1HTCPnzQH67SzuCSIZIwcW1JuPd6ALNclkyVm4VIg+oj+gOB9UDGTEZ4ZumZizgFABpMxxaXDzgHUKRPCI7FmvNZQ==
Received: from CY5PR22CA0074.namprd22.prod.outlook.com (2603:10b6:930:80::22)
 by PH7PR12MB9253.namprd12.prod.outlook.com (2603:10b6:510:30d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 11:22:36 +0000
Received: from CY5PEPF00000E76.namprd02.prod.outlook.com
 (2603:10b6:930:80:cafe::3) by CY5PR22CA0074.outlook.office365.com
 (2603:10b6:930:80::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 11:22:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CY5PEPF00000E76.mail.protection.outlook.com (10.167.247.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 11:22:35 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 03:22:23 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:22:23 -0800
Received: from [127.0.1.1] (10.127.8.13) by mail.nvidia.com (10.126.190.181)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Tue, 1 Dec
 2026 03:22:18 -0800
From: Kartik Rajput <kkartik@nvidia.com>
Subject: [PATCH v3 0/4] Add UFS host controller support for NVIDIA Tegra264
Date: Tue, 1 Dec 2026 16:52:07 +0530
Message-ID: <20261201-tegra264-ufs-v3-0-1d04d40388a4@nvidia.com>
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
X-B4-Tracking: v=1; b=H4sIAN+tDmsC/12OywrCMBBFf0VmbSRMX8SV/yFdpMm0HcFWkzQop
 f9uWguCyzPce8/M4MkxeTgfZnAU2fM4JMiOBzC9HjoSbBMDSiylkkoE6pzGMhdT64VCslYXlak
 KDanycNTya5u71l/2U3MjE9aNPeHoOSVP+MV69mF07+2JiOt19+GfL6KQopV5WTXKFDKjyxDZs
 j6Z8Q71siwf4T2sOdAAAAA=
X-Change-ID: 20260909-tegra264-ufs-92edda57c75a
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
	<linux-kernel@vger.kernel.org>, Kartik Rajput <kkartik@nvidia.com>,
	"Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124137; l=2758;
 i=kkartik@nvidia.com; s=20260909; h=from:subject:message-id;
 bh=G+rjrCemTuyRIEJQzru9h8lpri5IMDpK7JVKlGK+R0k=;
 b=nlGO7ywUjdt2hhKZz8t30w+w8xTrAftiOAjQN3caFUxVmjH7IZJoPDiJfF0EJWrnqJZV4RZV1
 KnqOvnRGxEtBlMNTL8XKz7yK6L+qujGwSbLcZ0tk+npUB/sqFzuSODe
X-Developer-Key: i=kkartik@nvidia.com; a=ed25519;
 pk=V+1YkJqxCruxUVxLXtAG3f5k8O5skT0X4/QIB75KZ64=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E76:EE_|PH7PR12MB9253:EE_
X-MS-Office365-Filtering-Correlation-Id: aa7b4950-acc3-44e5-30c1-08df4f9d6685
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|7416014|23010399003|6133799003|18002099003|11006099006|921020|56012099006|10067099003|11063799006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	9iQPTWXh0lew5lCn8+fO+GNEwIfqCKy1oDlSVEWUP0PFqewtLBaRD98N6oBV8VJzyEGO+hz4FpiYHj9m92wNmGUZB6bAV6Lj8RgVuZUJ3QUSx5tX55+gd84zxOtzbcIgI/gR/wkmkUhK9vo+3PyQxtyg38rmroGriINv1kUisuxJFcg3SG+9MHW0mlb/exKqYelS4b86S64AE3sJPOZdcrcFSidiBwOZ2NaBwqMOrdz9CttCV1zCyzM9bhh6Pfcq6soFN9sIGlNG79v/LGiNFWfjj7qkLO0OBGMWBuo2EIbiQThf9FPpnqjxDmGGzgBkxDqUv3sDfOdGG0sWL3vv9GIS9E9sega2TaLpmahXNzajU9COtPVr8Dw4AtWOzql49dBbI2OQgz2AEQxCvtCIM/1nU8K/G+A+6iITH/+/OSoiGVXZ9T7NgAs5vjHR8sFadw2Xhbhi1zUnecJSiCz1diU5C7HD2PpNG3QLgWGuFKoPYBmEjuidvyI4abNDl2bmjjaddugFxBrO6oEXCFs8zNWcIje5iiHScFgE9gr3AmeY86/Hp+mDQsKzq704JN7dQb5MsoPsu3NsieSKO/JOd/Gltn5PsxA/XKvGdwgoYOMYM2UFxzF4jq6oQLn8w+zm5Ta79VSQqncxSNNxnFMSOpQOzaJ6666ejCH9LgUlDIiLgdaTnXxtkXssEan86oEW4NZiYPIjxfUMTR5VWvXMC8Ewyz62R7qNXVuVBV/DVNnxsMZlrOGD0KqwPTso8RgA
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(7416014)(23010399003)(6133799003)(18002099003)(11006099006)(921020)(56012099006)(10067099003)(11063799006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CMFbTfXEppvMEePn7p+b2JPG7my27/trtVlTk8jvmHdUzPrIcpTdckI0qzBIjYQDt+/iVWGTi8CVLisKrI+p4NU8z+f5tSpUXm6gB8rBWMMo6E7VD0P3k5lK0nSGYOlNCroPLGlq837VT1DadcqKriyP6T4NliORkVmDA98x7mOJeQHml38o9iwO0IGcCOVLAC+JwA7nt6iS+ODUWt2Bi9H7wJhFPpA4+9NodVQSEULfPBK8GCkylOs4xVgqROCRkAhyfzQhHSvIOHrwz8gOF0flqsBzHVfWGJxV+vYYMKujJJvb4SHd6cmZJkKSqgvSYwxsaCUhk0aiHS1CLcWMOrpV9fRTRJaofz7zHpzy/ZiA2RPn7XgUozWyFCSd2Z9JKvs1hnGHvamGd7QuYYrI2bqeLh6oq6+ny1IewtLQDDqHlRf8W1EAWeVdD9foa3Ax
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:22:35.7003
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa7b4950-acc3-44e5-30c1-08df4f9d6685
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E76.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9253

Add UFS host controller support for NVIDIA Tegra264 SoCs. The controller
supports UFS 3.1 up to HS-G4B on two data lanes.

Changes in v3:
- Rework the Kconfig entry:
  - Depend on ARCH_TEGRA instead of ARCH_TEGRA_264_SOC.
  - Limit the driver to 64-bit architectures, not just compile testing,
    because ARCH_TEGRA also covers 32-bit SoCs and the high-speed link
    clock rate exceeds the range of unsigned long on 32-bit systems.
  - Select GENERIC_PHY instead of PHY_TEGRA_MPHY, and drop the claimed
    dependency on the M-PHY series: the driver only uses the generic
    PHY API.
  - Drop the Tegra264 references from the prompt and help text.
- Drop the Tegra264 reference from the driver header.
- Use ufshcd_is_hs_mode() instead of checking hs_rate to decide when to
  program the high-speed link clock rate.
- Widen the DMA mask from 32 to 39 bits.
- Read back the auxiliary device-control register before the delays
  that follow writes to it.
- Use the kernel multi-line comment style, and "hibern8" instead of
  "H8".
- Link to v2: https://lore.kernel.org/r/20260929-tegra264-ufs-v2-0-f0467b9c503e@nvidia.com

Changes in v2:
- Rename the UFS functional clock to "core" and the host-consumed UPHY
  PLL clock to "hs" in the binding and driver.
- Use raw M-PHY cell values in the binding example so it can be checked
  independently of the prerequisite series.
- Drop the unnecessary mod_devicetable.h include and clean up the OF
  match table initializers.
- Limit compile testing to 64-bit architectures because the high-speed
  link clock rate exceeds the range of unsigned long on 32-bit systems.
- Tear down the M-PHY lanes in reverse initialization order.
- Link to v1: https://lore.kernel.org/r/20260909-tegra264-ufs-v1-0-e4a9831702a0@nvidia.com

Signed-off-by: Kartik Rajput <kkartik@nvidia.com>
---
Kartik Rajput (4):
      dt-bindings: ufs: Add nvidia,tegra264-ufs
      scsi: ufs: Add UIC DEBUGSAVECONFIGTIME attribute and its field masks
      scsi: ufs: hisi: Use VS_DEBUGSAVECONFIGTIME instead of a literal address
      scsi: ufs: tegra: Add Tegra264 UFS host controller driver

 .../bindings/ufs/nvidia,tegra264-ufs.yaml          | 120 ++++
 drivers/ufs/host/Kconfig                           |  13 +
 drivers/ufs/host/Makefile                          |   1 +
 drivers/ufs/host/ufs-hisi.c                        |   6 +-
 drivers/ufs/host/ufs-tegra.c                       | 696 +++++++++++++++++++++
 include/ufs/unipro.h                               |   6 +
 6 files changed, 838 insertions(+), 4 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20260909-tegra264-ufs-92edda57c75a

Best regards,
--  
Kartik Rajput <kkartik@nvidia.com>

