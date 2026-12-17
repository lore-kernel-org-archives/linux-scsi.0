Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498999;
	b=k6aeWwB6i2Wl5jFVWqS2ilsngzEquvx7EL6cDhtCaBfKO/Zit/43l3HluWhnH0n9UqG2
	 2gFUT0ZEPTdwJh0Uw1IpOShvfmf0Rdytd8aKGbSUfGeyrX9wEoYG+FMzr1hskbSkgYaW8
	 oCwiirZEoNcWRsd1aJUEwgsJm3QvKjpGcwL38H/WCZQ1AYOLRmnLAxb8cZsYlES8YNSPJ
	 V/9YLvc+sBKokXH1UeBGNG30ZECCM3k+GcvHHyc90dI/06jAssd55qDvJ5gr5pFv0i+PF
	 XEYyn6bD3gzC3DiF9ovWUPiwHuKZMUpD5V+67KyvrwFJQ8fYpnQ/bEc5jtHIr6sGkzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498999;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ouDbaRDBLD6j0CQEp89O/IW45mdDIy54XMe95x5z9EE=;
	b=aKVn6mf6gSmqw2TRCwnav9JdNDNC6kqRDSFB/EljxqgwsNb/fhsFsKCFU/qPG9WqsBJT
	 6I9V50fBH206aK3x2sV0iFqM0lBn4ZICvkCWThV36a3uqjruGEoFoHAKz8LIBkBy4vkwt
	 wFDEf/HIZz42YJkeVpof2K/tIjvbuOuQUxK6cpqErP+UU+ro3w3eGOgY5i3nKhzBCo9Eu
	 yRu8oCmII8R4hv48H8v05sYzQ7NMl8dqupJH0f5wSRaea+1R5NzkIBgl/EO3nBH5qtscg
	 vTHpizHQcLEk/H3DI7PuT7o3SjxOwvZoIzR5/QFo0ZzfRs3yyn8Tf45FxQgxksU9b/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cciYY6zv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.4
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013004.outbound.protection.outlook.com [40.93.196.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56233606A32C;
	Thu, 17 Dec 2026 09:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56233606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cciYY6zv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MauZSWEFUTbqG3Bto86w8Ifj0iQzQ4B/5dl4JRU+W0GtMlPZ79w2n25GqH8b098VQ53/6jziPCs8uYyWFxzp2iP8d5eEUHoNm1MM4+HYdsQrcZmt7A4lXoXIpjV9jGzpcYZ/1FD6vIRthO0Smky2SnzGTcDIDKfx5VpD0Y2ZDGpCAGCQvQvTCvhyA0hhMc4iwg1uV1RopUDUneYkEjGHHzh0L6+lrfH7JzrYWLwSpLffghGjJdkKZNMGP4ku8pzXXZKPcWly16QKs488sWXbL0nX5qr0aeIiw/Bgsjyk08/ienV1yYjZTRgpYdI0a1BKF2nopmq+uu8VZ84/Gl9hlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ouDbaRDBLD6j0CQEp89O/IW45mdDIy54XMe95x5z9EE=;
 b=ah3cxR+m6mxJq9oxhw3M7dHh9r+y3MetvaxYEW1BRpcdzt8hyN3jX1/lpInyaknfAEqQvUzgW0f67ZqAV4pTxqJqw70OLdWjOouq7Bf7wrnh54J98z4ISVwed4LPgXO9sfZXnih+bfi1EmkY5joNyvRTZ6Rxsz60T2WYPgaNe5w0nJliLGHhHgyU8wwhz5BK8CSjzXqK2wtXHFgG88LPsYo28sLotXAzWitGC2MBhIgoXcBifuHQLcSDARkf+uMXf6CICVDzmWfYGGW3P4xooc8ncoqRnzsXvtNEF+1+uzs/+ai2aJGCttYAnE8ztRFECNDT3nbku+/wt7Mu86miKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ouDbaRDBLD6j0CQEp89O/IW45mdDIy54XMe95x5z9EE=;
 b=cciYY6zvfO3KALk9myzTFYQ7bdyoMqcYgwx4tfVhKYYWfqS8hRFvUHFwAcIlylj79aKbTEfT0JyYiGE7Vk89acz5Nyal0G+YX9BD1QU2SdHBb83UWYE/MYf1kxAmmbDHA4J6pdZ31aXxqqupPdhlyFe1LgeSM/VI9my7wCmgfxG8iOhW4KAG/PwONm+Dw3os8OFAXslTxzjNSB8iaeE1tJIUC4UH2BeEOU/wl/3VIh9AewdmC89udsA/qD3vettkvH1GSuqd47wFh3BWhWDrD4EUbg5+4YcU1D2QSbghErZaQ55zZ04bNtxWgS6ZqB1wndpx7f3PJwDlVJwz3jH/CA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4099.namprd12.prod.outlook.com
 (2603:10b6:a03:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:16:32 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:16:32 +0000
From: Richard Cheng <icheng@nvidia.com>
To: bhelgaas@google.com,
	dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com,
	djbw@kernel.org,
	karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org,
	yangxingui@huawei.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org,
	ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	qat-linux@intel.com,
	dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com,
	kristinc@nvidia.com,
	kaihengf@nvidia.com,
	kobak@nvidia.com,
	Richard Cheng <icheng@nvidia.com>
Subject: [PATCH v4 1/7] PCI: Report inaccessible devices during state restoration
Date: Thu, 17 Dec 2026 17:16:11 +0800
Message-ID: <20261217091617.24097-2-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0026.apcprd02.prod.outlook.com
 (2603:1096:4:195::19) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|BY5PR12MB4099:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a6c87ef-12a1-4d6f-552c-08df5c1e70d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261022075727099003|261102130727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|6133799003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	VQ4pe6DBxsgfRxHoR7/s+EEqZfg3UHcyxvoFzoN2pkTJ3T0kv4CGY5CX90A2Z6H7f33ATJS/oioQGg4UO2nXp2NATyxNiKGfOdSJyhBKc8tUJj4gRCYBgLewYFRRdDFlN7JqpjAJELh8qho+49QIcrRrtNuD5fWGF6WZQsCN3X43JfjbKBDJjwqzbxQpjiltG542ajgu+m2KTGMPkGRZka+XSfB6DEuck7XwPGeNI4CmoSkZt/nNOH2wbgHMaFhTMzmkHZVZBgstKtpfaqOWTLtm2n7niVSTqeHQ5Hf5NrG5E+1qUOhtT1eB2gaGJlY/92nkTCXDO/r7GoH6QxqoMyeqKgj4pPjkOl4mYmI7uYQC9rVa4j70J3MFbLtnPxbj8qn/DUZZX2++00i3pWycgZsaU0XTW9JviXJw9xJNjNixkxHcLhaSWwJCOQhQM74+h+J1q6m7qQ6hIdQVePWiG0E72rl7m39JMfN+nfPFn7dJaEK5EdzftfIcDLOW1gG7X9XGvNS1OsbZ0qeyL01K9dAG06EhX94A80ENyHE3Mzn4a6B5gVMfnTh5JNhEl9tYWA7grdAiJlHBiebTVUslYtIUPqc3VKXx78p5h4INn0idHmBsUnHETUc3OvamoMzRSWvsdU3JPOkHELt+4FpbT5oQC0iWUfZxm2VBBbOiynnGLZRlLhKqs7rtBJyJNZucFtIzuAXidUGM56HXYExaxw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261102130727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(6133799003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JoUNGAyP3X6HowP0Wk7t0t3gsAxEXJQSUsoyEsTSVAjdb2/OUws4DhegMUyp?=
 =?us-ascii?Q?LL2yj7oMu+963PqFI2FzWaPyJY3TEn6XFPb82t17MMu8GwLC2wWLW1Ebz/4z?=
 =?us-ascii?Q?2dIrC+4u2dob2bKUrz0qMxky61WqSWPO+WTtnUSd7e65uQMyZI1bzSLVraJt?=
 =?us-ascii?Q?dukLqvfTS5WqvZ3QenDL+e8ggM1TC7dsFLREHqZzfbdjVaLaTFDyiDhf+sFo?=
 =?us-ascii?Q?TQfyjaVFdv5ubRxDu/gQax1g7g7Jld1yTHkj29zlOdi59zEOg8FgHPQy2uQP?=
 =?us-ascii?Q?WeTAHe7ONcmVOZ50StXmWV/VZRlZdqQU1f+H4/rnE7mYdAed9C5DVIBfA5xM?=
 =?us-ascii?Q?kDPUV322DgarUwr/jcBFwNbvk9iJbgCHLWJvGrz9DqF4MPkEeTn0pz59He/x?=
 =?us-ascii?Q?lq4YYXIw0QVdT37PDgaPYyksfrol+B1IISN8ExMlXRTd63WEREXD7Q0vx0oo?=
 =?us-ascii?Q?HlMCOZ3OaxmR/kqndygGzCim320k7VfeKHowtLVrsWD0Cb0J3kjVAWwxCstL?=
 =?us-ascii?Q?nCMUfvwBp/2xlDYdUttJ/CfFS5+rrSVR5vLRPT2wpt5QZwxOGfLt+8kt9BL0?=
 =?us-ascii?Q?F2TBvSXuhrv/ZhLzmsvxwT40cljH94LP2tcNDlXwk5NmP8zOyytZQWj0x4+u?=
 =?us-ascii?Q?TOq9kVjadAOlXvHXRAGq+tSkB1Tkj4N4LSiGh6W5LwPStzOmhQt9Ex0C5vf0?=
 =?us-ascii?Q?MoyXfx7VEU08fiSdwBmNz2H3U62VTOIgDwg6HC8/5MFAYZfPBMqe9CmsvNPd?=
 =?us-ascii?Q?DRTvXN59JhYevTbWQWPVNt4S8mMGyJJpUlrxbvnOk2FTegS8JI34xch/gYMz?=
 =?us-ascii?Q?qby1qxUA2jc4YHx2u34hii/3LQ+aQXIhtqAtRxMqxiFAmE7JmAzU8VDH4N/E?=
 =?us-ascii?Q?sNghIiugGikNOatkFS/Bebhdu55zPEBFR4YcIg1CUdEE54V2T0bQ56QJKGub?=
 =?us-ascii?Q?viIidNqLWav0bXEGJzlFCGbAXP3ootzIWaHObgpWLr8FUMMPML8cQJVxNtKn?=
 =?us-ascii?Q?xYYgQHeyzllWKpLKNQxb6WJVrjIOCTgFvXLoQtj4dvkS1NeoKWaB9w+BGfcm?=
 =?us-ascii?Q?jhgyGAzDM/P4gf2AlpQctdOeeOrtuMTtE5jCbvfxo7qNc4gAFQGegHB4SYW7?=
 =?us-ascii?Q?mMgFi3sMt7NkBaM+jfo32Ze/Wpzy3C3I1g590lobg4WmMlEQQGYZ36Fu0RDu?=
 =?us-ascii?Q?vgwKOtBlOS6BjXjq48durLNhaKkfN8uypm7oprPC0/oD50HHDT5wOwMJJgZr?=
 =?us-ascii?Q?jmAmiKSHsQbnUb4LOZmfrki7TViy3SNXxIhN7qafMyBqTLG/44/IqcNdqqij?=
 =?us-ascii?Q?NhX/gyE3NNO+SA8zU4aoFHCsgjMipBpnJpdt/aVqIB0ywtSwsWEZ3JA1uQcr?=
 =?us-ascii?Q?u4HqemrcUN5rTb9hh0Ae9imUj9QVSn14Tf4gLxx9JwdvwNndfFBeAne0RzC4?=
 =?us-ascii?Q?r54no0Y/RgxPf3U9v30T/V9XArULsT78mdC9iij76yNNahRlWDaZNja8Js4p?=
 =?us-ascii?Q?nXFns5h+oDuZQbw9HF69GE7s1L/w7HkS8StZstuWCxyao8Tz3KFnLQAhhrnD?=
 =?us-ascii?Q?V36V5m5I8aSUSPofU9PQkLZYChJyh9ZpTsLWaAGG635p9DBYFO16NEOX5RCr?=
 =?us-ascii?Q?6v5SEL8WcglktdTDm9A7DYFdv65IlCYQuHiKv6Lm6pUL1v+i1KE3gMZKaNbV?=
 =?us-ascii?Q?xPbiVDbJFmLPFQ8E3vaQEHcqMoxXa9KKCMVs2Iw8nwIxDZCY?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a6c87ef-12a1-4d6f-552c-08df5c1e70d2
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:16:32.4288
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xpuwkangeulRMcrtLI5eVEecSXOVzVkMsDxgJr7zc078PNYlY+VVQHbvraxYzgoY4SR/BKWuXOOoyWPX4biD+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4099

In pci_restore_state(), the origin assumption is that the device is
accessible throughout restoration process and the caller doesn't know
whether it fails or not.

A device can become inaccessible at anytime. Continu restoration can
trigger additional errors in such case. Plus reset and state restoration
can fail independently, they do not guarantee the success or fail of each
other.

Check config space accessibility before and after the restoration.
Return -EIO if the check fails so the callers can decide how to handle
restoration failure.

Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/pci/pci.c   | 18 +++++++++++++++++-
 include/linux/pci.h |  4 ++--
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..ef274cd4e48c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1880,9 +1880,19 @@ static void pci_restore_config_space(struct pci_dev *pdev)
 /**
  * pci_restore_state - Restore the saved state of a PCI device
  * @dev: PCI device that we're dealing with
+ *
+ * Return: -EIO if config space appears inaccessible before or after
+ * restoration, or 0 otherwise.
  */
-void pci_restore_state(struct pci_dev *dev)
+int pci_restore_state(struct pci_dev *dev)
 {
+	int ret = 0;
+
+	if (!pci_dev_config_accessible(dev, "restore state")) {
+		ret = -EIO;
+		goto out;
+	}
+
 	pci_restore_pcie_state(dev);
 	pci_restore_pasid_state(dev);
 	pci_restore_pri_state(dev);
@@ -1905,7 +1915,13 @@ void pci_restore_state(struct pci_dev *dev)
 	pci_enable_acs(dev);
 	pci_restore_iov_state(dev);
 
+	/* The device may have disappeared during restoration. */
+	if (!pci_dev_config_accessible(dev, "restore state"))
+		ret = -EIO;
+
+out:
 	dev->state_saved = false;
+	return ret;
 }
 EXPORT_SYMBOL(pci_restore_state);
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a60..f4c86ac3dcfa 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1528,7 +1528,7 @@ void pci_unmap_rom(struct pci_dev *pdev, void __iomem *rom);
 
 /* Power management related routines */
 int pci_save_state(struct pci_dev *dev);
-void pci_restore_state(struct pci_dev *dev);
+int pci_restore_state(struct pci_dev *dev);
 struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev);
 int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state);
@@ -2213,7 +2213,7 @@ static inline u64 pci_get_dsn(struct pci_dev *dev)
 
 /* Power management related routines */
 static inline int pci_save_state(struct pci_dev *dev) { return 0; }
-static inline void pci_restore_state(struct pci_dev *dev) { }
+static inline int pci_restore_state(struct pci_dev *dev) { return 0; }
 static inline int pci_set_power_state(struct pci_dev *dev, pci_power_t state)
 { return 0; }
 static inline int pci_set_power_state_locked(struct pci_dev *dev, pci_power_t state)
-- 
2.43.0

