Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499036;
	b=NGjDLSlhKRVMXU3zme9ygEdzw3i1QIDmB0+B0uNgk9CsWzljRvzz5OqF9ocShniz8cQS
	 jgzf4sj15ASrVtV/P+6CVHrOw8mF4jOR0NBF7zsQ9xGHdfIskWf9xqs2xvx12EgA7h3aO
	 iG24Z+oKCihP1bUChhvqilX1Wl+NrJyVvhegryC56mBjPwe7bv83SypAjtDTJSfNi3GBE
	 PP0cJMrRYRdGZ76DL/SLOYIM0oGmOTKpTuijN+3fDaOY0fQAUE3OUT4HecW/vQ2wadEgT
	 6mc1P8dxMvV9QqicUp6t+B1FJc0mEpDdOfsmoC5sbIUieGhab32moNuahfItMmTW3tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499036;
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
	bh=cIj/2hzJkVMthiVZ2GRS80x5xGYPpPNKqdUnZh8JnJ0=;
	b=wtkDMsgkvNSGG1rBJPqzSaTwmFFnggGzmMz7SKXJNnKMgyfSmIa7sT8+QNhO/9pe7Vbs
	 RTEj6Asjx5BMJ7Esspl2NviRMQ6lKeBErFP/0CXB/a+fvhN6xKNpJzofWzWbXMG2oj51a
	 PyueJH9GalH8bcDAaqATX73QkwUy+cgOytlcNjoWvkmMOVOWo/wt2ixuF+f+9AgwUkotw
	 mUDO8dubjfEuyrgSSZE1j5cVy1/FBBYynrMGiIokuRQdisSUtwG+CRVovENVB9S4c6a34
	 XoiWUnh89keALUwwi1dXy0/UnxmFZyhROcJczMHHi/8xxt9rWuuF1PVu5EJRYXXI0Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SGGNYhxQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.10
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012010.outbound.protection.outlook.com [40.107.200.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0C0606A329;
	Thu, 17 Dec 2026 09:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0C0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SGGNYhxQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=USSXrLN/Zx/yhninl64vBkHoi0pp6wdGNVPhu/MHn4cGOYKP1y68s5EAEdE2D1AZpY6yACb/rRjeTP8Iy1PLLLu+BUsJHdR+3pb+Uq/s6hiEnK74vXAdMiUlJFEJWsYqSltw1tZtXYKbZhp/kHPx+IHuS2/vFfq56C3A9hETMrNytPJo99ZP0veE9C6xPAKSZhNsdwZWAbgzdtbsaEur4tEb4NjnifBzwm64zdhqZ0MIZFaG3qg67j2RgLNQVhNn7Yzy5MLGZNZz1ajyFfpDCsYSSsKrFpkoV1LzfyQ/ZWg8VZeuuQv2ofQj3TyFfOKtEQUkd1AM5ACmFCztHrLiow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cIj/2hzJkVMthiVZ2GRS80x5xGYPpPNKqdUnZh8JnJ0=;
 b=x5vRJ24Vv+6vzFjWxFsAD1i8kg6fD25UbiUSEQvZdF0QkKipwEGMyqB3ECt4YwBoj/nYmGPku6luat8oMrH5rrmra6C4AOTsZVmkM0XO+i9JO8e5yD3i7G8kmOsFyduYROqgxmQkhPRFR5pnJJA8rpz5AsjE769rZRumqiuXnwhQGerXc7x8XD/yN/vaKCc29CV4TdZObR/EzGOITuZNA1pgpsH2hGjfDRpPVlWxeiQPx30l1QK/U2b7XujhGlbM6wVOs9oHMHqj6RYac7tmkTnbcMBxtjR0JoxUWSqjMQdXz/17mwJ+h/3L/yLmImj8qoCgYam9thoQkGRI5csPbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cIj/2hzJkVMthiVZ2GRS80x5xGYPpPNKqdUnZh8JnJ0=;
 b=SGGNYhxQrbgKj5bzRqnPqJ6xThzpIJEhA2mZwq5kE+aAetFQUbJq5m171hr1r4jmZjKqyNvnAUWrUV9L0Q3QmKvM1RUrZ9Jrj+RK1zzHM0QqUk8H9kJ5xJSusNDilQAdcDIG3udp1b8BASuBcyLgOiHxwWV7hL+aViEGCCAXrZ+8v2UbiJ6ZcfOxKwtnoXn0zvSBdB2tB1xobll37qP9VER0/G14DSsp6J8GVeKrBeDu7MhRa7TjXnbZyEV9Bo804PdRxL9ftQWZn2xy2ry9LERAU+y5lfORhw8eZPTj3UJpXCY1RiC6ZvhFtxV30FxQ5CD5Zk5HtOTaujq5QNithw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4099.namprd12.prod.outlook.com
 (2603:10b6:a03:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:17:11 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:17:11 +0000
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
Subject: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration failure after reset
Date: Thu, 17 Dec 2026 17:16:16 +0800
Message-ID: <20261217091617.24097-7-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KU2P306CA0015.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:14::10) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c1c9f5c9-182b-41ee-9c26-08df5c1e880d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|6133799003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	kZhagkonyO0eWZwvsmtq8KZicrEjrt0z0/wyuAJWeRIkcEaBsGUOSEsmDO/BmEdShhtPGOzDXhtUlg0sXIhgATmj0Ey/KhCyA6E+a1NDIAd/FtalKNJhAadPfqSEeZnpPUOYmP/dSYuB+BGIFmDUSEFYPfgs1DzXIlvtWQqg+0YpqzHpKRl3vl0e5Zcp1UGKoIWaS8DW78ozHTbijR5pmgHfze5/O/vQs6KUl/tDAlJTycHjQcmSdHMgYBFxCqbiez2+40FbD/bHxsf9dvneCchAVdHida2RNyueBFQeuVfnc8xtsmxEWJksNypBMjfYSlnX3eQ6GV8ZRlXQ4P+khTw2lkXYWwuOsylOC9/XZ3sFRvYiTgSWfYWw4dXJNTScqr6xtWtqwvlbN/7DA4N+ytFqS4xgh6WgUnTK1Fd+2PpW8gEkUHmG88ToFjQnaNkSzF/nV/nHm3FNTc+xsobb6EkX+AUr8Mq1DMj5yBoYBq2a+VsXVP+h7PxVbIvOk5oSMDdikErIfwWcH0qD8rLA8ZrjUV+ViaWbWQpnqRW74jjRFxoQh+YqHmDBoU+Jc2aAbnKLugXoaHIx3KMOeud45lCuQVsmIMvxES2jDbdf3R2YMjWxDpL11uDMrQKGWimn5tjuPo5YahgfHDLKgi7uQ1/5R0vqVu0PoC1D6FPhyrW8XA6B3v56B8b9r7wAIFD+119NyPVW+cbx6+GKtoD2OQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(6133799003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?37rB7kasKb08Pm5DTaeMkBdHUoPffn5DrCY1TN2LsjvtN7SE1xEG8hi3iSVI?=
 =?us-ascii?Q?A8U04mRUzTJF93cH2AgIj/hPbnzPLrCYya+rWVOjK+pGXolx0nFc2FH2kZc1?=
 =?us-ascii?Q?oKvpB5JpQiXJZfsSklPYcI6mBAc6oHbLs8XQxNNQjmpGiCktG5NZ1bYl/I/d?=
 =?us-ascii?Q?wzfFvqNOPGfkZ297dbbgFdYIuleA1+sbF6YlnIOQcbpVmrxmqkkFttgSq0us?=
 =?us-ascii?Q?soX6nh4oO3BZY93pXog+xt+JpH60ny5PcYd56IplimYeFyv+/yDZBegEx4oT?=
 =?us-ascii?Q?AJSWWnS/fpd5Tu7Rev+cNQolOobHf9y//w850uM2Obir5/yYRxGLZmHeUpYf?=
 =?us-ascii?Q?9+I7fxt5sjgxNCZuwUTnjdNpcVcEazKknU1WDClwHpbyrkMuZdyQP+h+T54Z?=
 =?us-ascii?Q?6yDipy0nB1w7x+NtQm1gTVIYOCvTFJhxZVXQpLQ1X+mOgocpcupGtU6Yh82J?=
 =?us-ascii?Q?boWUux2siNllH9WqQXkzqlKryBgSy20CqJO8V9jBe7nRUCWeWYFYfPWVMEYn?=
 =?us-ascii?Q?RAIwASPKulgW/2ziDK+lVoop7hF/aj7hTkwOYjmgeySVYgTNJuo8m3LooUtA?=
 =?us-ascii?Q?/IkvMqczucbeYRKXqU4IAryRpHXA9M9mD5sFuDX+DtCSk0b5RHGvlIjemXWd?=
 =?us-ascii?Q?GKbc/KpS3VldDtf8d7A6dos9oRJOmmYA5ieIqAMzxbsjTRR+ZTI12dIxULKJ?=
 =?us-ascii?Q?N4sV3pXs/WOHi+gpO2E6I7gCzx3gSWR6ZGut6xy04dttEEejIQT0PaP1AiDw?=
 =?us-ascii?Q?pJ/OQwoeRfdJghhu7Y9FiuMooa4saV9aZOZgyz0kqG8mKHKIrm+1LmDsIgv9?=
 =?us-ascii?Q?SUtStr1oITIPhhgVUdYGIUiveZPH3vhcSEl3mdMUljG6z2OwlmR/45A4WMSD?=
 =?us-ascii?Q?GFR5/jH85dPyE0FiuabXe6cq1U1noynIXftp8V/wiXcV/NF8RAbDGDPnTfkP?=
 =?us-ascii?Q?AX9Pvr1FXHkLVmN730ry9BbA0B4BzjzSu58IkH3NDFJeXTJjCPmfLuvbo3jC?=
 =?us-ascii?Q?kEiWQK5g3PywEcUnsslls0asx+P4CsVLm6N9JT0sV2ZH4i/0RPmhfp/OqZOb?=
 =?us-ascii?Q?SSreH0gMLh9O28EFfO99e50GoaXVdKcXx5IZeaTG2EIwhhBxu7NGN2Pic+vS?=
 =?us-ascii?Q?V7i/wuZ1+j3FZFKGqb7LwP3Km8pzpNHJPOorDlen2qj+TF6y6Oql9F4YuKLx?=
 =?us-ascii?Q?pFySV69BqBX5MkxmZn35E6y1uj9WKlGKumvpqzYUMN9E+SpOyfhGHjPYtBOC?=
 =?us-ascii?Q?2WBQ3PL1XR/OdcpRTlSwS03Uq9L8RazIVgI2mOdfY7z81zVlzlhxqp3UA2d9?=
 =?us-ascii?Q?HwRpCfP0nfJHXl4CavGnhPSPJrpTrC6s4eZwUeqq91j+2MGQVY/jKJThrNdH?=
 =?us-ascii?Q?5AplJC0neY8EmoR3peJinc9wyYacy0PRQRsmAuQv587WdoPnO3rWmFy4v9T7?=
 =?us-ascii?Q?H11CWE3s6xovipJ2wdykr92DhBHeoxPZUK2RjOMMYZeVTy34s9iUz/PDR44P?=
 =?us-ascii?Q?3+KILNsYnPF9VXdMhZSCTsxH39CD1c+t2luV6oQnYd/8707AlPoREwlbYNcz?=
 =?us-ascii?Q?TaezyRAKnSUxS+aoFE1XqIhbOpgVjTYfWYtVqZl8ZvDgFWcoyEbrMljFUGPa?=
 =?us-ascii?Q?9x+j6+85P5Nep9aBE+WYTXVxCz1G5nYNZ7wGC6iZSyS6X4xGXAj/dLj1RZPN?=
 =?us-ascii?Q?DLpiayj4Y3VyWenTObOT/hpXNTUy+pHreOBmZqtjEWkWex5+?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1c9f5c9-182b-41ee-9c26-08df5c1e880d
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:17:11.4079
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xGIcQnlTzvNH+pAXDNkUwugUHd6SyVA7KCo7uuYuLspd+0STjWD7VDtmB/6E75qPZ2LclncRDD5HPxmQ3myOAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4099

hisi_sas_reset_done_v3_hw() attempts to reinitialize the controller
even when PCI state restoration fails and the device may be
inaccessible.

Skip controller initialization on restoration failure and reuse the
existing failure path to clear the reset flags, unblock SCSI requests
and release the semaphore acquired in hisi_sas_reset_prepare_v3_hw().

Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/scsi/hisi_sas/hisi_sas_v3_hw.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
index 15c8b75caa10..d455b43b6197 100644
--- a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
+++ b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
@@ -5161,11 +5161,12 @@ static void hisi_sas_reset_done_v3_hw(struct pci_dev *pdev, int restore_status)
 	struct device *dev = hisi_hba->dev;
 	int rc;
 
-	hisi_sas_init_mem(hisi_hba);
-
-	rc = hw_init_v3_hw(hisi_hba);
+	if (!restore_status) {
+		hisi_sas_init_mem(hisi_hba);
+		rc = hw_init_v3_hw(hisi_hba);
+	}
 	if (rc) {
-		dev_err(dev, "FLR: hw init failed rc=%d\n", rc);
+		dev_err(dev, "FLR: recovery failed rc=%d\n", rc);
 		clear_bit(HISI_SAS_REJECT_CMD_BIT, &hisi_hba->flags);
 		scsi_unblock_requests(shost);
 		clear_bit(HISI_SAS_RESETTING_BIT, &hisi_hba->flags);
-- 
2.43.0

