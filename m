Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124171;
	b=O9RUATI6lmsEJZ4xd0ZJ+K9NtaiOkGBeNIM63svaA2xwg/Mzb36YnpsyHfULcjdCjT7e
	 YbjbuIXbHFKK+rsk701N9Q9pBLeIRCNtHa+bgiZF4JK5y6MLmup3HvdeUV1y/dADaGmG6
	 uAXzem89Eyj5TuHNr/HlX/gizY49BAcrZKwN9xme0mCOd6cX+iIgXjfBsRRMAsJcZn3jN
	 /U3v1YGZzlTHIZqS2hPa4Y/nvBjvxMeSJ6yuY5h72zM7tByO6/VA4oXwNVnvmy9SB2wU6
	 Z1DeO43BLRzpXzM/4zGZ3VGiojGajgD0YzoXpn7DHCiHG7xoGHPGgDrsMKLD6m1lWaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124171;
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
	bh=Ef5ea338dCCBX89SfRNFYLFcdKYAAH+2xFvykDZzgrE=;
	b=VagQk0s+eDj8oILmvy95jW24kgmnnZmuSdXFXBuQNWZ+mivfVEIVIN70QgGAn/3Medws
	 FWxigOnFdm5wxwJ7ePpYmYY0D1RKgozoseYcyii3kaTPMMaMWbmJp3V0SJwL1XiXhWgD9
	 /QJ3R2PSaaydR4s+3ZIQQbIW2OsRdgpNtrbZxm31H2NntKOeBPNVw50HTy9b2IlP1Zbhp
	 kkK+5hQvtj9UzabJ0QOpmUnsfSSMgXzCqlE6hqLyCJ9QmWUGo60ZggX8C2eA2+u19mHLv
	 XJ3SwsoOZcun8D0vpt5KwKEFK+MWWIu74fCNyHHa93WE69upthSn9AQxxMtVve6qEAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sM1vR2p0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.8
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011008.outbound.protection.outlook.com [40.93.194.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888BA606A680;
	Tue,  1 Dec 2026 11:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 888BA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sM1vR2p0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x1ClcSoskhGUDd17ZsbrbuyawdcrOj4h+ppyCtoMfQ/Wc2RodsW7lS/qfGrJvVx37BXjk3RiFBpG2jlNsOcKOJR092n5rFOlMsLw6APnUYfBxRx5LNHG5qbJkE1OX43PQKmDZ1C3umIdAvisB9Y0CxKf/RmUdDVOa63CPNbgRtrDcyXBQO8bs6py1KQvgfa0sj0Nt2GmYLEkw4I8JC9iQBzj0yJnLeOOjey4tVBSufph+X4ewaTcoTxCRO+RLOSx+LwJIwI31Le0rZ9vKmzsk8t34Neh6whjn++1YarR80Z19vN3Dzrj+OdLGsp8ZHB2u7/OlWyGuElywOKl9b0bqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ef5ea338dCCBX89SfRNFYLFcdKYAAH+2xFvykDZzgrE=;
 b=DzrphpYv1Zj1B/7e9Uy7auXLKz+qi4ZKQUZhfQlqEuwiCoNXi3yBzYD0USVXRykQq/Q4BPelvCrba8aGlXZFuBY9BGNGVqjf40keiw8itUpTaPDnI4oclm0qrBDoEP1pkZfSEF75M3GFAvFSaYQcylByRdRW0HiReEz0D0jaWnTfNEBA8rarJZBq0KCK/x+1CUN8/a4QCuNfptq2Av1Z61THJucNyq4cTk6HTOKY3+BmhRAvxnbJ5g+PknDc1druNBztNKBgApaOmyV9/3aWdZvFmpbkwiuRNRv82arNwflVG7hA9AMaODQyBwIr/ZYUFXXrtvfXJgnkaiNOMmwmxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ef5ea338dCCBX89SfRNFYLFcdKYAAH+2xFvykDZzgrE=;
 b=sM1vR2p02MtmWz11wysBY2o55E7Q5JQNJZHKHZQVofQO3+bVcZRF5ZwBbYThfChiFVnRxlOCI1Kukjrq5RjT0heB/Fg3oz+ixFm2N7r1sXHviCVGN8TK7OFzy4Y1JKt0BD/vSVclzIsDVvEa6AcVMdBJiKd/IKVK7L3dvg2C9ND/ZstAkWI6JzdiyHscNw84+Gxl4gTMghS8G0yTN7Xyxeqy50xRHAwGrwdA2He5T5V6qK85pxTKWDadPrzQ2jJAF30lm/efA4bv7+lsm2LkbOsMYbSnYS7GYe8wrjy7JcG/fyChUnj9q4CMpJIh5TVYxVU3/s4Z4hsXPms3NuI/ew==
Received: from CH5PR02CA0015.namprd02.prod.outlook.com (2603:10b6:610:1ed::9)
 by IA0PPF6483BC7EA.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bcf) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 11:22:44 +0000
Received: from CH2PEPF00000143.namprd02.prod.outlook.com
 (2603:10b6:610:1ed:cafe::50) by CH5PR02CA0015.outlook.office365.com
 (2603:10b6:610:1ed::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 11:22:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 CH2PEPF00000143.mail.protection.outlook.com (10.167.244.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 11:22:42 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 03:22:29 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:22:29 -0800
Received: from [127.0.1.1] (10.127.8.13) by mail.nvidia.com (10.126.190.181)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Tue, 1 Dec
 2026 03:22:23 -0800
From: Kartik Rajput <kkartik@nvidia.com>
Date: Tue, 1 Dec 2026 16:52:08 +0530
Subject: [PATCH v3 1/4] dt-bindings: ufs: Add nvidia,tegra264-ufs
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
Message-ID: <20261201-tegra264-ufs-v3-1-1d04d40388a4@nvidia.com>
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
	<linux-kernel@vger.kernel.org>, Kartik Rajput <kkartik@nvidia.com>,
	"Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124137; l=3969;
 i=kkartik@nvidia.com; s=20260909; h=from:subject:message-id;
 bh=AChSGu1xjV+kA2mc6k/QuyMWYA/kpj+qgrVEgDMKmgs=;
 b=HrQK+hO1mXa+lFqL7PeAcqVxrRU89vz4EAZ/I7g4tvUn9WocpfPt0g/6RgDh59V9Gp8oqfAmx
 Gjv0WpkCG9kBJYGyfQS/UJSAhJGNffuoY/eHn3JXZ70+lm/Nf0IY2nT
X-Developer-Key: i=kkartik@nvidia.com; a=ed25519;
 pk=V+1YkJqxCruxUVxLXtAG3f5k8O5skT0X4/QIB75KZ64=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00000143:EE_|IA0PPF6483BC7EA:EE_
X-MS-Office365-Filtering-Correlation-Id: 6efe7290-663d-430f-681c-08df4f9d6a70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|7416014|36860700016|376014|23010399003|261009223027099003|22082099003|18002099003|3023799007|13003099007|921020|261022105027099003|56012099006|10067099003|11063799006|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	sXPQfSKARJeLU2idhthKDchWviwXAxBrE5dO2A+SnlfyzuXK1xi+3Pn/4yT4pif78oPW5BaJGOfTqw85apUC+t1royMxUlww4P0edxZ9Zsh88S0fqgmfDyMftPbDtxuygAMc+Pm+O09kpcpd0/s39iQ7zbz4ksSzwFVLwWrVeLrP7qpjEaNW/rFshE6HAN6WyS+RLFc8wofR0X9uRfQQyfScbACe3AX9h6JUR/ya1JPpSdAj3Wb6JwZNLPo3tUFJ26SsEdGqrdzhSAA5pC3Sfs7Rqj7eAVdtb2CGPyR697u3GDYxWJRS7ORG1lqQWR6r6XdxDHEkHoFgeT0NBsUXfMftQo+1rCpQv6QyHVfZi23oMzMyScIKep4e0PACDpbqJriJ4Xr5gDWbOAIZboGdWWiv3hQei2ZuGmpisCQ+OqgeMh8aKvgdyb+ghnUPA6rzhSNIybOsxHYan8Y2mmdiYN5XBRIJPqQxOfLhZWh/RPBYOo5UklRyFRPQ9xxzIM/4+IM6ZKzqRsH04EDvp4XoZVCH2P5Oi4rQYf8l9dmKAixywOPjzkfTtdRxm3e5KJYexI/+X8nO1TELop2r5saNj1/iI5opzLgNhJwVLlFZ4MNEwszCWyYL8PFXPH8dL70I09Vv+lkQ3xzldi2ySaR3LBIlnSqgE/rp59Vo7DJsjJ2tUvBjlXUcnvVfKyxKm10SsNx6YQrnjzMUdbry2Nmhs7w7looAEnckTQZBPTBeGIYv8s4q8HGBvVtk11pl2PZ/
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(7416014)(36860700016)(376014)(23010399003)(261009223027099003)(22082099003)(18002099003)(3023799007)(13003099007)(921020)(261022105027099003)(56012099006)(10067099003)(11063799006)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9rVcYxvAIASWyoLndAC/6ResYleW7JWHQ1CmJs4UQuP/bc681uleHLlitj7DLgjFlOO7YFvgfMpLtChyjo7QvBED1MJhM4o/SKS1Jx7obL4k3eeNDWl0pbVczGH5LaKnkBrTG6cnLtSiM/Xk0epLVHO6o8tgaHhI+xSz7M9XF4s+PGuoOJmXH7meCgCPGzEme3gxYR9LtV0XsRCP42hetxOjXz/AXxZDn6uVH1B85StRwCKEu/wMRFvHb6MzSwlTuqpvouOZwjfTHXu3FQUqnp94LAn6+U8kikfteKsCaBlnOQkm99KOxgPz9vSpb/dKpowXeDQ0rk8zlUtH+uqqo2TMBrpmliT+N8Ikhu+BQfoTQ/52hOnDFETUHrljJXaJ+Tz+BP8AbI8CDS1xWyyvLLEi3h7dbf8q62MvRvgJYUuZ04RU8dzF3bTTw9cKMPL7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:22:42.2711
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6efe7290-663d-430f-681c-08df4f9d6a70
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00000143.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF6483BC7EA

Add binding for the UFS host controller on NVIDIA Tegra264 SoCs. The
controller supports UFS 3.1 up to HS-G4B on two data lanes.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Kartik Rajput <kkartik@nvidia.com>
---
 .../bindings/ufs/nvidia,tegra264-ufs.yaml          | 120 +++++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/nvidia,tegra264-ufs.yaml b/Documentation/devicetree/bindings/ufs/nvidia,tegra264-ufs.yaml
new file mode 100644
index 000000000000..a6f3abd10c0b
--- /dev/null
+++ b/Documentation/devicetree/bindings/ufs/nvidia,tegra264-ufs.yaml
@@ -0,0 +1,120 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ufs/nvidia,tegra264-ufs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NVIDIA Tegra264 UFS Host Controller
+
+maintainers:
+  - Kartik Rajput <kkartik@nvidia.com>
+  - Thierry Reding <treding@nvidia.com>
+
+properties:
+  compatible:
+    const: nvidia,tegra264-ufs
+
+  reg:
+    items:
+      - description: UFS Host Controller registers
+      - description: UFS auxiliary registers
+
+  reg-names:
+    items:
+      - const: ufs
+      - const: aux
+
+  clocks:
+    items:
+      - description: UFS host controller core clock
+      - description: UFS host controller divider clock
+      - description: UFS reference clock (PLLREFUFS output)
+      - description: UFS device-side reference clock
+      - description: UFS high-speed link clock (UPHY0 PLL4 digital output)
+
+  clock-names:
+    items:
+      - const: core
+      - const: div
+      - const: ref
+      - const: ref-dev
+      - const: hs
+
+  resets:
+    items:
+      - description: UFS host controller reset
+      - description: UFS host controller AXI-master reset
+      - description: UFS host controller low-power sequencer reset
+
+  reset-names:
+    items:
+      - const: ufs
+      - const: axi
+      - const: lp
+
+  phys:
+    items:
+      - description: M-PHY lane 0 transmit
+      - description: M-PHY lane 0 receive
+      - description: M-PHY lane 1 transmit
+      - description: M-PHY lane 1 receive
+
+  phy-names:
+    items:
+      - const: mphy-l0-tx
+      - const: mphy-l0-rx
+      - const: mphy-l1-tx
+      - const: mphy-l1-rx
+
+  iommus:
+    maxItems: 1
+
+  dma-coherent: true
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - phys
+  - phy-names
+  - iommus
+  - dma-coherent
+
+allOf:
+  - $ref: ufs-common.yaml
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/nvidia,tegra264.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/nvidia,tegra264.h>
+
+    ufs@b8d0000 {
+        compatible = "nvidia,tegra264-ufs";
+        reg = <0xb8d0000 0x10000>,
+              <0xb8e0000 0x8000>;
+        reg-names = "ufs", "aux";
+        interrupts = <GIC_SPI 951 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&bpmp TEGRA264_CLK_UFSHC_CG_SYS>,
+                 <&bpmp TEGRA264_CLK_UFSHC_CG_SYS_DIV>,
+                 <&bpmp TEGRA264_CLK_PLLREFUFS_CLKOUT624>,
+                 <&bpmp TEGRA264_CLK_PLLREFUFS_UFSDEV_REFCLKOUT>,
+                 <&bpmp TEGRA264_CLK_UPHY0_PLL4_XDIG>;
+        clock-names = "core", "div", "ref", "ref-dev", "hs";
+        resets = <&bpmp TEGRA264_RESET_UFSHC>,
+                 <&bpmp TEGRA264_RESET_UFSHC_AXI_M>,
+                 <&bpmp TEGRA264_RESET_UFSHC_LP_SEQ>;
+        reset-names = "ufs", "axi", "lp";
+        phys = <&mphy 0>, <&mphy 1>, <&mphy 2>, <&mphy 3>;
+        phy-names = "mphy-l0-tx", "mphy-l0-rx",
+                    "mphy-l1-tx", "mphy-l1-rx";
+        iommus = <&smmu 0x20>;
+        dma-coherent;
+    };
+...

-- 
2.43.0

