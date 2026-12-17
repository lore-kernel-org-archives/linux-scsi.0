Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499012;
	b=EPftQXdsBFEitgO00+fTmTUo1MBZyL9lf6o6wq+IeQoJHPbIxsdJrWHGJjfuIa5WCZ/b
	 lXqQXb9ldPNzDvHPzoPbiSDd1yx9Ya0HNrcypJGpW55ho+i/0qJQ07PO6y16VR+fhJHOS
	 qsMyM2TizbpRcX2XTPcjEvEKwbMBC/s3UdVpT8AMA7EzqM60qBwux6a6mVUqDsOKN8ybo
	 9wgv+fJnPWFK60rmbY8swk1DmSk/VNy/E7dYfY2wdSZQ4MXwsOR3D0CCrilJ9XXiiYlTI
	 uofbMu0IQPeqrr6mS8j2KH+Qqg2zi0ixGz4U7jliFqLX4gaDp+hjOptFakBqWXRfNAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499012;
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
	bh=EPL7zurWYzmCpsXwJuDEkcTH4ZD8TjkCWVpbsi2dtgM=;
	b=kTYlPT90lEeCWHPwUkMcebuLW/9csnkfRJbS1036sDjNcrpmRtGT4UFOwPNOOd+XOFAZ
	 oaPLwqWSRR2svQ/MfsR/2ATmOCBDjdgkyAMUcCF/HnSyt6YZoRhuMinMypR8xOx8ubpH6
	 M7IjPCBhVhOugiSLJD/B4tHjtgrZnKyrZ8vrSZkEHQNgwZwZVTW2+7kvoebxOvn7P69PW
	 OkFmH/mzntWpeWd7dLdwRLvK2zQM4eLtWRFC9l1Uklua/tUK9bp12jMt7yag7EvwFsC+e
	 uRPWs3F0nKSvaTgJfTuinzp7eUfQgRcDOerYL/ALfl5LplptGy9MnFX7/wlnDCSNGxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FVsfYc4R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.41
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012041.outbound.protection.outlook.com [52.101.43.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5F7606A31D;
	Thu, 17 Dec 2026 09:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FVsfYc4R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K3rR86403cj5ji/kHnUegLkrI+2y6s7M7Cw9nJ2HfvCqO0CUPkptwJ5LEcb9sVenoaQeSEi49Ucm6APN81JW0kKppzb80+E9wK0HoKgrEuXWq4W1M8Kg36wuHikaoelmUAmFIBaE4JsWuR6U6YujmupqA12V1IAzb+Wi1V/mNt1zvTFrKkj4QZP7mDx4SxeK48B8eLlldPc1WJBsmgaFGU5kIyClMxRo5Ni+nz36nriM+A1/b9mJrxPmDeIZfCY3cpdgDEjjaHw5h2LWBWU3OUfbO9qCkpK5Tqn+oAx6I+AhfU6mPp4taKAAYu4JAJSOjx1iZ3gadeY37oZ/4VaneA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EPL7zurWYzmCpsXwJuDEkcTH4ZD8TjkCWVpbsi2dtgM=;
 b=nbr7m2sYjjYQox1DZ9+HGCwNuxh3ojzTkBpFa7Tsy7Jg0pGTIjIq48OkcKV1mGtNY7N+y7T2gVa1mW0VjELPX8HzT1dNFnhhjaL098cc6ZnXrfC8/a31+aXM+f/POW+W0zJCOl4QSFON8sMLknOgYy1eX3C8nTRWKBgLFOYrVxu07aeLtxHhMSkrVKbKW779nw10VMnfUc8NP/xH91Izwi3Aj/c3osijYUqy1mdGwath4w466vyjBF51b+DBxrnjQzWluyN32whUCxu5BxgdhPOV7x7xC4RxQZyEDN+eKhXKprfVYYKl/1CZcGHiryTffF44I28mkbUkYuWjqys1Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EPL7zurWYzmCpsXwJuDEkcTH4ZD8TjkCWVpbsi2dtgM=;
 b=FVsfYc4RwGwQc4D8lLlhyOK4gZQf+BUFS3COZVrbu0T2x5byPEhoX9lhnwGVt1UyQhoAt0XbFoX1u9vAfccY4NIkgqlEXTHGAFA9QbcbfWPVovJGNrOcJ5KWc++NSL9ZmqmyYknkeXSk7vdpnMfbFsRfscD7JrQEH4MUZ/GigU+SK74+0/fpYvzhDU5AkbkHDZSEJWxbPcqNjDDdorsjGouLlpRWOT76zxMOOtSpO1O4p0vA2XRFzORLipycF9EU9WAHYx+W/DYfG4GqLBdojbMlu0LwhkjfIg+sYLBBA+HBYjuZGeFjQra4yIsYpzsmPQ7IprMMlAcd2f21l9pX0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4099.namprd12.prod.outlook.com
 (2603:10b6:a03:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:16:47 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:16:47 +0000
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
Subject: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done() callbacks
Date: Thu, 17 Dec 2026 17:16:13 +0800
Message-ID: <20261217091617.24097-4-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KL1PR01CA0153.apcprd01.prod.exchangelabs.com
 (2603:1096:820:149::11) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e6283cf3-06d6-43e0-7fca-08df5c1e79b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|260925022911599003|260925021911599003|56012099006|260925021311599003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021135927099003|261021121427099003|6133799003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	c9998RUMMvQzCp8zuZtwEaSKsFccXargiz/gemF/W/TDcAGcwrxMyZRQjTEz+GT5dXuAM3WRVoylrwiuuU2PHpoSm9cPj5MKfrcl78+Bgx4pvv4Qs7ONAGGgR8WjS061Xd5nBG1tL4ELPqmSk5ejESMvoYdQocaIf+4iwIrifG1rB6joq/RlFfvZiyrl9LjMEQWoyMwg5orJchamEpMLb4lbOqxj3imRBzy+2kBgxwacbauPXgtReW+4IomrrQWawjyjlZJOZWbxgvePCXbZf4MwFbIq0wiKBovoYSGdiTtYyC/JEu5/zSPFWtUEeY0V+IAcRvjgDyZGtuW2WXyU1tygLp/gFGEqXWzAnsAL1+dJ+g5VMPQulwJyxELiXJ4aEXXgi7Ls52VqMgdyGyIxtrZwokmOLGQ8VLp9O5VRX/qsH+GpubzAn3UFUtxdIiG5Myd1RkdzhSr7tmzzBnos/kvX5uPDsyF/uIMilkaTFifCtqhe76FHwZR2tMUO2RdM+6rDi40euCnw8k6X0qVRyJgFcFpS9nQwSxUOPxtgw4gwBMuxQLbXpZwrHpGhI9EZOnDuAt4bwMpE9bIo54AiHotPmw5tULzgSFAmBJXM3D+/GCl494XSf1VKtLgV02WfHFt2r6Z9AvWEv2E0XqkHFQmNmRC6ZvmiXWrIwZqlaDoWXjmjSDk6edsoBqGbbB0eZ2MudeTpMGYCmsybY8FnJQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(260925022911599003)(260925021911599003)(56012099006)(260925021311599003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021135927099003)(261021121427099003)(6133799003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kYxsxVj20Upw+g82o4wkDg1Xp30WEwUy4VNZyaWHbl/ruYNfDFWEPhw48Phe?=
 =?us-ascii?Q?f7NYqyWdBWl/LUuF5ffHuTbdQcwATGL8SDnjQjeoOuYQj2WveNAH2kBfDY0A?=
 =?us-ascii?Q?LJDz9m/z7RSCiS0ot/L6ho8vjMBJYj1KjvI3MqFzM2CjKWtvahcrz/I7H8fS?=
 =?us-ascii?Q?lZU6YNZc6tFVRDTK40CJwIFGUHFYllw4/YjCu/Gf7fF+znJqrdUk3duJNF1Z?=
 =?us-ascii?Q?lMFmR84eBx6kKKDJHJfzP7MpQzZJlOh3r6wYKeJHgNm93DHH1GURVioWCC/E?=
 =?us-ascii?Q?MvLgfXMHgMokHOrWz9bgyhyN4D8vkV65IN2FXEab1ycXrJ0x1rEyh4n4bErq?=
 =?us-ascii?Q?QfyWwECyDuvZmsvR0flW8l7hhrRP8IJ9hFtmYxpqUV9jJXJdS36dnzlTnVfp?=
 =?us-ascii?Q?hNxj/nOsH837IXAL0y1ZLg1bW59RcYlVzim3Zht1esMdgveopgmKNAL1nyej?=
 =?us-ascii?Q?5/OQkEiFRtnvhDpLIc26weARSAQ5luNzf0rvT3Ok6mWIPKv2O6OqDiZKjcjV?=
 =?us-ascii?Q?V2mQSOnHLNutd1hO35NigYh0TzNTwGwLJwYMjJbNS6P3VH51aeW1rUuGRoHg?=
 =?us-ascii?Q?8FwGbejYnl8jsNpUYjnJDE+57fDJDsFMbc4VBzNXgsYeE1A6KFNhW9Fw5SjH?=
 =?us-ascii?Q?KVYNUsVeqDbKeuSWbaEoAqo2Akb89iapCWWvFUSPZQJvGSAKBuLZR3n+iDrR?=
 =?us-ascii?Q?zABcCYOSH+6K/OcV2+k1h8dxbF6h3CgThkfZ+U+MY/V7+RdJtsJWI+TJuC36?=
 =?us-ascii?Q?6pLcMvCkxew/id4/zsOMrydHSRMaCe/bK04QCOxXX8tjcgQa17I11LM1+UOY?=
 =?us-ascii?Q?3js13EQbS7XVAun4UafYYHSQXEqKHrz8iRei9KW82Bv5u/CWsUN8oIskUoQN?=
 =?us-ascii?Q?oPIz88X2wbI7DW1t+/2W8MuofvuELAQBCJM+OUaw81rHjgVWshgJNwZpW+m8?=
 =?us-ascii?Q?OMyanKnRK5z5KNkWn2lN1M1ig27Gy/GIi52eTbCGzYLtyXjLDpNi844+ilqR?=
 =?us-ascii?Q?jbQq2VP9iWjFWZRIJWYx3VeAABwnakH0ScrpB2XlXiQhOq86Nw1qOOr0VO2O?=
 =?us-ascii?Q?kGTuaqKtidQCCpfJj9OsUZaOgP3qjyeaIc7O4vgNfWrXLJKjWHWraqc46sjt?=
 =?us-ascii?Q?tFjMFkk59M8JLznm6P+Zm3hV26TFCO9+R+nfVQif0uXFARJh6IP0j/zAJP8k?=
 =?us-ascii?Q?MKvoQw52XiJow4iGeJWl2+WcMYmWe2tKBikthRZnwmYChxZMBOuzu9aLARgx?=
 =?us-ascii?Q?vMoh300Hs7hB1qWvcQP+unJum1K8onKZNKjJVUnyQn/j6K+1ALADqMo+MONS?=
 =?us-ascii?Q?de3wCRCkoui+Pq0OQCODtgRMKRAwW+BuLEbNJRJze2lpC/Yu1SgYJ7xoSDsL?=
 =?us-ascii?Q?ca/9GxGsCvLlCdyCNEJ/2L9MtyGTp7nm/2Y/5jOLUalGoU3vBVOycJiQwLid?=
 =?us-ascii?Q?trGfRVMN8mXNp7k59XcE7xwLx09JYRB3iQaVy1Aa9edxfTrRN7lOWFZugI05?=
 =?us-ascii?Q?bUhSSjqzd+U2Yn3D2N0yyPW9NLBd8hfvOSdvneVrZNgJplE7am37yttWZzxQ?=
 =?us-ascii?Q?xnSe8k4T4t0ecSL6+U8pMBgpx6b+CI5ZavOwUXKNS4jFItId1dlFYTGNomr/?=
 =?us-ascii?Q?yZdUNfmEvHDmzq63DrX62zOju7pGTDiTu99MQL6jqwFh0cVc31cF3vXVwtQ0?=
 =?us-ascii?Q?hVbcABkp54oFW+RfGxgZLgDeTRaBuaf11le5rSHIBpBYcH1D19rlVEr6Gi5Z?=
 =?us-ascii?Q?w4UAJlyEGg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6283cf3-06d6-43e0-7fca-08df5c1e79b2
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:16:47.1651
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8p1OiBZI1qTVWrRLyqPmU1QoH7LutgTvpHnWoW6EZTuBYScQCMCoBaJM3yMSBnoNZzIy00bcL1Kyq9E8sLZPAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4099

Drivers that access the device in .reset_done() can trigger additional
errors if the device remains inaccessible after state restoration.

Calling .reset_done() has no implication on either reset or state
restoration succeeded or not, thus it shouldn't be skipped. It only
indicates the completion of the reset attempt and responsible for
cleanup operation.

Simply skipping reset_done() may leave resources acquired in
reset_prepare() unreleased. For example, the IVPU driver acquires a
write lock in reset_prepare() and release it in reset_done().

Pass the return value of pci_restore_state() to reset_done() so each
driver can avoid to access inaccessible device while still performing
the necessary cleanup.

Updste all existing reset_done() implementations without changing their
behavior.

Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/accel/habanalabs/common/habanalabs_drv.c    | 2 +-
 drivers/accel/ivpu/ivpu_pm.c                        | 2 +-
 drivers/accel/ivpu/ivpu_pm.h                        | 2 +-
 drivers/accel/qaic/qaic_drv.c                       | 8 ++++----
 drivers/bus/mhi/host/pci_generic.c                  | 2 +-
 drivers/crypto/hisilicon/qm.c                       | 2 +-
 drivers/crypto/intel/qat/qat_common/adf_aer.c       | 2 +-
 drivers/cxl/pci.c                                   | 2 +-
 drivers/dma/idxd/init.c                             | 2 +-
 drivers/media/pci/intel/ipu6/ipu6.c                 | 2 +-
 drivers/net/ethernet/amd/pds_core/main.c            | 2 +-
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c     | 2 +-
 drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c    | 2 +-
 drivers/net/ethernet/hisilicon/hns3/hns3_enet.c     | 2 +-
 drivers/net/ethernet/intel/fm10k/fm10k_pci.c        | 3 ++-
 drivers/net/ethernet/intel/i40e/i40e_main.c         | 3 ++-
 drivers/net/ethernet/intel/ice/ice_main.c           | 3 ++-
 drivers/net/ethernet/intel/igbvf/netdev.c           | 3 ++-
 drivers/net/ethernet/mellanox/mlxsw/pci.c           | 2 +-
 drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c | 2 +-
 drivers/net/wireless/marvell/mwifiex/pcie.c         | 2 +-
 drivers/nvme/host/pci.c                             | 2 +-
 drivers/pci/pci.c                                   | 2 +-
 drivers/scsi/hisi_sas/hisi_sas_v3_hw.c              | 2 +-
 drivers/scsi/qla2xxx/qla_os.c                       | 2 +-
 drivers/staging/media/ipu7/ipu7.c                   | 2 +-
 drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c      | 2 +-
 drivers/vfio/pci/mlx5/main.c                        | 2 +-
 drivers/vfio/pci/nvgrace-gpu/main.c                 | 2 +-
 drivers/vfio/pci/pds/pci_drv.c                      | 2 +-
 drivers/vfio/pci/qat/main.c                         | 2 +-
 drivers/vfio/pci/virtio/main.c                      | 2 +-
 drivers/vfio/pci/xe/main.c                          | 2 +-
 drivers/virtio/virtio_pci_common.c                  | 2 +-
 include/linux/hisi_acc_qm.h                         | 2 +-
 include/linux/pci.h                                 | 2 +-
 36 files changed, 43 insertions(+), 39 deletions(-)

diff --git a/drivers/accel/habanalabs/common/habanalabs_drv.c b/drivers/accel/habanalabs/common/habanalabs_drv.c
index 483e1ad9fc41..622967a27983 100644
--- a/drivers/accel/habanalabs/common/habanalabs_drv.c
+++ b/drivers/accel/habanalabs/common/habanalabs_drv.c
@@ -685,7 +685,7 @@ static void hl_pci_reset_prepare(struct pci_dev *pdev)
 	hdev->disabled = true;
 }
 
-static void hl_pci_reset_done(struct pci_dev *pdev)
+static void hl_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct hl_device *hdev;
 	u32 flags;
diff --git a/drivers/accel/ivpu/ivpu_pm.c b/drivers/accel/ivpu/ivpu_pm.c
index e4b79c946ca0..400c0a050d27 100644
--- a/drivers/accel/ivpu/ivpu_pm.c
+++ b/drivers/accel/ivpu/ivpu_pm.c
@@ -390,7 +390,7 @@ void ivpu_pm_reset_prepare_cb(struct pci_dev *pdev)
 	ivpu_dbg(vdev, PM, "Pre-reset done.\n");
 }
 
-void ivpu_pm_reset_done_cb(struct pci_dev *pdev)
+void ivpu_pm_reset_done_cb(struct pci_dev *pdev, int restore_status)
 {
 	struct ivpu_device *vdev = pci_get_drvdata(pdev);
 
diff --git a/drivers/accel/ivpu/ivpu_pm.h b/drivers/accel/ivpu/ivpu_pm.h
index 2f07bb0b43be..338c3c18238d 100644
--- a/drivers/accel/ivpu/ivpu_pm.h
+++ b/drivers/accel/ivpu/ivpu_pm.h
@@ -33,7 +33,7 @@ int ivpu_pm_runtime_suspend_cb(struct device *dev);
 int ivpu_pm_runtime_resume_cb(struct device *dev);
 
 void ivpu_pm_reset_prepare_cb(struct pci_dev *pdev);
-void ivpu_pm_reset_done_cb(struct pci_dev *pdev);
+void ivpu_pm_reset_done_cb(struct pci_dev *pdev, int restore_status);
 
 int __must_check ivpu_rpm_get(struct ivpu_device *vdev);
 void ivpu_rpm_put(struct ivpu_device *vdev);
diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
index 90c0d31e414a..52ac1b906171 100644
--- a/drivers/accel/qaic/qaic_drv.c
+++ b/drivers/accel/qaic/qaic_drv.c
@@ -649,7 +649,7 @@ static void qaic_pci_reset_prepare(struct pci_dev *pdev)
 	qaic_dev_reset_clean_local_state(qdev);
 }
 
-static void qaic_pci_reset_done(struct pci_dev *pdev)
+static void qaic_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct qaic_device *qdev = pci_get_drvdata(pdev);
 
@@ -754,18 +754,18 @@ static int qaic_pm_suspend(struct device *dev)
 static int qaic_pm_resume(struct device *dev)
 {
 	struct qaic_device *qdev = pci_get_drvdata(to_pci_dev(dev));
-	int ret;
+	int ret, restore_status;
 
 	dev_dbg(dev, "Resuming..\n");
 	pci_set_power_state(qdev->pdev, PCI_D0);
-	pci_restore_state(qdev->pdev);
+	restore_status = pci_restore_state(qdev->pdev);
 	ret = pci_enable_device(qdev->pdev);
 	if (ret) {
 		dev_err(dev, "pci_enable_device failed on resume %d\n", ret);
 		return ret;
 	}
 	pci_set_master(qdev->pdev);
-	qaic_pci_reset_done(qdev->pdev);
+	qaic_pci_reset_done(qdev->pdev, restore_status);
 	return 0;
 }
 
diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4aaa014..a2b8c3bb9860 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -1555,7 +1555,7 @@ static void mhi_pci_reset_prepare(struct pci_dev *pdev)
 	msleep(MHI_POST_RESET_DELAY_MS);
 }
 
-static void mhi_pci_reset_done(struct pci_dev *pdev)
+static void mhi_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct mhi_pci_device *mhi_pdev = pci_get_drvdata(pdev);
 	struct mhi_controller *mhi_cntrl = &mhi_pdev->mhi_cntrl;
diff --git a/drivers/crypto/hisilicon/qm.c b/drivers/crypto/hisilicon/qm.c
index 5f223e3487c7..6d79f816ee0d 100644
--- a/drivers/crypto/hisilicon/qm.c
+++ b/drivers/crypto/hisilicon/qm.c
@@ -5087,7 +5087,7 @@ static bool qm_flr_reset_complete(struct pci_dev *pdev)
 	return true;
 }
 
-void hisi_qm_reset_done(struct pci_dev *pdev)
+void hisi_qm_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct hisi_qm *pf_qm = pci_get_drvdata(pci_physfn(pdev));
 	struct hisi_qm *qm = pci_get_drvdata(pdev);
diff --git a/drivers/crypto/intel/qat/qat_common/adf_aer.c b/drivers/crypto/intel/qat/qat_common/adf_aer.c
index afded3030e9a..e54f62be338c 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_aer.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_aer.c
@@ -257,7 +257,7 @@ static void adf_reset_prepare(struct pci_dev *pdev)
 	reset_prepare(pdev);
 }
 
-static void adf_reset_done(struct pci_dev *pdev)
+static void adf_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	reset_done(pdev);
 }
diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index 8ce58917c32d..8911bfde207a 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -1101,7 +1101,7 @@ static int cxl_endpoint_decoder_clear_reset_flags(struct device *dev, void *data
 	return 0;
 }
 
-static void cxl_reset_done(struct pci_dev *pdev)
+static void cxl_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct cxl_dev_state *cxlds = pci_get_drvdata(pdev);
 	struct cxl_memdev *cxlmd = cxlds->cxlmd;
diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
index 4b827a329756..158ae9370d1d 100644
--- a/drivers/dma/idxd/init.c
+++ b/drivers/dma/idxd/init.c
@@ -1050,7 +1050,7 @@ static void idxd_reset_prepare(struct pci_dev *pdev)
 	pci_save_state(idxd->pdev);
 }
 
-static void idxd_reset_done(struct pci_dev *pdev)
+static void idxd_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct idxd_device *idxd = pci_get_drvdata(pdev);
 	const char *idxd_name;
diff --git a/drivers/media/pci/intel/ipu6/ipu6.c b/drivers/media/pci/intel/ipu6/ipu6.c
index 2e0b78fe6220..29135ca42f79 100644
--- a/drivers/media/pci/intel/ipu6/ipu6.c
+++ b/drivers/media/pci/intel/ipu6/ipu6.c
@@ -920,7 +920,7 @@ static void ipu6_pci_reset_prepare(struct pci_dev *pdev)
 	pm_runtime_forbid(&isp->pdev->dev);
 }
 
-static void ipu6_pci_reset_done(struct pci_dev *pdev)
+static void ipu6_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct ipu6_device *isp = pci_get_drvdata(pdev);
 
diff --git a/drivers/net/ethernet/amd/pds_core/main.c b/drivers/net/ethernet/amd/pds_core/main.c
index a971c66d36f9..55325f2eb10b 100644
--- a/drivers/net/ethernet/amd/pds_core/main.c
+++ b/drivers/net/ethernet/amd/pds_core/main.c
@@ -524,7 +524,7 @@ static void pdsc_reset_prepare(struct pci_dev *pdev)
 	pdsc_deferred_dma_free(pdsc);
 }
 
-static void pdsc_reset_done(struct pci_dev *pdev)
+static void pdsc_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct pdsc *pdsc = pci_get_drvdata(pdev);
 	struct device *dev = pdsc->dev;
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
index e21162a86f38..ecce32e2481d 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
@@ -5557,7 +5557,7 @@ static void eeh_reset_prepare(struct pci_dev *pdev)
 		cxgb_down(adapter);
 }
 
-static void eeh_reset_done(struct pci_dev *pdev)
+static void eeh_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct adapter *adapter = pci_get_drvdata(pdev);
 	int err, i;
diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
index 7234618e8e81..2b26bd0b80a2 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
@@ -173,7 +173,7 @@ static void hbg_pci_err_reset_prepare(struct pci_dev *pdev)
 	hbg_reset_prepare(priv, HBG_RESET_TYPE_FLR);
 }
 
-static void hbg_pci_err_reset_done(struct pci_dev *pdev)
+static void hbg_pci_err_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct net_device *netdev = pci_get_drvdata(pdev);
 	struct hbg_priv *priv = netdev_priv(netdev);
diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c b/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
index db4f584c4ce1..8ab3cfe2920a 100644
--- a/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
+++ b/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
@@ -3331,7 +3331,7 @@ static void hns3_reset_prepare(struct pci_dev *pdev)
 		ae_dev->ops->reset_prepare(ae_dev, HNAE3_FLR_RESET);
 }
 
-static void hns3_reset_done(struct pci_dev *pdev)
+static void hns3_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct hnae3_ae_dev *ae_dev = pci_get_drvdata(pdev);
 
diff --git a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
index afe939f8f4ef..a90e1e56bd7c 100644
--- a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
+++ b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
@@ -2470,11 +2470,12 @@ static void fm10k_io_reset_prepare(struct pci_dev *pdev)
 /**
  * fm10k_io_reset_done - called when PCI function has finished resetting
  * @pdev: Pointer to PCI device
+ * @restore_status: PCI configuration restore result
  *
  * This callback is called just after the PCI function is reset, such as via
  * /sys/class/net/<enpX>/device/reset or similar.
  */
-static void fm10k_io_reset_done(struct pci_dev *pdev)
+static void fm10k_io_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct fm10k_intfc *interface = pci_get_drvdata(pdev);
 	int err = fm10k_handle_resume(interface);
diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e815ae..cd04f24e0f6e 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -16541,8 +16541,9 @@ static void i40e_pci_error_reset_prepare(struct pci_dev *pdev)
 /**
  * i40e_pci_error_reset_done - pci reset done, device driver reset can begin
  * @pdev: PCI device information struct
+ * @restore_status: PCI configuration restore result
  */
-static void i40e_pci_error_reset_done(struct pci_dev *pdev)
+static void i40e_pci_error_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct i40e_pf *pf = pci_get_drvdata(pdev);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 9644b25e7935..fcebcc3e5b50 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -5777,8 +5777,9 @@ static void ice_pci_err_reset_prepare(struct pci_dev *pdev)
 /**
  * ice_pci_err_reset_done - PCI reset done, device driver reset can begin
  * @pdev: PCI device information struct
+ * @restore_status: PCI configuration restore result
  */
-static void ice_pci_err_reset_done(struct pci_dev *pdev)
+static void ice_pci_err_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	ice_pci_err_resume(pdev);
 }
diff --git a/drivers/net/ethernet/intel/igbvf/netdev.c b/drivers/net/ethernet/intel/igbvf/netdev.c
index c686ee120a14..d3ded1cb5433 100644
--- a/drivers/net/ethernet/intel/igbvf/netdev.c
+++ b/drivers/net/ethernet/intel/igbvf/netdev.c
@@ -2596,8 +2596,9 @@ static void igbvf_io_prepare(struct pci_dev *pdev)
 /**
  * igbvf_io_reset_done - PCI reset done, device driver reset can begin
  * @pdev: PCI device information struct
+ * @restore_status: PCI configuration restore result
  */
-static void igbvf_io_reset_done(struct pci_dev *pdev)
+static void igbvf_io_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct net_device *netdev = pci_get_drvdata(pdev);
 	struct igbvf_adapter *adapter = netdev_priv(netdev);
diff --git a/drivers/net/ethernet/mellanox/mlxsw/pci.c b/drivers/net/ethernet/mellanox/mlxsw/pci.c
index dceb69945d26..f6fa3d3e793e 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/pci.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/pci.c
@@ -2504,7 +2504,7 @@ static void mlxsw_pci_reset_prepare(struct pci_dev *pdev)
 	mlxsw_core_bus_device_unregister(mlxsw_pci->core, false);
 }
 
-static void mlxsw_pci_reset_done(struct pci_dev *pdev)
+static void mlxsw_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct mlxsw_pci *mlxsw_pci = pci_get_drvdata(pdev);
 
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
index ddc2f9770df4..aa4072128753 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
@@ -467,7 +467,7 @@ static void ionic_reset_prepare(struct pci_dev *pdev)
 	ionic_debugfs_del_dev(ionic);
 }
 
-static void ionic_reset_done(struct pci_dev *pdev)
+static void ionic_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct ionic *ionic = pci_get_drvdata(pdev);
 	struct ionic_lif *lif = ionic->lif;
diff --git a/drivers/net/wireless/marvell/mwifiex/pcie.c b/drivers/net/wireless/marvell/mwifiex/pcie.c
index ecbe864b0797..30742198cfac 100644
--- a/drivers/net/wireless/marvell/mwifiex/pcie.c
+++ b/drivers/net/wireless/marvell/mwifiex/pcie.c
@@ -543,7 +543,7 @@ static void mwifiex_pcie_reset_prepare(struct pci_dev *pdev)
  * FLR respectively. Reconfigure the software and firmware including firmware
  * redownload.
  */
-static void mwifiex_pcie_reset_done(struct pci_dev *pdev)
+static void mwifiex_pcie_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct pcie_service_card *card = pci_get_drvdata(pdev);
 	struct mwifiex_adapter *adapter = card->adapter;
diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index f58fe6e63f7d..ae724b5819e2 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4133,7 +4133,7 @@ static void nvme_reset_prepare(struct pci_dev *pdev)
 	nvme_sync_queues(&dev->ctrl);
 }
 
-static void nvme_reset_done(struct pci_dev *pdev)
+static void nvme_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct nvme_dev *dev = pci_get_drvdata(pdev);
 
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index d4cbf4ff25ff..724a947b64b1 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5198,7 +5198,7 @@ static int pci_dev_restore(struct pci_dev *dev)
 	 * the caller.
 	 */
 	if (err_handler && err_handler->reset_done)
-		err_handler->reset_done(dev);
+		err_handler->reset_done(dev, ret);
 	else if (dev->driver)
 		pci_warn(dev, "reset done");
 
diff --git a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
index 9391d031f5df..15c8b75caa10 100644
--- a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
+++ b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
@@ -5153,7 +5153,7 @@ static void hisi_sas_reset_prepare_v3_hw(struct pci_dev *pdev)
 		dev_err(dev, "FLR: disable host failed rc=%d\n", rc);
 }
 
-static void hisi_sas_reset_done_v3_hw(struct pci_dev *pdev)
+static void hisi_sas_reset_done_v3_hw(struct pci_dev *pdev, int restore_status)
 {
 	struct sas_ha_struct *sha = pci_get_drvdata(pdev);
 	struct hisi_hba *hisi_hba = sha->lldd_ha;
diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 6d2c55967da2..fcf5ade0b57c 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -8308,7 +8308,7 @@ qla_pci_reset_prepare(struct pci_dev *pdev)
 }
 
 static void
-qla_pci_reset_done(struct pci_dev *pdev)
+qla_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	scsi_qla_host_t *base_vha = pci_get_drvdata(pdev);
 	struct qla_hw_data *ha = base_vha->hw;
diff --git a/drivers/staging/media/ipu7/ipu7.c b/drivers/staging/media/ipu7/ipu7.c
index 543c9f08da88..80d6048c1996 100644
--- a/drivers/staging/media/ipu7/ipu7.c
+++ b/drivers/staging/media/ipu7/ipu7.c
@@ -2665,7 +2665,7 @@ static void ipu7_pci_reset_prepare(struct pci_dev *pdev)
 	pm_runtime_forbid(&isp->pdev->dev);
 }
 
-static void ipu7_pci_reset_done(struct pci_dev *pdev)
+static void ipu7_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct ipu7_device *isp = pci_get_drvdata(pdev);
 
diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index c82c59246a3f..e348b2fb3aee 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
@@ -1171,7 +1171,7 @@ static void hisi_acc_vf_pci_reset_prepare(struct pci_dev *pdev)
 	hisi_acc_vdev->set_reset_flag = true;
 }
 
-static void hisi_acc_vf_pci_aer_reset_done(struct pci_dev *pdev)
+static void hisi_acc_vf_pci_aer_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct hisi_acc_vf_core_device *hisi_acc_vdev = hisi_acc_drvdata(pdev);
 	struct hisi_qm *qm = hisi_acc_vdev->pf_qm;
diff --git a/drivers/vfio/pci/mlx5/main.c b/drivers/vfio/pci/mlx5/main.c
index 18a6d224b1fd..5d7b37550aae 100644
--- a/drivers/vfio/pci/mlx5/main.c
+++ b/drivers/vfio/pci/mlx5/main.c
@@ -1296,7 +1296,7 @@ static int mlx5vf_pci_get_device_state(struct vfio_device *vdev,
 	return 0;
 }
 
-static void mlx5vf_pci_aer_reset_done(struct pci_dev *pdev)
+static void mlx5vf_pci_aer_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct mlx5vf_pci_core_device *mvdev = mlx5vf_drvdata(pdev);
 
diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
index 5ddec340b73b..2695d95a727f 100644
--- a/drivers/vfio/pci/nvgrace-gpu/main.c
+++ b/drivers/vfio/pci/nvgrace-gpu/main.c
@@ -1421,7 +1421,7 @@ MODULE_DEVICE_TABLE(pci, nvgrace_gpu_vfio_pci_table);
  * extends beyond the scope of vfio-pci initiated resets therefore we
  * cannot assert this behavior and use lockdep_assert_held_write.
  */
-static void nvgrace_gpu_vfio_pci_reset_done(struct pci_dev *pdev)
+static void nvgrace_gpu_vfio_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct nvgrace_gpu_pci_core_device *nvdev = pci_get_drvdata(pdev);
 
diff --git a/drivers/vfio/pci/pds/pci_drv.c b/drivers/vfio/pci/pds/pci_drv.c
index cf7e33d4d17b..294f8fa2e853 100644
--- a/drivers/vfio/pci/pds/pci_drv.c
+++ b/drivers/vfio/pci/pds/pci_drv.c
@@ -165,7 +165,7 @@ static const struct pci_device_id pds_vfio_pci_table[] = {
 };
 MODULE_DEVICE_TABLE(pci, pds_vfio_pci_table);
 
-static void pds_vfio_pci_aer_reset_done(struct pci_dev *pdev)
+static void pds_vfio_pci_aer_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct pds_vfio_pci_device *pds_vfio = pds_vfio_pci_drvdata(pdev);
 
diff --git a/drivers/vfio/pci/qat/main.c b/drivers/vfio/pci/qat/main.c
index 69448fa57df4..5d3cd82a94f6 100644
--- a/drivers/vfio/pci/qat/main.c
+++ b/drivers/vfio/pci/qat/main.c
@@ -629,7 +629,7 @@ static struct qat_vf_core_device *qat_vf_drvdata(struct pci_dev *pdev)
 	return pci_get_drvdata(pdev);
 }
 
-static void qat_vf_pci_aer_reset_done(struct pci_dev *pdev)
+static void qat_vf_pci_aer_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct qat_vf_core_device *qat_vdev = qat_vf_drvdata(pdev);
 
diff --git a/drivers/vfio/pci/virtio/main.c b/drivers/vfio/pci/virtio/main.c
index 123ff5193812..5434b19ce357 100644
--- a/drivers/vfio/pci/virtio/main.c
+++ b/drivers/vfio/pci/virtio/main.c
@@ -204,7 +204,7 @@ static const struct pci_device_id virtiovf_pci_table[] = {
 
 MODULE_DEVICE_TABLE(pci, virtiovf_pci_table);
 
-static void virtiovf_pci_aer_reset_done(struct pci_dev *pdev)
+static void virtiovf_pci_aer_reset_done(struct pci_dev *pdev, int restore_status)
 {
 #ifdef CONFIG_VIRTIO_VFIO_PCI_ADMIN_LEGACY
 	virtiovf_legacy_io_reset_done(pdev);
diff --git a/drivers/vfio/pci/xe/main.c b/drivers/vfio/pci/xe/main.c
index 7dab3e024aa8..8f7bd2cbfe7c 100644
--- a/drivers/vfio/pci/xe/main.c
+++ b/drivers/vfio/pci/xe/main.c
@@ -101,7 +101,7 @@ static void xe_vfio_pci_reset_prepare(struct pci_dev *pdev)
 		dev_err(&pdev->dev, "Failed to prepare FLR: %d\n", ret);
 }
 
-static void xe_vfio_pci_reset_done(struct pci_dev *pdev)
+static void xe_vfio_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct xe_vfio_pci_core_device *xe_vdev = pci_get_drvdata(pdev);
 	int ret;
diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 79d3395f3705..a4b5e86eb4b1 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -818,7 +818,7 @@ static void virtio_pci_reset_prepare(struct pci_dev *pci_dev)
 		pci_disable_device(pci_dev);
 }
 
-static void virtio_pci_reset_done(struct pci_dev *pci_dev)
+static void virtio_pci_reset_done(struct pci_dev *pci_dev, int restore_status)
 {
 	struct virtio_pci_device *vp_dev = pci_get_drvdata(pci_dev);
 	int ret;
diff --git a/include/linux/hisi_acc_qm.h b/include/linux/hisi_acc_qm.h
index f2885d60b468..2bf5d8da81d0 100644
--- a/include/linux/hisi_acc_qm.h
+++ b/include/linux/hisi_acc_qm.h
@@ -589,7 +589,7 @@ pci_ers_result_t hisi_qm_dev_err_detected(struct pci_dev *pdev,
 					  pci_channel_state_t state);
 pci_ers_result_t hisi_qm_dev_slot_reset(struct pci_dev *pdev);
 void hisi_qm_reset_prepare(struct pci_dev *pdev);
-void hisi_qm_reset_done(struct pci_dev *pdev);
+void hisi_qm_reset_done(struct pci_dev *pdev, int restore_status);
 
 int hisi_qm_wait_mb_ready(struct hisi_qm *qm);
 int hisi_qm_mb(struct hisi_qm *qm, u8 cmd, dma_addr_t dma_addr, u16 queue,
diff --git a/include/linux/pci.h b/include/linux/pci.h
index f4c86ac3dcfa..782e776fcc89 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -964,7 +964,7 @@ struct pci_error_handlers {
 
 	/* PCI function reset prepare or completed */
 	void (*reset_prepare)(struct pci_dev *dev);
-	void (*reset_done)(struct pci_dev *dev);
+	void (*reset_done)(struct pci_dev *dev, int restore_status);
 
 	/* Device driver may resume normal operations */
 	void (*resume)(struct pci_dev *dev);
-- 
2.43.0

