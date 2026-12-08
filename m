Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721704;
	b=RYFO9Lhq2N+ArU3o8RSnItrOLsfsMEAR6WfIbEswrPFT9VFvN75p814MTSKqYwTizrUP
	 lVUqaSTvbwXJKJUt2fPMiTP26olKIZJqV++BkxsW82MG3scD+UB0kk0+cnq5XAp7WUr+S
	 mIhYxHseN+Ac0V+PiNxNpFVtp1ycdXlFMBANFxCZrsEGLzgiRVOSXZjIPxt5b1XxS9W7a
	 YnXbeoVw+2aZXohl1/hRLZsW780Xv/hoQa4dM0nfclBpC3PaAoYsMdC8fIqApIqkKyKlY
	 z7Zvhv8eSj86wYiJGpWdPM4nZFLsm3NdX0E14hQq2U3bhbuKzV+jnwAa90JQFvFQWrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721704;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=NHGncm/RaCcvm3zk6SbKkBc756NrEF2Pf/65TJ6AMa8=;
	b=tMMchWaHKViwZDmIoWRSS85f7StxCqjlwca4DXNw2CyA2e5n7Ae71GmVk23u6ONFU42R
	 3Dxn13pAWyJZHfzoXWZBbxhDHWX7m/TdUyWgCuGx6dkFSykglgaXzx+7b9BPgzpVevaBU
	 s2O0dbio4cENgMxsFMUY/s8tlpggfXgqK5+5wK0+ZT62+06WSoNb0ToClVvOO8hva9Nqy
	 TXx4Ez+kSam58IKOikPsLmi30fI2FTa6xIrRHYLjBgGBW78ywuEjixxBfm/KYKJBF2bVM
	 vUz4/Z33tgcubiHs1OAxZcbz+Gx3Zngv10r2BEC2BO59pQoStH92CWcR4ltsxvzieyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hVhPvb+m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.38
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012038.outbound.protection.outlook.com [52.101.43.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337AD606A330;
	Tue,  8 Dec 2026 09:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337AD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hVhPvb+m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B6c7h93y3iCLe1bXE4lefS+wiq+I08ShIhDWxL+C2YCBETkrUw546KcZaWWkUMl3kVrL4lR4RTHkbUf4XiJX6PAqp+agRkO4bS0UJlZ6CexvCHwC5xmmb1CSWqOBESpjxkcJ2RnxinP2oQSISX4tuPL6VENOgZuE7/Eav2NWJ4ZXZmOBIxyHC31ISBGRwVlnIu9nRF3mf8GCk1XMAcl3R6HgN6Gkl34MYuoFSeMVq6HAXoeH8ey+mcHraZb1hf81o0to3hbSxpWRqOUGC0rfJhhUJ+pGEBUpRxsmt7b3sBCVLjXgbjDbc6Rx5mWGJl2TxhBIeT1UefiCmcPTJt5fWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NHGncm/RaCcvm3zk6SbKkBc756NrEF2Pf/65TJ6AMa8=;
 b=D0oA5wnso/TxQ0Aalo2QTAl9AEy1wNOgIuE5fbIHBly4oMmnChSCn1RUcbl5/S2MnetiNYe+eq56hiRogCnazpFFqCWNJXVQBO+Ff8iKKTIR091MtwKxwEPy/gNYbW78eaNEhlfAKD9Xn912uzcjBMSuzOJ1UzmqdhP6a/aZM5eBpomQa2cSK8Gxn0n85+kCqPRO5k69FcU17ObZMJQ0VVkix8F1B/kZgTtNFT8UnfcUReM7rj64s8Ge8zpHmyMpQ/qlW8QftRReKjq0xfrm/XihZgczT4z/YTPdK6h18h8IlV8K3wcDq1ZP+wRMWqoSRNoVNqllTi2VcZ/8Kav/3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NHGncm/RaCcvm3zk6SbKkBc756NrEF2Pf/65TJ6AMa8=;
 b=hVhPvb+mQE1iuJ5nNFHEjKz6asUsY82panfi4MMbV0WuRGuokXdnha3Commup/NHSQYN4IkN198OY4q9okV1c8mkcxSaq4BMPwYAj2/3uzrfkyylLfQcmGXzHsro7XirYWNYcHpc9z0fohPs6jYqAK89EJAz9Vuh/KuKKBWLqg4=
Received: from PH8PR07CA0048.namprd07.prod.outlook.com (2603:10b6:510:2cf::19)
 by PH7PR12MB8777.namprd12.prod.outlook.com (2603:10b6:510:26b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:21:34 +0000
Received: from SJ5PEPF000001D3.namprd05.prod.outlook.com
 (2603:10b6:510:2cf:cafe::40) by PH8PR07CA0048.outlook.office365.com
 (2603:10b6:510:2cf::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:21:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D3.mail.protection.outlook.com (10.167.242.55) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:21:33 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:21:33 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:21:32 -0600
Received: from xhdsivadur40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 03:21:28 -0600
From: Ajay Neeli <ajay.neeli@amd.com>
To: <mkp@kernel.org>, <James.Bottomley@HansenPartnership.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <alim.akhtar@samsung.com>, <bvanassche@acm.org>, <beanhuo@micron.com>,
	<stanleyjhu@google.com>, <peter.wang@mediatek.com>,
	<can.guo@oss.qualcomm.com>, <sai.krishna.potthuri@amd.com>,
	<linux-scsi@vger.kernel.org>, <devicetree@vger.kernel.org>, <git@amd.com>,
	<michal.simek@amd.com>, <srinivas.goud@amd.com>,
	<radhey.shyam.pandey@amd.com>, Ajay Neeli <ajay.neeli@amd.com>
Subject: [PATCH v4 0/2] UFS: Add reference clock support for AMD Versal2
Date: Tue, 8 Dec 2026 14:51:21 +0530
Message-ID: <20261208092123.740245-1-ajay.neeli@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D3:EE_|PH7PR12MB8777:EE_
X-MS-Office365-Filtering-Correlation-Id: b889b85a-d155-4369-d83d-08df550ca6f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|7416014|11063799006|261009223027099003|13003099007|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	uCB4mtYtmSObR7konzded/NEMAQQoKvi13Y2BB5Kruu3z1LbCbSwUxyPy89XTv7ow9vnSd6QwvJr+qyVYSrVUbtJHRNuUGWvGepSfcDLwF0v/ssa/srECjhasfV9fOe5KD4Vwv2ahynW+PxRVygOdj48RhXrqtGbbDhbAIRkSsuYpzpy/chw+0sPfGhz4Tw0mk1NeSf0DR8TZWwyuhv5xdvbP6Cn42sORfRSaHr5Ko8ju9ef3XO2HUQzZPzTRwZoi+PtPUIW0rsgHfdlp1EjQrDffd4DCoFfD3j2iTRxDEjVttma2sm/0v1b72+tbV+r75qPLq/SvjJ81MZPuQN81GDg5UzTKnBFaIcDu1rY8HOJW/RN99RyN7O7adF6q7zkPR0nhhHSz6NzD/jwNooL07ufyojc5tcuds0z72Q5q5++/PWOLk2j69R+830ZnY/fsnx0iuMpwbbmcg5JoEXgZ1CgZlQ9WHHFqUfu9hscjEUmSoT0kLrUHGSnqzfv4HKaLy//6KDYtfSVnau9yZBPXCTHrpnjNfWzYn53CsOXAHqbk0rbzPkOBfUVSsTQFfkJgRIIFd3mgOpUig3c5tPcyY3Ju/3fcsaNf8TuKFICw5zERHMDM5eVhlUiC1OXvbUizxR+XuMxjGNI8Tp79QTt1Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(7416014)(11063799006)(261009223027099003)(13003099007)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GBbVGq/3m9bRD35tsmzWatqNPGzjOpv8MKE2AhiK3clm0InkpoyAW+gx/5uO2RHQS5qzvYJEZS9/vWJunkmWt40HGAXeIz5/MQIe2HSTbZQUKDZu4JsmKGTsQLmpYrljLHIYISi5aVpdmWdoT9Ii9kJKEzE9pSu7yBpZ+BCNlcIp/uiwntmr9PnylQiV65zw+TAvHltFUMfp8SNnHHqYk52kitzr20+sQvJeSl8XXwwMgcFPg1FO6hmeNMaBPpLQ3kST8XBfo0aUN9agRkAw9lQWmMVgQik6gPaHrApsK+5NGT48+19/tgwW9yulgCTrtY/jJ+qxFgEKXwqLOd9G8DZhuTSySlLVT5cE+3XAN1oljulqHet7bHCyHUm6nxAEWy/mpw/fTjnDj0qC4y9Aoqwx+PNzFzxDKGY+L7KMgZpiaYBgQv8VUYpG6Gbqy9PC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:21:33.8368
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b889b85a-d155-4369-d83d-08df550ca6f8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8777

This series adds reference clock support for AMD Versal2 UFS.

The first patch updates the common UFS code to recognize "ref" as the
reference clock name while retaining support for "ref_clk" for existing
devicetree users.

The second patch adds the optional reference clock to the AMD Versal2
UFS devicetree binding.

---
Changes in v4:
- Explain the motivation for the "ref" clock name in patch 1/2.
- Drop redundant parentheses in ufshcd_is_ref_clk_name().
- Add Reviewed-by tag to patch 2/2.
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
 drivers/ufs/core/ufshcd.c                           |  4 ++--
 drivers/ufs/host/ufshcd-pltfrm.c                    |  4 ++--
 include/ufs/ufshcd.h                                | 12 ++++++++++++
 4 files changed, 25 insertions(+), 8 deletions(-)

-- 
2.43.7

