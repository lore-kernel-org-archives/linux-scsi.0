Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124181;
	b=0zSv1n903WicpC7lRb1TDDvhdQrL98zVDWzxL6Vhl9aHnyAwbee2MAwEuyKbtAahJ2ZW
	 bRPNlgq+8c+u9BIcNBQk/rEeX/mXCq/VfuJKVC38aN2xd6Pe7EJFtnFp5755cD6IAWODL
	 SQsxR/h6G8lfBTW5P9ZjDFXPrfwoLmQFoAOW6b89Zjo2lR0FTwvVqdqtwz59KbDuquzBq
	 89j0ZG9qcaG+uXSrtPONhT9LEYVZE8RhlM4Fy5XJlWNKhNRYah0tsqgB7bcpBEWGSErUN
	 ooIsLsIdXxEd9WUfX80YrwGLpKtLWxeaLbrldZh2yTZnajIF6IjJ8xlAyfQFy7j169A==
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
	bh=hN72jV61G3DyUlkgdbNGsPquRnF0DVohuNsKGC38vXY=;
	b=WJlMVbYnm6rVieOsMh93TCjNOcMK1B+k4QP4bPl2uiLSbyrHgQ8H89DFEx4LNZJVEhbH
	 RoROZtxRzhqKw7CZCFa5KWJ31nugKTZrL1KGQfIpQp+LYuaLxc/WOJ0h6wwc3A8VL3NI4
	 8k7liU2jH6PpBivML4R7PtXZxLN2rF4I5LClvp57I88zLmMbt/LbY6YCqVKdMSsfK2/d/
	 CghXEnctVqU5mfcH9IYikxKi086f9r0fFx8rzKV7Kg2m+h/0gbTuIPbC5B5wYnZnylgQr
	 y6WB0S8CK4wROOiksQi6u/WpVArE6rr6hMwDpPimPtxiYJnFX+YfUwx+o/mhciJCFPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bHn2yG5M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.49
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012049.outbound.protection.outlook.com [40.93.195.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204BD606A325;
	Tue,  1 Dec 2026 11:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204BD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bHn2yG5M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x61o6dOXsojAA1aNWKZzbFMguNJhpaKN1D0Gpblo05BF54XTCHpPAi02+3yrCw9rv05ozhJMh8HA9HDCKxuxUsHyrVzVtBPSkyONrH9AE5z4qqIsEQBbX+KagwOIFthsLT+QOzVEaFt33+qdbySK3CjfANhfLaNsTMrsVTC9IrfrGwVxtc9yNPjmA6d5fKyF556w0vG0pgg0TVCIhNkceRrmUNaonyKxi/ga1BIaddMBRsIxg4GYXj2HWs8w7fGrNA96PUvLEy8ZLsyFFMKWoQLsMytc6nCg9q/sX2hMN0yDh8u+6WKBFvD0je1R7nbbkrjV0D7RnLFkXqnQVJjBBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hN72jV61G3DyUlkgdbNGsPquRnF0DVohuNsKGC38vXY=;
 b=TdszwhW5xcNV2VHWEmio7lZl8ApQBWgmja+SWUwwrKMrhFNmaSBE6vcYS0/NbEL8JEja988UF3NwurT1sACo48cEuBOdnxa1NJKPaCei+eewAjzwBpPn0hBC6Yzu3nIFlv+veja85EvfE9zyCMTZYNGXP76FIswD0t5fSoDgsJ0/wDhsPh3QNPRHuPVGbwYasBSQDVKDJ86Bc6bCXbVQOeKKiSPJshpf0rZv0Gks6sgJa7FA0u1nAMTpsVno6dQvDs6wX/zxMm8sSjJvPWmEfqjK8R0kxVfASUIRSsypPbuwFgZbcegB3bVWXcMtxKjtKJdk2F33HrPFB+upaRXQtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hN72jV61G3DyUlkgdbNGsPquRnF0DVohuNsKGC38vXY=;
 b=bHn2yG5M+1FD3qa8Ad+aIEEk6s4ONdsV3NooeSCk1zxj5UCkBF6bSX43/LUOzpCaffySi0rNbcQuJxgWt2QlZ7K/Sv+j4KJ2681zIYGMsJK5has2ZE5Dy9w0eWV9ZiBWQDiHYz24zHi91swehxMHZXgnLJOmgz1KH0T6gGCallegfTPp+Ew6CSgeI4uboUy2EyJz73z+bl4KeO6UqfwcilsYhu8sTKka/H3ASdZ6wf1BIfSWtVKRhCTvauedxGff5nHt5ftxRiAfFROyXVI1nZ+vtk8CIi6no0YZM+OLDmWRs8mTidopOujVbjTX6prF/i/dKzClBy8ntvUU97/leg==
Received: from CH0PR13CA0012.namprd13.prod.outlook.com (2603:10b6:610:b1::17)
 by DM4PR12MB7550.namprd12.prod.outlook.com (2603:10b6:8:10e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 11:22:49 +0000
Received: from CH2PEPF00000149.namprd02.prod.outlook.com
 (2603:10b6:610:b1:cafe::38) by CH0PR13CA0012.outlook.office365.com
 (2603:10b6:610:b1::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 11:22:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 CH2PEPF00000149.mail.protection.outlook.com (10.167.244.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 11:22:49 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 03:22:35 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:22:34 -0800
Received: from [127.0.1.1] (10.127.8.13) by mail.nvidia.com (10.126.190.181)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Tue, 1 Dec
 2026 03:22:29 -0800
From: Kartik Rajput <kkartik@nvidia.com>
Date: Tue, 1 Dec 2026 16:52:09 +0530
Subject: [PATCH v3 2/4] scsi: ufs: Add UIC DEBUGSAVECONFIGTIME attribute
 and its field masks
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
Message-ID: <20261201-tegra264-ufs-v3-2-1d04d40388a4@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124137; l=1338;
 i=kkartik@nvidia.com; s=20260909; h=from:subject:message-id;
 bh=yFTa0Kjrhb1BWOG+IZfOrIEjry+N6cuN59y2wo5sNcE=;
 b=B3lE0wUssw3TMF8zVhGXHG6Qy2pM5TeN8O3tP1Taze2HM91fzVEHnpeYGWJ1Njddh/lLLhSJd
 CpCNAejt1eXBz62M0Ngy7MkJsQvVQBVruJ5m9ELAR8gRaVLAGU1ky1x
X-Developer-Key: i=kkartik@nvidia.com; a=ed25519;
 pk=V+1YkJqxCruxUVxLXtAG3f5k8O5skT0X4/QIB75KZ64=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00000149:EE_|DM4PR12MB7550:EE_
X-MS-Office365-Filtering-Correlation-Id: f30ea654-842f-4221-4f3e-08df4f9d6eae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|36860700016|376014|23010399003|82310400026|921020|10067099003|56012099006|11063799006|261021121427099003|261026121527099003|261009223027099003|261022075727099003|261102123227099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	INtVcdf/X/qpxyMxmw/7v83/PUmzaWa6wUn/9Ebmyj9hkwkGKbxgPn9OEize2MGMNmWirxtzI4KzsRdouw0qEXrvA5SuCM+d+VQRC55F82WURT9YgYWKbbAEohPdjHkWqqKP9doag7dEswlWQN3P5OYny9LKUlk6bC82ik+piPFVoz2XN8Up2ve+KONKmKw8EGjzad4yING7Qc9RfJN+fT1I98UwAXPdZQn0WlvGJvehXmTHjSEHjkiUKoj8VV9hYrfGiuj1u2LN3AhlIp0Jywo+IBwaFtrKGLR8LNsqn/JkEhmwAcs3oFkdqzHWpE4adNbxq+nNsg32aqDUQhZG+0SK54vm4pI1zFxN+aSCsqfgzBy2E/L3dBqFAVZ3tnzkvoC1IYODlbqrOiuhL8TlzJELzkqVfWxfzp++EbcPx2zv8xoWHtT8zAXGpIn+qYlGFBvXRNMTfUIgNbqPr5wD6yzb0NU/BD3zW99O5HyLmLAeSm6nAV+5ZX+q/iXBV5bPGRI1/qQSFyQ8lXArakOs8oBg/VShV8kE06U/GmXKf7IS2AuXsUB0xg92oZegWtRQDivyylGEEtfaw6Vij7r8z5ZpdBHC+CjKHzB1sr+CuSMHO74zFQEpVu/ecstBsoffjrGl1YIHq2kGOnp6L1ZG49WpKl2pDUEi53u85KxtafVMcl19zmc/CAcum5H4sQi+5txeImX8EFn6o6hR8Q/DJo6kOzu4gw06qO94na0dSfFit3JJSlGw5b4kJ0W++ktD
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(36860700016)(376014)(23010399003)(82310400026)(921020)(10067099003)(56012099006)(11063799006)(261021121427099003)(261026121527099003)(261009223027099003)(261022075727099003)(261102123227099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	a6iEN7hu0OAwAs9g5EbL/zmpK5qXzCzHm3P4aTgrFFx97YDJauIzkg6Q41Uveq7+CdnYSXyRwhqZl7kBQv5G7S92cRaFlxAnTLEiw9Eh+y6LlELQS+6bMXdkq6aT1MHbr0PYBHbnPDUrL2g/p9267Uy7BiW8y01KPWE4ElIhZjgS8mdhvCPXShVvQXoJ9U9A5PRuKQZHxtnLzzZZ32vcRFALHHyIpXsgOfEgd5+SuJz7Tjv+KnbT9wfyLnjYNtdDhdegRMS19z+yg7oHQY8FO0Ls44hA/RSgMH4xV2F5MGejUZCa7Eu/eNCg1P1qxrIN1uvBFbOQZgE7A0K58ECbvk4PGgE/3zJ6PLt1nzGfpI1bCOPjy33SSL3oyA7uGlSmdrf0KIx53CAIcNjBbLlD58tCsPtpMNF6IYP4DsjEEhObxp56QAvW8n9CTrvivnOX
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:22:49.3797
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f30ea654-842f-4221-4f3e-08df4f9d6eae
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00000149.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7550

Add the UniPro vendor-specific save-config-time attribute and masks for
the two fields within it:

  VS_DEBUGSAVECONFIGTIME       Save-config-time attribute (0xD0A0)
  VS_DEBUGSAVECONFIGTIME_TREF  Field masks within that attribute, for
  VS_DEBUGSAVECONFIGTIME_SCT   use with FIELD_PREP()

ufs-hisi already writes this attribute by its literal address, so name
it in the shared header rather than in the driver. Add it here in
preparation for the Tegra264 UFS host controller driver, which also
programs the two fields.

Signed-off-by: Kartik Rajput <kkartik@nvidia.com>
---
 include/ufs/unipro.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/ufs/unipro.h b/include/ufs/unipro.h
index 27f15ac7c0ef..e36fa67a549d 100644
--- a/include/ufs/unipro.h
+++ b/include/ufs/unipro.h
@@ -6,6 +6,8 @@
 #ifndef _UNIPRO_H_
 #define _UNIPRO_H_
 
+#include <linux/bits.h>
+
 /*
  * M-TX Configuration Attributes
  */
@@ -237,8 +239,12 @@
 #define VS_POWERSTATE		0xD083
 #define VS_MPHYCFGUPDT		0xD085
 #define VS_DEBUGOMC		0xD09E
+#define VS_DEBUGSAVECONFIGTIME	0xD0A0
 #define VS_MPHYDISABLE		0xD0C1
 
+#define VS_DEBUGSAVECONFIGTIME_TREF	GENMASK(4, 2)
+#define VS_DEBUGSAVECONFIGTIME_SCT	GENMASK(1, 0)
+
 #define PA_GRANULARITY_MIN_VAL	1
 #define PA_GRANULARITY_MAX_VAL	6
 

-- 
2.43.0

