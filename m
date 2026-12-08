Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721709;
	b=xWGTghYKppCfsIDBuoobroLLE8GO5rCO7zzIAJugX8xVwrUcCNlavMB0Ph8nBzAsIVvE
	 eD83Et0V9zvYb9GU9/UYdbuYG0khiJFAmVFbN3PNtFGADDrDxbOlPkpSHUl4qPOAT73rf
	 wEn3rQhCHsWKvrl0K2Z1BASH46G0k2IN8DCf38yPVAb7CItOXDpluvrTuda3Pal+xGqAG
	 A7PBU8v/zHTnBQVQltRk1iXvxegAre5mdrx8jj//aGALh0KS4pfI8tIdYgkIHYznR+VpR
	 XPYI6ysIKTcrdwEsz75IordYCcKpvJlPr0sA6fM9NLWRb4CagFJCY5Ee0W8MtcxM6eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721709;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=6hTeH/jGJKjSX+Ppmkp/8EgFjMtwO9r+dk4RvB0xUfM=;
	b=VNS1KQ+CGpe+AoScoBZC6fJ0Ld/w0tXBt/EtLRcUJbOc5fHaDM16OQ7IBQXOUHjFG+5w
	 Psscgaw59iW6QfsrZ+BzucGHmyIcGjeUZvUoLRoavFH0TAsATI78SsGdswiRrSgFxM/em
	 LV4U+/AgNaVHPKP2R5v9ywphDxe0sPEI7kZHCAKKtKKNhmUNwBn6tF9H/JifytSaWVG4d
	 9VCAYF29LGEmcoDXahE/TZ0sFHf7lWPuz3ZxAMy1hpZOkX5cNoH4Z8vAZ9pubSxAm+gyP
	 s2M4mEsFPh4fXDgMovQnd+V6VfeeWA5d1q+b8GZlJFTGB6iPHv0YuNVessvngKazs8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="DRlwH/Gm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.70
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011070.outbound.protection.outlook.com [52.101.52.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77045606A330;
	Tue,  8 Dec 2026 09:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77045606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DRlwH/Gm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h+nXH8t5t65v1xGvkb+R5W+ib77lLb4VHQzKdl8g0yj2dVOYRESsn9GGuQ6SF9DwWpPjhH+Xex0/7okBvm6bl9VhbI3uKf3WLBODVtqd4rFuSbqz1M0GTYGxIlvKQG11Ydebz8RnkZ4FwHqCcSpxK4pc7H7J466NnHi+5X9MOH8OqUr3zPx5fQrGzNFxThdez+DGHxFupAkIwj3a9DzvravQ1G+N6Nx9MTG6BXz1ka1NaeNUqJNTM1sjZXLz/Zo86l0TUyVUS5xlC4gmfe7ztWhw17/G/k0m2p4x+IbhsFV1k83CPqmTVjeX5DVUYkpMTTaBToCE2F5JPmyKktTUTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6hTeH/jGJKjSX+Ppmkp/8EgFjMtwO9r+dk4RvB0xUfM=;
 b=kSHXBDJVfwCAeL29RfKC5iIVAHWNtmbojbQSX+ThICXo65+HJfSFyG5vY358cir88W4a4/+3uACqCu9pG4hVORhzS6zGDjZKQGIpnycCOVr+Vcxn1fdybM93ycPZFyWHeIqWYeEYw7yHjk6JmAcd/oalcVjVJ42d2ho+AxPdNwTqXz6sWFpqvMz9SGds8WSFzvig34WKzs9tyRNUNpiqfHuysZJNM4FlyB3Nxgm4JLqW73chS7NAcjUig5zGzcuFsDdG4m8pvnmt6Um448qcZz3NImURp6z+CuboQ2/2romEsYUEG65c77nJnwBCZY2h99ddRbrjxlo0Ri8my1DR8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6hTeH/jGJKjSX+Ppmkp/8EgFjMtwO9r+dk4RvB0xUfM=;
 b=DRlwH/GmGpnAqoo8X5ubK+QOcOQsgXgLk+X4VvHROkkQQ9uPJnoqwnXYY5PFLW4+12ysijIJ80GJDK31IsT3k1rsjn232AdY3oNTVW2yrop5Ysu3bgSOu89v4/vJ1PD47xk+/nFthm8r3D4yr6E5g409OjywntK1LX/tnZmWjGE=
Received: from MW4PR02CA0025.namprd02.prod.outlook.com (2603:10b6:303:16d::11)
 by DS0PR12MB7849.namprd12.prod.outlook.com (2603:10b6:8:141::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 8 Dec
 2026 09:21:44 +0000
Received: from SJ5PEPF000001D2.namprd05.prod.outlook.com
 (2603:10b6:303:16d:cafe::44) by MW4PR02CA0025.outlook.office365.com
 (2603:10b6:303:16d::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:21:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D2.mail.protection.outlook.com (10.167.242.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:21:44 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:21:42 -0600
Received: from xhdsivadur40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 03:21:38 -0600
From: Ajay Neeli <ajay.neeli@amd.com>
To: <mkp@kernel.org>, <James.Bottomley@HansenPartnership.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <alim.akhtar@samsung.com>, <bvanassche@acm.org>, <beanhuo@micron.com>,
	<stanleyjhu@google.com>, <peter.wang@mediatek.com>,
	<can.guo@oss.qualcomm.com>, <sai.krishna.potthuri@amd.com>,
	<linux-scsi@vger.kernel.org>, <devicetree@vger.kernel.org>, <git@amd.com>,
	<michal.simek@amd.com>, <srinivas.goud@amd.com>,
	<radhey.shyam.pandey@amd.com>, Ajay Neeli <ajay.neeli@amd.com>
Subject: [PATCH v4 2/2] dt-bindings: ufs: amd,versal2-ufs: Add reference clock
Date: Tue, 8 Dec 2026 14:51:23 +0530
Message-ID: <20261208092123.740245-3-ajay.neeli@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208092123.740245-1-ajay.neeli@amd.com>
References: <20261208092123.740245-1-ajay.neeli@amd.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D2:EE_|DS0PR12MB7849:EE_
X-MS-Office365-Filtering-Correlation-Id: 60a27719-274a-4b75-369a-08df550cad2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|36860700016|7416014|376014|6133799003|18002099003|261009223027099003|22082099003|261021123027099003|261022075727099003|261021121427099003|261028144727099003|56012099006|261026121527099003|261026140227099003|11063799006|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EFrrccWzWcfMAskPJagAaV3aZOr8m0MFLoGuJT3L8BUqW6SyZLydymjtNYmJM0hTfBoJ75NrzqDgYInzqZj0RJYkV0Ah4Jui1mPWlBcRtx4D7ZcX/uqVgguPHP3c5wthSvdE5+cSWcNfwjHqBL8d7W+nWlpXlI7m8VUBVUQg5I3hTl7g7J91amhZeuaBcWzGoT73xNE1xr98M3jsoNGRRS5tAMe2JzSRVa3bHcIsw8zFtFVyXv/THkSK1kr0Mb8+QUJ6emFNFMzNRzzveloZPmwLgyhnq35rsYQG8A3o0EgSeTte5yf7I7g4suOdgjwNTPCPUWJE1xO93pZwxYrFooIPzTn748ed6devyCKWV7oQdzrGVzBe2zjheqHoPkfXdAfycJZo6VHtI6VIaKnFFYQusuc1dsJH5Si/yUREQ/+CHZzI2RzzdRVLT93tgAWx+Q+NMhL+9wXJQAffEzVnnYuDEdTHGwYLMijEJLf9Qj+q6KmSqAYmBxb4M84D4lPV1PSgLgsg0KwI0qDmu3ObuhvVPD4o7no+//Wk2zftXoGMmNhW0/KSUQlvZWDDVHtwKmjQXTaSM2ohRI9+Rw+L7Q0yS819HhHJCwwWwA5xW5bsKrEn+qu2kythSiYG/310mjQSF11+joMSQh5AGotaPX2d5cof8KlFtpOtMED+IPBEfVYslrJc2f3iOmmtO3t1LwqvoxgnEmEdcxrDUOu+0w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(7416014)(376014)(6133799003)(18002099003)(261009223027099003)(22082099003)(261021123027099003)(261022075727099003)(261021121427099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(11063799006)(261102123227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9sznpVOrPTJXG1S+6pn7PJQmglGpA0lRlgM7Xtb3k82Rxnp4VIPg8ZYQzJdnBInkCgfG8qHGyJsui5OwbkA0sGmpMj9OuEVjZtn3EXHGUnwL6EvQ3c8E2tQXV8HyfBvvBgjl/vfWLmVRLb+ncF4ckxtnh+hn3EGpZnYzCnDoq8LFckdn5+uEm7qwsxjVNhe7F/8+o/uFhSvyupPUZbUxgf/JkcnrIBviRXL873Ik8ANT0Lx6BS8HX3iUyXwpNYmRATR/mFBrDfWfs9ZwNJkU3SjVY/F307lIt0Tq07+mwy6JbPSBZx0p7ZLVpm6ml+ai693SvtHoOWQt2zu8EbqJM6T7nqi9A4JIzRYSXTIonv2BEPuOqplpWJrqT9QV2Hyk5F9fGb5KPMem7kPVQGCZRtlUXfctBnSl6q+/b5a5pkoCV3NyL9F2QZzjeOrhKb6T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:21:44.1985
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60a27719-274a-4b75-369a-08df550cad2e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7849

Add the reference clock supplied to the UFS device.

The AMD Versal2 UFS controller supplies a 26 MHz reference clock to the
UFS device. The device bRefClkFreq attribute must match this frequency.
UFS 3.x devices default to 26 MHz, but UFS 4.0 and later devices default
to 52 MHz. A mismatch causes timing violations and link instability.

Describe the reference clock in devicetree so that the UFS driver can
obtain its frequency and program the device bRefClkFreq attribute
accordingly during initialization.

The reference clock is optional, as the binding previously described
only the core clock.

Signed-off-by: Ajay Neeli <ajay.neeli@amd.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/ufs/amd,versal2-ufs.yaml    | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
index c00ec342d574..1f44df93c9a5 100644
--- a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
@@ -20,11 +20,16 @@ properties:
     maxItems: 1
 
   clocks:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: UFS core clock
+      - description: UFS reference clock
 
   clock-names:
+    minItems: 1
     items:
       - const: core
+      - const: ref
 
   power-domains:
     maxItems: 1
@@ -52,10 +57,10 @@ examples:
     ufs@f10b0000 {
         compatible = "amd,versal2-ufs";
         reg = <0xf10b0000 0x1000>;
-        clocks = <&ufs_core_clk>;
-        clock-names = "core";
+        clocks = <&ufs_core_clk>, <&ufs_ref_clk>;
+        clock-names = "core", "ref";
         resets = <&scmi_reset 4>, <&scmi_reset 35>;
         reset-names = "host", "phy";
         interrupts = <GIC_SPI 234 IRQ_TYPE_LEVEL_HIGH>;
-        freq-table-hz = <0 0>;
+        freq-table-hz = <0 0>, <26000000 26000000>;
     };
-- 
2.43.7

