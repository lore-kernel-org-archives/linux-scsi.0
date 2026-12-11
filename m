Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973784;
	b=kPZkaKnCi6JG1I/+C99JdDHh4+2v+e11n3JO0XFmtIDYOAap0ql5f6V2eNf1WaFaUNnP
	 sxdiLrzqpO/xwOrKAzeOGEVZUpc7z1YWarcSfmlK5qEboLE9tjUfn4AKMMor3U5OcNoof
	 M4EQLa8/gBWFmRLEKRZ03hn29tWbxcPzd2ETYwZkvKCzB1VjIgjLkztBGhTic6sQgvLfw
	 891uIVM5GIxDpJTU8qmVb8juLyojgo8l00bIYj/PEFLnJl0OFHbVRUKg29ZXoAgIPK7XM
	 I/RvpuME9iHvTypdmbg/PAX8cNwlxpS4eMKG+TLZDB1P9vTMzZnPUucBYL1fxPckHGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973784;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=Iew3YXJGTqTfVe706NAqO36lXLRxFf9X09h69DCeQoM=;
	b=Pg8qoFKQjhibRSNAvT9GgVFd9Y4SqI6y3REp6mYCU/CMtIlihj3EM4Apw6Ef12SacNKt
	 cyG5B+U+7dt3ysSxBfjWB1VnaHpezFeRD5OPqS61KBdzv6gSTRdibOwCS4r+YsXSxW0fL
	 iKioBWvtHl18o5/+mJKIbt2Rr28tMFicPzT9hLAdSeEY2Bm2YfhFlvtzOroVms+ecIHSY
	 G7ZiAf+01a8sGMBHFBNXG1oa35X5gP7gEkmy9NSj5+e24W2kGKl7SZvk1jw8t9JYBLSjE
	 bU7q2gaNys33vQFxNvjiBpkqg6jrQN5+WLpysGoN9dzJVkSIgrKnwR/P+jPGlkKvyJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="ZM/+ZHCs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.24
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013024.outbound.protection.outlook.com [40.93.201.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E98606A327;
	Fri, 11 Dec 2026 07:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E98606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZM/+ZHCs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EWT3bnKP3CGt7U25OHkAH/JZ4SRRRhn0VJ/y2+7zK0xEutLLi1Pc/iZJT6aHlksGS/XLzNK6DJnWkzxZvHuCcV7MA420kAsqGdjZwpEPXdixmOWstQ8lJLKznRpl3Q+k0sOs4CwQJd+QksVm7P7SYu3aGsPJ4gCgw3feCABd9rYJvcIgmsxjH2kcrcZv+UQPcBk+xt8BVGAPZ/I9hgq9MdOtq/MmBrnNPcAzy8e/++A9y6TLFyKgdbUWAKpfKQNV5wPE6hJkAcjQ4T26SuzXnQmjd94R3W+1OghMAlbXkAvssi62IvgGeRCbdCg6E+ej9Iiv5ESbUiPtF3MwF/hmOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Iew3YXJGTqTfVe706NAqO36lXLRxFf9X09h69DCeQoM=;
 b=XYfMiTpqY5Ar9rZAOQH9QdvP7+3VqIpfDfV7yYqP0vqth6uKtPPtHVMhYTl90iJCLqKTMYjaN2pdqNA78fD7OMcTtDYRCaAknWMxks/lQm6UK743/lityYEZFDKBZboZxIXYU08BBBXD5mDzTvtCet6Ct8Udpy+CIDntYFCGiZcLfsf2Gg43iNAwUYJ8g3J/Z18KlDGJVSDqPn28QfvGgJI5j8K5bCztNhi/7NsXhRppyMPkVhsVKrLF1fULWnXdYwIaSyheeTjNCugTJ7deSN07+VzkmOYN3S2McaImco8u8rNhfO4phXFoWjfZJBiycOiOA1UR22474uypcmNBkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Iew3YXJGTqTfVe706NAqO36lXLRxFf9X09h69DCeQoM=;
 b=ZM/+ZHCsLJMvFwRoe1bcOtqR8uEjnSlkAii73FufXc2JwH8EjhPOPUqE50XIpOYsufq4LYeraqOSKI9/Bhk1yNdYjl0M9RPDLIg1HniOv22VePVpQ+nJKRslhPOt4S9l0MFgXmSDWsTQEk6u9RFebwffRy78NORew9GtIRMP3/s=
Received: from CYZPR17CA0004.namprd17.prod.outlook.com (2603:10b6:930:8c::19)
 by AT6PR12MB472492.namprd12.prod.outlook.com (2603:10b6:170:115::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 07:22:58 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:930:8c:cafe::71) by CYZPR17CA0004.outlook.office365.com
 (2603:10b6:930:8c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 07:22:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 07:22:58 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 01:22:48 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 01:22:48 -0600
Received: from xhdsivadur40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 01:22:42 -0600
From: Ajay Neeli <ajay.neeli@amd.com>
To: <mkp@kernel.org>, <James.Bottomley@HansenPartnership.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <alim.akhtar@samsung.com>, <bvanassche@acm.org>, <beanhuo@micron.com>,
	<stanleyjhu@google.com>, <peter.wang@mediatek.com>,
	<can.guo@oss.qualcomm.com>, <sai.krishna.potthuri@amd.com>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<linux-scsi@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <git@amd.com>, <michal.simek@amd.com>,
	<srinivas.goud@amd.com>, <radhey.shyam.pandey@amd.com>, Ajay Neeli
	<ajay.neeli@amd.com>
Subject: [PATCH v5 2/2] dt-bindings: ufs: amd,versal2-ufs: Add reference clock
Date: Fri, 11 Dec 2026 12:52:23 +0530
Message-ID: <20261211072223.657495-3-ajay.neeli@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211072223.657495-1-ajay.neeli@amd.com>
References: <20261211072223.657495-1-ajay.neeli@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|AT6PR12MB472492:EE_
X-MS-Office365-Filtering-Correlation-Id: b46bfd38-c99f-4180-5238-08df575794ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|376014|7416014|23010399003|11063799006|56012099006|6133799003|22082099003|18002099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|10067099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	0SC6gF+3qewI0n2VcRV5PV6vW7GlbSyj0Ulbiq8cIocHyhtCSDRCgvVYh4qm6Tq7829ly/sCirVX79gZy8kbeJ1YSRDm9EBbW9dEogSSkqxyiEKGooMnlZ5CAzsoNzutUOH45U3B9H0u5RGBJXcEqEjNuXAWt/wPgMXSgfYUhBV9LZJy9obEcy1TN7OjUV/T5FyX2GIdwBUbmFEl9y7JJD6Q+MP++YYum9FfETYncgE9VhVjeu1vXMrRRTxx4Ux6Bmio8EXgfzhQopGdED+6g62e7f9WYOs1I+fqtqhKYu4J2lUzlnA5d5JYg/SBf4RNwf5irNxuFIYCrD3CZE9KAzUHm3tEtxA+73mItSnO+gNnxtbIwX240q3FWVOifROSBzLLUdh48qoQIqczrMBiXaH0KpcctayrP6BC95qyfqCdh0WKqGqmzlXCGZlsPjq3SGO6Ji4Fw1FVj+/CHGUPfTpXinheKq82WPRbrPSv9lyeH5TSA3IPPR2jBIShV2GmkhBW9NY0tEyi4s3WqaBMEpUKOAJMkDAf6ngYdVn/mmfCBq1O39JBSPFi89ZulL6UgCszGkrHGyy3w79v9RaMVnLIzBKpqQM4UBR3BZ8REtQdzWM9ua/b0LxsK6GuddsAypT2WRdOi1Jh+0BYJSSJ/mU4wih7AUnE2FJGnrpgozDp4IC0cBf6dS4k/Ykw41Nrzt0arGWH7v7sCZ+jNh+VlQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(7416014)(23010399003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WD0ZdddG09oZmOLuYrSDuhFEmKDOx8U2VvpR9E60xwHxSrcqo1OlDxBa/axY7pnuyVRBi51mwqXEJCYvn3tui9rEvk0DH3S8XktGAXGV38qM6tF6FOHTDVtlKXNm6/yHjocib89O5+LiN/mWIDaX02+/PdjAioKP6R0DGlEXFl++CWzFhsUHuiE4i2qbUBTiLnX2zkpXoeu0bun53VtyNqA8BnuMz7vURbUL2KhPNUyJJYSIAATtJ9sZL3S6teuI4ldHZGzbzQQuII40qLrDSrRQl/i8HaldP4AnfLQXaPAFcFGtFn8h8Cx+UfsA6fh/oOyhToxZVrvmj3mtUgPO/EfpEDnuzP/wz6EaNsQUaN9XPNFt7HrokfzsaQ30PHEc0mOMknBJRfgonzj4R2hNFiwRNXtas+rWfKyYp099HzaRDHm3FwGp/6Oxg+L4HKE8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:22:58.1412
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b46bfd38-c99f-4180-5238-08df575794ee
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB472492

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
Reviewed-by: Bean Huo <beanhuo@micron.com>
---
 .../devicetree/bindings/ufs/amd,versal2-ufs.yaml    | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
index c00ec342d574..655cd7fa287a 100644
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
+        freq-table-hz = <0 0>, <0 0>;
     };
-- 
2.43.7

