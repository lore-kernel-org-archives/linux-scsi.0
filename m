Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973763;
	b=0pGVz5z+il/yMTaGACTYR/GJBoAtdS5se+kbiuJOTKuSBt+OYyo0c2V7qWGy4BtgqVil
	 c7tC5ltdKZaU7O5c2l+9h11sf/Yz0oSK7QN/DqkhnQ3OzT6BDM+BtQYCN5VAMWDYAtN1G
	 NggwRz3LH9SHXwCNiHSLA1ErePmH2K2+Yyha7czclfrIxPr9+hjbLwZCDWHfqURT+tJFv
	 34p4ccsmCe7XSR1n0eloNb+0VptJ9HYuJeEUanDVarcXyHz+ByXf21ssohwjTeDbjFIQg
	 5hLthQIPFNB9NOwzE3KkmcZwgBKeIJyOsKNYjq1Dob/EPekomHlK6t2gHMupEmW1L6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973763;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nOKP8K+z7zXLjNhgEBRjmF9Ir5z+l/x/UMWvfD8FP28=;
	b=WZV78Q0gkj9a565ES9D0FLKZ7hSA3rgzus82H7io59TN+85c/Hh36WUgxcLIwu9PzE0H
	 1LsPWYNwoKqnXj2OegMgJ2WbB0LHQpZlCNirnp0u66y/lCXLYaRNh27Z8VlQbAfx0RYpc
	 wNTy6sfYserqqZ9oilXPx/rBIgo2B8YrETgQ4A/MO24kb6dNJgWFX1w54C6uUIqr90f8N
	 SUmS8k03G0qdmrTdX5gN+zu6edXPKPY36c8QoKJHge7WYTvQhVeb2BdW2smNMTreUvJnb
	 vgYi1mbiu8T6ENjb6VePovQEZdoSOmetPwEZmrlNS2KBxs6zMQISRdeQLjZl4UcNHjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T2KA6Jxo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.10
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011010.outbound.protection.outlook.com [52.101.57.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2643606A31A;
	Fri, 11 Dec 2026 07:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2643606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T2KA6Jxo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SvFO4dh3AHvdyCGisWcyitZMU6uiDZqMG0i4XP+q9OJjzRJImgiGRK2lDOEjLt25QJgdAA6SNpGzeuq5PeAb1AiKiLGYPcyDN75SfNcoJNPJBNBJbklmEccKKtHXH6pu7D6SrfpG3Ti+Qmbuz9eHOwt6Lv7+KBvKjRyFUyY0NA1YvCl9S3wcwhNEZ6XmlaHfszVjUdWWPghHzYHh2sxeaXNhFpbAL3ww5y22LxgfDBieTPu2LP5Rqh5pqdfE8EC70ccfeysAtUTAI0P8DTLpSLCxoJ8c4wHABoseOHunPjDpPRhJ77ZYlKEd16J03l+w5LExyqnv4Mao8QQnCTzLLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nOKP8K+z7zXLjNhgEBRjmF9Ir5z+l/x/UMWvfD8FP28=;
 b=thIqobeTOEFeTPKkROm81At3LoqK1dMlOUHudX2N0alwbhVryZFVcwLEATEmremAFa7GcvtMlJY+GLPcpvA6Z4VIJN5gsxRTJ7p3ER/iaW8mrXhSuWj2aoY89QUoIoy23YFg4gcG0TVUXsfsGqA+dnBCBfpD+B9BEC5xmCSRoJlb012FuPCPOZysD9R45NYVRL0gf7xOXzl+yWBSTF2lhwV0Dr/8tjbWNMrc01PP7DMVbYDAF7HxJNdN3StExYfyxvwqsyBqesyFltD4YjwXSEZ/HNZIudX8EugrUXGMzeboX0buIvceBkMHnZKYXABEuqyMrHruInIxEWGW14ubXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nOKP8K+z7zXLjNhgEBRjmF9Ir5z+l/x/UMWvfD8FP28=;
 b=T2KA6JxoCYOXb5YfQ9kNVbAUOLqasL0VL95xdhIcysZ73YQLw7K7uGkDmg3ybvNpE9wRxgc2S7z+UJq75FO8d8igfRqGjj6e60cvCLpzTfNR+23pmD89/GtdyZqWH7jke6nNeJxPM26fA2PTfzJ0XfFo9mYrUy5+/DgEWBuMmAY=
Received: from CY5PR19CA0093.namprd19.prod.outlook.com (2603:10b6:930:83::19)
 by LY0PR12MB281605.namprd12.prod.outlook.com (2603:10b6:404:21d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 07:22:38 +0000
Received: from CY4PEPF000392D8.namprd03.prod.outlook.com
 (2603:10b6:930:83:cafe::7e) by CY5PR19CA0093.outlook.office365.com
 (2603:10b6:930:83::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 07:22:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY4PEPF000392D8.mail.protection.outlook.com (10.167.247.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 07:22:37 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 01:22:36 -0600
Received: from xhdsivadur40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 01:22:31 -0600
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
Subject: [PATCH v5 0/2] UFS: Add reference clock support for AMD Versal2
Date: Fri, 11 Dec 2026 12:52:21 +0530
Message-ID: <20261211072223.657495-1-ajay.neeli@amd.com>
X-Mailer: git-send-email 2.25.1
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D8:EE_|LY0PR12MB281605:EE_
X-MS-Office365-Filtering-Correlation-Id: 20a34f11-9443-4c43-479c-08df575788e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|82310400026|1800799024|376014|36860700016|11063799006|261021121427099003|261021123027099003|13003099007|261009223027099003|18002099003|56012099006|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	K6dweL4wy+GAdQJlxHbi+d1kjbu0ZtKvApqdS2rEqxcEMqfRZ7mldI5WxvFZLZ/lWOpYlqZgLN+MJUZLkooWG1BvmkZdH6pb96geHJ+VTViBhizS6n/wbi9kRIIi/G0ziTTRu5oBwcPty5piExRTraQu/n+BGWI5OtPvYLeEuOnh/QxdCM5bJuX4WN83/zZG4jFYFoNb2mj/d3W5nkByzR58zB6Qok4gnJCWYlMgveDL3Ye6xcTSayPfbkqAAPtObxLHB6oZLul4XbbhDdZTFT4nADpTP/JUxwUfzSHocPamr/RvvOskPtEf6b1KRP/J7u/O3jPLpG+kThiHxMSIJapFvxwGJnNaEIkOY4SQXD5u5wpX2s97aSU5OwBAMXj5vhKPzEuJccw22zRhAMuDdcHmQo1GKeCyhHtH7oohPvE9LnpdXiq0AGafbl1ltPDnupjXEBerEpAgrRA7zVSeHLMR7mSQIQcG8km9DNzb3nOtCi4Fb/9ohFpH1Vm4LtZSC7Ke+swQMLVd2hYSiSTnp/6cU1E/eeN4vMfa74cOxOuESzxFYPDKBqgcXAj5RweOrXJgSyFku1twM+BqyKB4BZvgTPa8gIvxvx6CNt92xPI3Z3Uqq/ZIfSTrayxeZL5V773h3UA6RFi3iX94ZjzTqQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(261021121427099003)(261021123027099003)(13003099007)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	x/iEa+8rCo2fGH4qBsCcNkHkldBpqjH3hIoYJklKO06uOh1Y/019aXigCUOkK2L2cugs1z5jp9bB1h/wIKkFK0Z9Xpoa41aoQyxUlvPv45nXHeOodbY+wNnDfTiTD8LwzqlFmPKXdgItXlzYXMOaVSjUN0Z8Ro50//szD76ftd3y5yL379aeGOX0Lojbr2ilcem/3Pw5dApVPHo6KmZCVEM/ue1+hNi9jPZJD/qaeH/IvBGBa1qzNywhYpgFmDwn3cg4r8tiheDMFVbnfunztbuEGkP1pGmkgA3uGoOk+ufHCFqHH3FhhKjvuyCf7+aRXLIWByHWQ7Ma8EsZpi7Fsu9o2FcAF25w9cy5PPFzhJeeg2AYuVOdcl6FtMCQeuDNJpdWFosUojRjYEXEeI2UUdWGGLpjBagXguOIV3p3tn7dwHk6EghZ1eLNwpDg7ntS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:22:37.9257
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 20a34f11-9443-4c43-479c-08df575788e1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB281605

This series adds reference clock support for AMD Versal2 UFS.

The first patch updates the common UFS code to recognize "ref" as the
reference clock name while retaining support for "ref_clk" for existing
devicetree users.

The second patch adds the optional reference clock to the AMD Versal2
UFS devicetree binding.

---
Changes in v5:
- Document the "ref" clock name in Documentation/scsi/ufs.rst.
- Use <0 0> for the fixed reference clock in the binding example.
- Link to v4: https://lore.kernel.org/linux-scsi/20261208092123.740245-1-ajay.neeli@amd.com/

Changes in v4:
- Explain the motivation for the "ref" clock name in patch 1/2.
- Drop redundant parentheses in ufshcd_is_ref_clk_name().
- Link to v3: https://lore.kernel.org/all/20261127042649.1449496-1-ajay.neeli@amd.com/

Changes in v3:
- Add a helper for the "ref"/"ref_clk" name check and use it in all
  places that handle the reference clock.
- Keep the reference clock optional (minItems: 1) so that existing
  single-clock devicetrees continue to validate.
- Link to v2: https://lore.kernel.org/all/20261125092351.2807658-1-ajay.neeli@amd.com

Changes in v2:
- Add descriptions for individual clocks.
- Use "ref" instead of "ref_clk" for the AMD binding.
- Update the common UFS platform code to support "ref" while retaining
  compatibility with existing "ref_clk" users.
- Link to v1: https://lore.kernel.org/all/20261111043840.906301-1-ajay.neeli@amd.com/
---

Ajay Neeli (2):
  scsi: ufs: core: Support "ref" clock name
  dt-bindings: ufs: amd,versal2-ufs: Add reference clock

 .../devicetree/bindings/ufs/amd,versal2-ufs.yaml    | 13 +++++++++----
 Documentation/scsi/ufs.rst                          |  6 +++---
 drivers/ufs/core/ufshcd.c                           |  4 ++--
 drivers/ufs/host/ufshcd-pltfrm.c                    |  4 ++--
 include/ufs/ufshcd.h                                | 12 ++++++++++++
 5 files changed, 28 insertions(+), 11 deletions(-)

-- 
2.43.7

