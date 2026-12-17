Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499028;
	b=io8Hnl0OKD70cIKQWLZSccN3RmoMLAdDSnHaAIyucROHfIjVPS391EiE0/7YIp/AvNec
	 jK7C08K6iX25Bo/LVWMBIvhdwUd8+5kB08krClyuOSW1NOHgWmMR3qAdPL5ZPw6QeRgVg
	 1VhdeNfTNcEXkEVE7gRINBXTX5iLg6Zb9cmFBtnXoofbfXmEIKinOi8JAOkvu65hGxnvd
	 eFYAR4o2GuLqBeJObzevbWFHvCq1qGMKyoTtSp7ipD7/C3+xnAf4AlpmzT8LLjBqd7jK8
	 /yS9195UpTDQU3+pGlDo19HuxT3yZ5BCfTEYaZwrIkzRxcATYYk+koh7eO3yacKNJHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499028;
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
	bh=2NlbHul1RjH1abfLdiz6jCHmDl4LSkofSY7VFNvWUB4=;
	b=XRifmoakfh/SElyqf2O9JHQyxuf18WMjWC1MkMtqVxOMWeDwqjE92uNBnX6fMbWsbKAE
	 BxZOpbsmN4B0uG3KKiHf6X26nQhekmxgsi9xQPqFzFb2+4aqYjY3n1uIdVCo6oYbWYNMD
	 NQBOk/ZAIfjJgWicNUVTrAuc+PN5609hAD51liRwKG66YFdcdKgDQFIBc0mB0KsMzzgcH
	 jbDx82maG/zV1ts1mD2fwUrF21GDK95xia64E+xWgOp0oNcAruxmQ8u5pQIyO39XQYGWY
	 5MUlK7ZCVBmg/4ujtJ+3OrcjhHpqSI9mvlHZX9HPp7PVPvS4XuWpjrHM3Tj4l+2k5YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hrPOsCW9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.49
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013049.outbound.protection.outlook.com [40.107.201.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726C6606A33F;
	Thu, 17 Dec 2026 09:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726C6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hrPOsCW9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fs/tuyMtTpzw5RI2s9+eNiavQ9j0RVfQ9XgyM8U3+uZ19kPB9KC8w6MFScuzXMLjtnQ4IiW4P1Zrv81yTNxNVLqVctUUH1qXA1CzKl1nFurZBZwn0Vi7/lBnzPsQg6cIfwkKrULZ7mx8WRIn+XjO2uVMASd2g05W9+Z20/Yq596COSXnqSptYat9mnCqTnEeVchhXOpbPYC8XLtvD8zZPe1qVTB6KJYdxnb+Uqzdd10jjycFI16x5hhDy2Pl8YJ+887Tn3HuiqKjtABXPA1oU1jtKqZEZ1+/Gfqih7O9dpF+8iAyxZzLkfkS9E3slLf1US75otV0izuXP7Q6SCWHaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2NlbHul1RjH1abfLdiz6jCHmDl4LSkofSY7VFNvWUB4=;
 b=UJL1kX+79PuVsQB4Z88YkdJoegWYpoPT4bUZHmzoArV9KWqgAoBMnoyB/O5tDEmmrvIwRbFAOOwIiHckEHuxYvoKwmWy1KNn0lR8s8+2uRW1YEMXi3+mLCI9kIxTAUwuG4ee2DKomCjIkfvebdy7LbGdi0xql/p24iHPa4gQc2YWs9TvPoXNpsalvFVlPqRlyaiBzePp7PWwgAmosiy3tqWWQ148TSpOXnwi46ipOMcQgvWlVAnnrE6Jqf+6kpFqjz7Advyc+bQcwmDLr9d0+Bb6IzBWSbzxhWkFPOrF/krCzyEX39a9IWr0jk1uYVB0YnkVeYZ94DBneW36q045mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2NlbHul1RjH1abfLdiz6jCHmDl4LSkofSY7VFNvWUB4=;
 b=hrPOsCW9tyY1ZUzA6VYQK/dXdU12i2ozjb50R5XJm3t9bbYZitX8xkwEVunmc4OX3x57MRotAPTJyEYo5dYK85yRQtx0ghOzIuLObQuRUmV5h6Cfi/7dKYCqoIOwB947GrUs0YLzX8nCdSLEO5O4A8mdpw9JSpTpjxEX5biLmXRCWbei2LS2gwcjEhJLmxbZgt/oRk9GXSJ/7FUDzjfZ+Ue5Y5cJebBLFDlpT9F0Uel/St15BftOx9hNGGMYy/r2hdYfdEkEBXE+lp/6J4odLlzB12ja7HM9fGjsNhMIwADWlsTo9YbL4iBwVhIHCdvcgaIpK7dn5hUgPxhmdMWnxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4099.namprd12.prod.outlook.com
 (2603:10b6:a03:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:17:03 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:17:03 +0000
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
Subject: [PATCH v4 5/7] accel/ivpu: Skip hardware resume on PCI state restoration failure
Date: Thu, 17 Dec 2026 17:16:15 +0800
Message-ID: <20261217091617.24097-6-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KL1PR02CA0020.apcprd02.prod.outlook.com
 (2603:1096:820:d::7) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: dcecdb30-d356-462f-c480-08df5c1e835c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261009220027099003|261021121427099003|261009221727099003|261009223027099003|261009223327099003|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	QDQMkBKIYHe15vQ3O3qrIROB/LG1td65AWb/NFK3QTcc/8rc/dw9ugc7y2kvStt6pdoJHfhTKjemoLcoI4cV+lTv271VJejoXhqBFBt/A4jJ5EQOF344l9MKYYbUY35rQaGzlDhznQsXnK0vRnEt9Gq1gBU2aTsrVW34txcr+Mc8OqMqQdSAPuT4vs+YTyZl3XzA9W3kHMR52wZaHv9kX10jYauWPP0tvVbAvnaPdBnA8YUuQEXz6aV4vc8NDybVtFYehf7vYEGg1ke4ZO//qXch7U/wM9CvcktS5yL6ms4iFQ/gMfsJHXkZ9RHj+Ix1do6RcxO4WfDhLDVUfcyb8qUqBJnjLfkGM6cQHCXVrHDiHG5UbD/ytyT4NBCZkGvEhP7cbCpZtilr4/ryxA5IN2FTBHivtI/7xRFAuwEK0zxUSzyKCciDrZKp1XmxxlRLwSyUt5WWa50Z1RM0X51Mfw7MXpRpyBnez4F1X/FKC2BicdzjmXolMoBhUAMPp40iOYp8vZW5Z6I0+6iQtn2evprsfyRcCA1bLc5/TGuOkcVfntylujQcZMvpeRBP6J1if410YQc+5/qQ3SebQE2dre7SWn3ftf5w18BX7iEVA4mS9C9LaiwM+cYbbHvQQjx0hy5Ot9XL1b3lYOMCEnoxBrtRAmzLM6As3GOHLQ9AWKufC/WX3JkP3D6FLfqhrapMAvUVAktxNcstkzxh9U/FFA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261009220027099003)(261021121427099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009221227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lvtL2PQ+058KbF2EoEnP15m9nxAY634QlNSrsc/RAfukXycrwEq0CSjOVsdv?=
 =?us-ascii?Q?7PnyjtHmpbGglKjmnPz1Sq3p1O97QYXwUYpAUtVMm9AfLGE3WWhhph5tdDVn?=
 =?us-ascii?Q?a5fdZojLTkqgd6wpfSH97CUKaLsucSc/5keN5nRdmhn+fITBly0AbfueJQq3?=
 =?us-ascii?Q?bQ51ydkCXN4PF/1wjsiA4QHHwroQpHLpRZl2EjO/sKsnzLqWazqsgCOtchlx?=
 =?us-ascii?Q?jc8pK3TOCMH26z0I815BVyHZm1XchKRhvtIquJ2Oak8PytclSZFV7qNj7lX8?=
 =?us-ascii?Q?QvA7QyGG9Rt9ZbTto5cCf1Ptj5ku+y3ui3EX3LGo50326d/DNug8jdTW88LY?=
 =?us-ascii?Q?mk6Xj+5Nb0NzYBwLRIxg8Y6rb8HGEcDMdYGL1I+FgvuNTvi7cln/w88GYwIU?=
 =?us-ascii?Q?jk8RI82jv3wIsF16F5dfF0gee/y+hJtzguGfKp7hZ/suBmYfI9BpTTqj1Xhl?=
 =?us-ascii?Q?0l5ZhOd2PHW7pyDYSnsTq9beG3V6dGjyptP6MFIlBjtDtOVStfMF09L5eTu9?=
 =?us-ascii?Q?tMYtqJmY4aDTlegKKXWz3EV9NdekrC87pI+3hBWkZCgPLcapP0lAipWnzVyy?=
 =?us-ascii?Q?EqaXiIYG2fgwbvFi06BMHB6C/Sl071ycxIYV3HPqwUXUXbuvEIh802nxH5T+?=
 =?us-ascii?Q?5ROIT+b8Y1+Ev+Z+Cvvc32JA7l9FqBA2jwKp5drwyjr8hfKWB/jLRus8LMJ7?=
 =?us-ascii?Q?teRqb7uuhNLTzfYEZhdLhbcDGLiEpIZCxjFnbMIgj2rIVTQsY+7kSHF9K5Z0?=
 =?us-ascii?Q?ciy7+/zeFvpa65td4xmXGdiog+6ZAres1HGnl5wDjuIFF7D7wDSiaz7OpYvL?=
 =?us-ascii?Q?KZv9kQOIn9fJO+xXFnxqLhKjj56fmz0FNNxwj423UZsOfX5V5E5J+c6iFjXX?=
 =?us-ascii?Q?7DTp+IioqgPM+ZIIxUqxL1AdPdPk9dhSWRAyeHRSUfAT/k9UJebUfiqmcVR8?=
 =?us-ascii?Q?pVQ/HYsVrmPpwMLNM7Ysmw/eirnCufYkMyfU+Bjoqc2RfeLJjAZxerZfYrLJ?=
 =?us-ascii?Q?ALTZ+9K6x5tWgu4C87Z0tZ3TzlxqOiWsJPm10os61MxBF4plzeh9EKejfXgc?=
 =?us-ascii?Q?NW5eLYph+sxhsStqEIVsKb40Cz8gSIubwvlZtVtYsF9mFCBzxEz87NhRN5Rn?=
 =?us-ascii?Q?DLtPBk8SE9d/ZuW4p+Rv9NGLVazqpZ0V+xeSMqKn6ZeN+SY5MHJl+KlsWN1v?=
 =?us-ascii?Q?bxo/BaFAkVOZyF/2tg2CRR+Xod0k9VvwAkAxun7AFGm1a/uQ0fQowBnkJcho?=
 =?us-ascii?Q?ZZLPrmmRv1YbhArfVW1pSUH1J/dgUuBn823nEj4Wryhs/EMs+k7mH8+b1YGl?=
 =?us-ascii?Q?D6q19pAHxLCRNNHsZQL9b8CsET0IhTS1YN+KScNGgOb5DDh5Dbc0FKf6/Ryo?=
 =?us-ascii?Q?yPMQP2Gp3L6rWOpDz7aB+KNCLXdcWX958OksoQLcnoNAsIC8cyow6RWM4MR6?=
 =?us-ascii?Q?p7hL/COmwliI4Fr8xwH5VQKY9mc5b3/cTs2QQ7pgB1y9+Kt+9aaPJZyLxHuY?=
 =?us-ascii?Q?dBO1d5fI6EFBpV3wJRwBz9f9In4gfshwd3aXNhpHFLQoeiKxtFBLHHogI6vx?=
 =?us-ascii?Q?ZtmTmpSX1Stqi+KR4SDIa4hiHBju8vdcyqbWxpA8DH1SGL4K/ofTiXQxMKUr?=
 =?us-ascii?Q?VrJvCp9+66uawyOkM1jFYAgULJhfzjQjWAzYYIIRG68+pg4wwxUSluc/0/07?=
 =?us-ascii?Q?tVbA4mGyKvdN79SznvOthcZNNz/yLIRMY469uLB0BqSwpy8d?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcecdb30-d356-462f-c480-08df5c1e835c
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:17:03.3638
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KlrkmzYEV0r19twBvkx4jbpxxFzd+4/nu1zITEW8ByRhFrFhkan/qzBuv7HiLNMb6kcIHXQydAN3NF6CPRUDRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4099

ivpu_pm_reset_complete() attempts to resume the NPU even when PCI
state restoration fails and the device may be inaccessible.

Skip ivpu_resume() on restoration failure and reuse the existing
resume failure path to mark the device suspended while still
releasing the reset lock, clearing the reset pending flag and
re-enabling runtime PM.

Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/accel/ivpu/ivpu_pm.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_pm.c b/drivers/accel/ivpu/ivpu_pm.c
index 400c0a050d27..e272a2f0a29c 100644
--- a/drivers/accel/ivpu/ivpu_pm.c
+++ b/drivers/accel/ivpu/ivpu_pm.c
@@ -131,15 +131,14 @@ static void ivpu_pm_reset_begin(struct ivpu_device *vdev)
 	down_write(&vdev->pm->reset_lock);
 }
 
-static void ivpu_pm_reset_complete(struct ivpu_device *vdev)
+static void ivpu_pm_reset_complete(struct ivpu_device *vdev, int ret)
 {
-	int ret;
-
 	ivpu_pm_prepare_cold_boot(vdev);
 	ivpu_jobs_abort_all(vdev);
 	ivpu_ms_cleanup_all(vdev);
 
-	ret = ivpu_resume(vdev);
+	if (!ret)
+		ret = ivpu_resume(vdev);
 	if (ret) {
 		ivpu_err(vdev, "Failed to resume NPU: %d\n", ret);
 		pm_runtime_set_suspended(vdev->drm.dev);
@@ -170,7 +169,7 @@ static void ivpu_pm_recovery_work(struct work_struct *work)
 		ivpu_suspend(vdev);
 	}
 
-	ivpu_pm_reset_complete(vdev);
+	ivpu_pm_reset_complete(vdev, 0);
 
 	kobject_uevent_env(&vdev->drm.dev->kobj, KOBJ_CHANGE, evt);
 }
@@ -396,7 +395,7 @@ void ivpu_pm_reset_done_cb(struct pci_dev *pdev, int restore_status)
 
 	ivpu_dbg(vdev, PM, "Post-reset..\n");
 
-	ivpu_pm_reset_complete(vdev);
+	ivpu_pm_reset_complete(vdev, restore_status);
 
 	ivpu_dbg(vdev, PM, "Post-reset done.\n");
 }
-- 
2.43.0

