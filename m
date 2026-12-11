Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973771;
	b=jZ4kjWI63v+AvdQap4TNm3+JJclUXO/XkkFVdjpAcX+PtO7XrIb4euLx9WbeHZ9nTc9D
	 0q4ENKspF3zyYYZ/I+VrmUx9UJL2bGlDkfY9RoBvGXU3fN2q4wEIyZP/ENSATWMc5Grpx
	 U3j9gdneU/egt70ejpaY8LJIwhkgRKHw8mAoaZVstvR3U8XQ7tCQ75msCr3kC2bDNiw7F
	 h3/1vP0TiT7hSlDGvbHPTeh5rw/RU5FAQMVlwFHobYz6tU9XvO3nNFoLzXNDieXROZLBY
	 qA3o7kLkbkl1kY525++4ELx8nod2MHDR/cj/b8EP/69WM2fdgZ6Q6KJod2LeL/M3chg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973771;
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
	bh=fLceU1+0xglR72oNmwEmLW+L+lAHVug+FChCHmyLe6E=;
	b=VxH18UilR/STNtZm5h19dTOq6mx/GrNm0BU2mg/2iZn9iQzl2Hfp+pHEQWUqimTDGwkM
	 kLw+DZM5zbvDDcunLyj4WTpFeWigWXQFFcJ16PntJ/l1AwawVtXzEXm9VM6kNXC2SEJAW
	 zHQGkSCavI5JoMXTyYMnEBew7elnrvxfwQ9f+ax5ck911FpsDgIKJhSjdxlmRKieoFKbh
	 d8Fd24Y15YX8qn/T2qKfsTECUwD/r92XEUt8O/HD+A/bisJtpbDM+ae0PaU20SlANMt7U
	 1GKchlMFfkLyIdwsSxmnaLVg9GzKLElse8x9AQ+TrBu5rEF+j7t0ldxp67JqeS7USYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AmZq3V2w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.61
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010061.outbound.protection.outlook.com [52.101.46.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A69606A31A;
	Fri, 11 Dec 2026 07:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AmZq3V2w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t+BzWFfW0q76GRmGCf+upQxa8YfszUuIJ9xM5Eg1c4X+GNDogwaa60hEVCPLLZjaM6g1htiZTIojGAh49Za8a9pDQNyQsjBqlqFRumgqdzKjMpDRcCx8g+LNigBsaeTowJeoEKpaxPGE8T/UWJ5UgLedGOEyVgwhxIOnbm5DOqTeaXaToszNEbFaYQHRYt4PpX4UyVZbKziIW15cWJNULlY7h79ZAIJHY1QsciAtArBzo80h2x3A7WYKV+5+xZNfD0zCLNDwHa4XUrADu6KKOLK3m7qPVYuDl0oOh8RUwAywuYmfIBKrK5VZVviVmo/jhCWk4X7w9kZUGYW7idpKGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fLceU1+0xglR72oNmwEmLW+L+lAHVug+FChCHmyLe6E=;
 b=ElCLjWuAetsGoim9xlqCYqX6fQ/PKos4MxdvlYhrtPvKRP1D/PqY3n6gdr0XWUWlezBmtdmsN5XFJQfhfypTny6nMpqSSrDsMokCloel59Xlq3e0WkvRAIU8sSP8KMGBy8hphRrj3CtvRgbcCajglUx8VdNKDBaHDH7VGyxe+0y1THYqKhdzZbXZQHi5hdmGv0yDYc0y5pxRn0B0DhJ+l4roMN09oVSOlZ0jgvyOTQByp4+tw7pQAzWEEca+e0xOXuw9kLY7AW79FNWSkJZf35m7ptqW1NHfwVzR9/9Adbi5kcM4dFOvhoSqbmM6Jh7XItsXiirWbBFYPomhnG8+CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fLceU1+0xglR72oNmwEmLW+L+lAHVug+FChCHmyLe6E=;
 b=AmZq3V2wp5+HDTraAFRZG+p99FlcvGpqCyjIuVFPxJqcxp7E5WodQFZbqqW3+P8kntgWSvqcZIjLRRjWTWgTnzTASU9Uf7KerTbkxvpcEYOj6zHTQwNQf8hreE+vAuDpTCOMBUbabzk+zXWFgOAfKN85q5W4ocF6urR2TG2s/wQ=
Received: from DM2PR05CA0006.namprd05.prod.outlook.com (2603:10b6:5:386::32)
 by MN0PR12MB6002.namprd12.prod.outlook.com (2603:10b6:208:37e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 07:22:46 +0000
Received: from CY4PEPF000392DA.namprd03.prod.outlook.com
 (2603:10b6:5:386:cafe::13) by DM2PR05CA0006.outlook.office365.com
 (2603:10b6:5:386::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Fri, 11
 Dec 2026 07:22:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY4PEPF000392DA.mail.protection.outlook.com (10.167.247.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 07:22:46 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 01:22:42 -0600
Received: from xhdsivadur40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 01:22:37 -0600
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
Subject: [PATCH v5 1/2] scsi: ufs: core: Support "ref" clock name
Date: Fri, 11 Dec 2026 12:52:22 +0530
Message-ID: <20261211072223.657495-2-ajay.neeli@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DA:EE_|MN0PR12MB6002:EE_
X-MS-Office365-Filtering-Correlation-Id: 71f70d5e-f61a-4e4d-95b5-08df57578dc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|82310400026|7416014|23010399003|22082099003|18002099003|261022075727099003|10067099003|56012099006|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	5yWBIA6G8DA5pknBexBievAtCFkAtFL5r4DJM+K2sTp+D9sXZvOKWh1D/1pX7GcfweCoiUSjX/mvf3HrdgHCzQH5Lhbj1oF9Chel1pLJLT3dxeURJ3iNIDqfnDLGE87pAyrG3XiwFfTyvg1ZwEEGBHC5zlttXZ2d+6Z25lh8oVgxmgtfQe3d7QJt2lRvFmP32qqeoT5hY1goGClEYXkFBZr37wAlOsyEV8La382dGHEpR7AttVdByJ5SIebtH3TQq0YdTRKx5wnsqClkDe7oyWeHAIGU71X1aPWMM7WoOadyOC+7xyAaKGjfHqN6XeP0lfqgd4fOZb3d9N8Dc7DaK88ChpLNYURp+xdSpmpCobPae2L41YmcCGw7/RVfiPcFWjgpTRJoIUNphHhkJjGIk4Hq3XpuBQWVueEqN+zarZlkzjPN8udO+qkqjmY57AcpC856CP8InIelRE1hCcc/yBshWIn89iy/yLUNST6F56sl6CLTQXXqDk6X0S9rVcrk1OrnN/NAm+pBU4bquHRXYbSrtIGwCjm8+m/ymRyIPL0zobBIWh1kQNMVCxUcOCsO0D1GXK1/szlfAxcFu3lQYikQBjpSjJhXbyL9D3HGaz00NdCrfWTd6SfUo7HaBWa1/WdHbCN1Xjb65U6nLU/6osLooQDauT2eLALpOHZYEIB0NLINubgx+gCHx8BKmnxBPsYCe/GtMl5/9pEAxqXiTw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(7416014)(23010399003)(22082099003)(18002099003)(261022075727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	agH8VPWh3LetQS7zUQIXEuNHP12w7rLeIwGP/iQJcNrmC5AyaZKXMSA8h7nh1fuSUv++qFTN13pt+kSRE+bo3cUhXGKFtuLIfIMMJPzvhYnYTsSQnl5iqZkfBsQk6ANDhjmNQ5ALeUS+o6hdRxZJuF3gn6ka0FNPsiVcaWDP+TYV6hwWiL0WoiL8liGRsRqByW7281raxO8u/QxAK8dDEEdW/rW7eRQ053UE6Fc8Jfi5yx0KEddunhMPQnH4VsavlO35sxbxq8LaYeoBdsuSwe5XC0VaICVp3kSVdnswSS1Q6108mL/5YKd8ODTjTCN3VjRCz1c2qctozCGdiGf75qwDXt0r0nEFJH5dJq+IEuGmlCiNOeypXW0zVYKrwOxLpOtPrJkJUhmVrqeNY30C6kn2e5MXBxPTftBCs2m20H1hNHg8yvcI2ue7CNSirh++
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:22:46.1197
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71f70d5e-f61a-4e4d-95b5-08df57578dc3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392DA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6002

The UFS core identifies the device reference clock by the "ref_clk"
clock name when determining its frequency and whether the clock must
remain active.

Devicetree bindings should not restate in clock-names that an entry is a
clock, so new bindings are expected to name the reference clock "ref"
rather than "ref_clk".

Allow "ref" to identify the device reference clock in both the
freq-table-hz and operating-points-v2 paths, and when determining the
device reference clock frequency. Add a helper for this check and retain
support for "ref_clk" for existing devicetree bindings. Update the
documentation accordingly.

Signed-off-by: Ajay Neeli <ajay.neeli@amd.com>
Reviewed-by: Bean Huo <beanhuo@micron.com>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
 Documentation/scsi/ufs.rst       |  6 +++---
 drivers/ufs/core/ufshcd.c        |  4 ++--
 drivers/ufs/host/ufshcd-pltfrm.c |  4 ++--
 include/ufs/ufshcd.h             | 12 ++++++++++++
 4 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/Documentation/scsi/ufs.rst b/Documentation/scsi/ufs.rst
index 06f1b9b4e8dd..871726985644 100644
--- a/Documentation/scsi/ufs.rst
+++ b/Documentation/scsi/ufs.rst
@@ -200,9 +200,9 @@ UFS specifications can be found at:
 5. UFS Reference Clock Frequency configuration
 ==============================================
 
-Devicetree can define a clock named "ref_clk" under the UFS controller node
-to specify the intended reference clock frequency for the UFS storage
-parts. ACPI-based system can specify the frequency using ACPI
+Devicetree can define a clock named "ref" (or the legacy "ref_clk") under the
+UFS controller node to specify the intended reference clock frequency for
+the UFS storage parts. ACPI-based system can specify the frequency using ACPI
 Device-Specific Data property named "ref-clk-freq". In both ways the value
 is interpreted as frequency in Hz and must match one of the values given in
 the UFS specification. UFS subsystem will attempt to read the value when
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

