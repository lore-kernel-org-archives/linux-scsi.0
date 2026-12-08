Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721704;
	b=AYxBtGM3EFBAOtUBpxBFvaHw1NJzv+ZygR+CAyDpz598YzhiPFHs9ZcjtEABjTj2dIRz
	 wIuuNENJ14iUmhYcdndjHFC4db0m733jwLC/u4AgcUJ8mGMdSz29du8B23tcMiiCm0Jsz
	 H2Af9WP2YRyQZYR/DH3BTlO49z/28Bn9tZzDmjW5y62/SSWior9PaFJZbAc2FeJBrZnSM
	 ErWLGb6upfsGcmObjhLQGXSFr/9dY2nq1vFGC2WLtnzXy4LW8m/ySBa+l8EK7bYTL40Ir
	 Fp4SG49fOgFVxIKri3bKaZdU+nP3Tb1ctY2wRPstOm6Su9e7zE5wYts8J82ZcTkhx9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721704;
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
	bh=Q957+yBOx4HqfxeUmgZUon1WHIS1u0J9fVzwWokzI7Y=;
	b=TVQZlBBuVORvOrxxuP22+hxHcR3H3ZQtPew1e3xgtFyh7kySzRt3CAgqUfyEU89InWJE
	 6RaJjYw/wizYJn+dQPG56UFqAFYuO3ARqsApDQX/8vmOLT5S/u5v87lLesBWncHslSdy0
	 qggE2HCD2uPzH2HRj5NFhv7eV/iXD0WNzWsHUNwGM8Nqiw2sL/8tcSiwRinTih9X9NwRh
	 lRYSxU7MnbvzWWpGfobsuaN3BkacgjNDKTsuS/R5E78+UB73BRk9VICiv9zfxoM4EldYw
	 /dL9nRsvpZ9/y30+fgY2pskvyHe/t0atlvKmI6xtXwXZpXF24tIpEl0xyYgUX/W110w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e9auZu7K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.3
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010003.outbound.protection.outlook.com [52.101.46.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA4B606A31D;
	Tue,  8 Dec 2026 09:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e9auZu7K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zAK0tHz4czuW1n9MNuyDhBoLV4aMX4d0e0gQUhp6KaLEKwVNGlSXIFUqIxAk7MVkVXh6EAmoBZFJI7fZIvq+aBdHjjg+Qsw9UZyAfUQk4DZa+TCFdVnEuTqJgnaALD8yknCGT/dp8Qekud+cyri9Hl067K8ngbnuKdm6eMtc+WbQHQ9vqbVyAAB4d7STyiuQ6eBOipij/LxmRRib0n4kVa/V75CFxRu09z6MHH9/J6SRjjv78l+c8ZsEXNbRaAXADJrT9u4q2XSsk6zgblHLrNckdccp/6nSr0zXbttQvcfLQywZkOiRXpguG755kw44Sis+velCz/ShU6bck5aDTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q957+yBOx4HqfxeUmgZUon1WHIS1u0J9fVzwWokzI7Y=;
 b=tpEiRdTqroJpkPyk2sqH5j3lu7HCVFhNlKWPYbsumlKNVd4PyIhaO1f/2dXH9GbHncebG5X2DFrdYAHdKFj4YW+LAzFOEQCdx9cBkpJdZ1znRlDAyQA/1V5LEH2YneVWyNxW0AIp7SkcEsi1cCTlH/wG71OOaj1NzkdAaBlgtFXrNzwEQ/hJVrn/HL3rlDj5xgnQ4WTZERK13umT3eLfyHUcazcDDFuqfUo3esDuLNkOOwnEfGaJ0J8gM+toVmfbM1QFP+sAgbthpyYO6fXiiSxb/nQp7hHqzyRM/EZLSSyaIqAAvgScl+VAhs5/YcPW9LF1suWKNmWoUwL26n+aiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q957+yBOx4HqfxeUmgZUon1WHIS1u0J9fVzwWokzI7Y=;
 b=e9auZu7KMwYm0iiFthaoSWjA5YKKfznGKWMDOFpV85n1rWhMWRvmUlPlsFurSEWHn3ovHGSSrMrsOrIaZOv13fzSimqcXwZt+iuYyDTiTBYq2glkhCLsolq3r3SHYXxRu1lWKbho+C2auL4ESDRTKT+X7TttO3KY+7oqNjieksg=
Received: from PH8P223CA0013.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::30)
 by MW3PR12MB4396.namprd12.prod.outlook.com (2603:10b6:303:59::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:21:40 +0000
Received: from PH2PEPF00048918.namprd05.prod.outlook.com
 (2603:10b6:510:2db:cafe::22) by PH8P223CA0013.outlook.office365.com
 (2603:10b6:510:2db::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:21:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH2PEPF00048918.mail.protection.outlook.com (10.167.243.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:21:40 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:21:37 -0600
Received: from xhdsivadur40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 03:21:33 -0600
From: Ajay Neeli <ajay.neeli@amd.com>
To: <mkp@kernel.org>, <James.Bottomley@HansenPartnership.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <alim.akhtar@samsung.com>, <bvanassche@acm.org>, <beanhuo@micron.com>,
	<stanleyjhu@google.com>, <peter.wang@mediatek.com>,
	<can.guo@oss.qualcomm.com>, <sai.krishna.potthuri@amd.com>,
	<linux-scsi@vger.kernel.org>, <devicetree@vger.kernel.org>, <git@amd.com>,
	<michal.simek@amd.com>, <srinivas.goud@amd.com>,
	<radhey.shyam.pandey@amd.com>, Ajay Neeli <ajay.neeli@amd.com>
Subject: [PATCH v4 1/2] scsi: ufs: core: Support "ref" clock name
Date: Tue, 8 Dec 2026 14:51:22 +0530
Message-ID: <20261208092123.740245-2-ajay.neeli@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH2PEPF00048918:EE_|MW3PR12MB4396:EE_
X-MS-Office365-Filtering-Correlation-Id: 38941a56-cb7a-41d3-33f8-08df550caac3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|7416014|376014|23010399003|22082099003|18002099003|10067099003|261028144727099003|56012099006|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ZpJXE/3bsh38EsH007Gqt70eCHh7A3b4dGik8/PDNYWJ2pRtgegwZZg/WdPjwK/899etzFvKesFd/6XwbhjyIRSj6IpPh1pCkP+tyCSi9Cpc5fgWdpYFfkhmRijqS4NYw7ajORX8CIEH4cwQ5sDyxkIVutt2//ns+4VVMKEaeN6q5Y74YSAoPwMLbFqiVy+4H4iK0duGcJhiW7lnksZuVVUGEFmzlAQZiJ9Gkqsvkc2J+PE4vkuFXNk2cTUDIefoe55guucLJ8T1bWZ/mMc3c/UiLra1VQMLAVmiicZUaYVUvJp9YIVdq46XXgTviZeTEFR3zQvpTEZful3IrgHR6CEIaATFeEFkhKIZaDfbUaTq3GzKeONOuR8z8WVKPqRSXinJIwnRo/0i2GPvpfKkNLq+GhOlA7E5fRrHtYKodxGUbPtvE1Bs6Pz5ZbLQW9AaJfsw2zkEnJNjd7GH/JcTZ/pF8PdjvKFcpDIGMgP0gLx9nQiCLBemoVKIaNl1sct+BIsmJp27wxecGeAUSwq+pTZ/XU0dbXkzM3ZXtMMprjFflvHunhqaKUn0sAb7aalIQuztWJAMtH/84Bw/a7a7tIgiZfFxqwhQMpP9xaMq6DiYl3ZjyZk+lv1QtAO9wxagjQQ046RN6RhgUHx6GE8SECWVGDqPSeJ0EsvxEeOve41c8JRVfxw78iQrq+FNbbKXDxJjFNKXQaJL8ao3DsmUIA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(7416014)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5HLg+irMl9/jxANQkK1fDZW1GChf6dR7TVY5fJShTzZS5sJoUUofTN0jYQN6ytpyBaigbLclIVgGMEUwAcirO6Xb0Jeq69UFY+BKNg5XfT/CgzNC3Vimk/eaICU4RcnlCSQVIbJtCBuAjKm1fHnr7JSnlxq9vgkLQKLNdIwQVDzGKR12PIITwONffEgNRhWUDKYDZjM9MR5pbnBSI3Ob+kvfyVlKKoJjhXRKqDROHHemENgfhbwLeCoLZPektdVgx0ldaChtFJRfq7q7zTW7ccJeG1R5Y8TxooEIyS2NOOh+rgmqOjMgKH3htqCAIdJcyyjTZOVgPLkmG9a2M5HUpey83iODWl1ox7OptX3vVYdrWL3tDk8fewqp+iY7Qr9i5ISwAMzWSm80ioMSnj8+naQlXGje0RpN8COpJ+D6ZaPaSoEeloNwIPksB4mrDbnD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:21:40.1509
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 38941a56-cb7a-41d3-33f8-08df550caac3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048918.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4396

The UFS core identifies the device reference clock by the "ref_clk"
clock name when determining its frequency and whether the clock must
remain active.

Devicetree bindings should not restate in clock-names that an entry is a
clock, so new bindings are expected to name the reference clock "ref"
rather than "ref_clk".

Allow "ref" to identify the device reference clock in both the
freq-table-hz and operating-points-v2 paths, and when determining the
device reference clock frequency. Add a helper for this check and retain
support for "ref_clk" for existing devicetree bindings.

Signed-off-by: Ajay Neeli <ajay.neeli@amd.com>
---
 drivers/ufs/core/ufshcd.c        |  4 ++--
 drivers/ufs/host/ufshcd-pltfrm.c |  4 ++--
 include/ufs/ufshcd.h             | 12 ++++++++++++
 3 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ee643830a57a..fcc65e30cfc7 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -9992,11 +9992,11 @@ static int ufshcd_init_clocks(struct ufs_hba *hba)
 		}
 
 		/*
-		 * Parse device ref clk freq as per device tree "ref_clk".
+		 * Parse device ref clk freq as per device tree "ref" or "ref_clk".
 		 * Default dev_ref_clk_freq is set to REF_CLK_FREQ_INVAL
 		 * in ufshcd_alloc_host().
 		 */
-		if (!strcmp(clki->name, "ref_clk"))
+		if (ufshcd_is_ref_clk_name(clki->name))
 			ufshcd_parse_dev_ref_clk_freq(hba, clki->clk);
 
 		if (clki->max_freq) {
diff --git a/drivers/ufs/host/ufshcd-pltfrm.c b/drivers/ufs/host/ufshcd-pltfrm.c
index 169dbc1a75fe..77ea84a28975 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.c
+++ b/drivers/ufs/host/ufshcd-pltfrm.c
@@ -96,7 +96,7 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 			goto out;
 		}
 
-		if (!strcmp(name, "ref_clk"))
+		if (ufshcd_is_ref_clk_name(name))
 			clki->keep_link_active = true;
 		dev_dbg(dev, "%s: min %u max %u name %s\n", "freq-table-hz",
 				clki->min_freq, clki->max_freq, clki->name);
@@ -462,7 +462,7 @@ static int ufshcd_parse_operating_points(struct ufs_hba *hba)
 		if (!clki->name)
 			return -ENOMEM;
 
-		if (!strcmp(clk_names[i], "ref_clk"))
+		if (ufshcd_is_ref_clk_name(clk_names[i]))
 			clki->keep_link_active = true;
 
 		list_add_tail(&clki->list, &hba->clk_list_head);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index be62165b785e..11dd1a8e6185 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -20,6 +20,7 @@
 #include <linux/debugfs.h>
 #include <linux/msi.h>
 #include <linux/pm_runtime.h>
+#include <linux/string.h>
 #include <linux/dma-direction.h>
 #include <scsi/scsi_device.h>
 #include <scsi/scsi_host.h>
@@ -267,6 +268,17 @@ struct ufs_clk_info {
 	bool enabled;
 };
 
+/**
+ * ufshcd_is_ref_clk_name - check if a clock name is the device reference clock
+ * @name: clock name from devicetree
+ *
+ * Returns: true for "ref" or the legacy "ref_clk" name, false otherwise.
+ */
+static inline bool ufshcd_is_ref_clk_name(const char *name)
+{
+	return !strcmp(name, "ref") || !strcmp(name, "ref_clk");
+}
+
 enum ufs_notify_change_status {
 	PRE_CHANGE,
 	POST_CHANGE,
-- 
2.43.7

