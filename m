Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499045;
	b=TjjBSlkLfhvmBafd+mNs8eMt3NkGgFencoUWwu18VaZi/8Jyyj1yRP7oMMPsksES9sLP
	 AArTdzKD5oEt5s4xi8FJ4dxvlAbTwNzNUSuTbLK6MoM4ss4f89zdK/p6JxlKjFtkc97Mo
	 wB5P1p66xT4ssMYGWD8vEb93D7cEL0b/EBulXZsbMlT4Vdlf5ebBrkO3tZeXgiXyRxOwS
	 UTVcsEIuhqLqIVs8Kkv5lSGyAv+hKFYCTyDBXtYFFiCfLJX4lozDecJvpibKXU7G7mEsj
	 10JhrvMmfBuKe/G7sfHXA8692weB5397M/SQXQ9ijufaJxJp5tBMmkfBA1VvwRmBS3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499045;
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
	bh=diZ9Mfv/fvXDA/s4dogaH898duEsESl3uZp+jw4gdQk=;
	b=g4Ztl0Oas7y+3vPgjs/835eSges2XKglKEbP6n0AZPYsgRRkLVDIBNgatDyMS2Z55MyU
	 z2nHOcgtoDC3zFhdh9cKdUGI9kYs8FL4scwbxKzLO8k3jbY8sdzAiMDtZNfwcb8pKavbu
	 pAQbWIJaxOdatat/xXzzKjVIhPvWybAH31uUMy34VP+Cc1victaF/0xxz5BBXhWNDdOSC
	 XZBWD1p8sIXjHyI+S3rcXcDhhwdAaU+ie9c7MaLF5QxeX3lmdnaAfMsrQo77pnl21PrQJ
	 Bz0zTInlESCcbNo1YhFk1Ofqy8RSj/W+FFfatZlRPNr223A93hx3ihy6p6qSlP5yAEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="K/DeBsrs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.16
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012016.outbound.protection.outlook.com [52.101.53.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936B760A2610;
	Thu, 17 Dec 2026 09:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936B760A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K/DeBsrs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vJzuilQi30bdojmumOzTWdlP35TAE0nAjWDl2wNRTvn0CWxVbAymSxm+s28RJCy5mElQKEnllkUFjqmi5039t8ErV4lk9Rw2Esxv7kv5dcorXhtJTFREwQoEMqQjgsekEkHH9RfrveEAWd5Vu4cQvJD5MouetHSPSIR+a43qmWi/eq1neu4OtMRLJAuTToptu0eT/fyIz504VxJnqccxIJytYZXTQ+gIOw77PfJ83pUtzNwEwt/cPy2uFs02HWozUsWlQb8dxUziH1E3ExsYDDGDIMoWv8g2q1PvBlxCXd+k+j9XRgttBBP8cybBqT0YGsacJ9pCFlnuTxDeZd7iiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=diZ9Mfv/fvXDA/s4dogaH898duEsESl3uZp+jw4gdQk=;
 b=ho/bDQiQFuRw6NOpjKT6ewy5YQgR90pYfWofVFRLn/9B0WVygJwf52WcGRg+V5n0hskKKFr+6DymzuJoddUSpb985zJsAgnRtqiFIHtOrvoyiydeZMoUGpNBMBTNSD57Q+zYlWrIzc22JYVQBkFjBrVetqFu2RKTRt2Z3Hmq3ObpZYLRxTwiY2SBa45mF6DmOPP2BlaK/qHiWYCC4uhRsTinMVUq7nTnel4NVzQshyDjhalvliDBXApHicVjMFA1riiGAYqdAOo71j0OqEEiB4P359/eBEBaFoy+sJ4gtugmkTAb/ZAYq+R+UggBZPBP9+MZKQyfTnY6GQEzQcceUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=diZ9Mfv/fvXDA/s4dogaH898duEsESl3uZp+jw4gdQk=;
 b=K/DeBsrsEqeq5BzzhmLrir4LpA0/eGEQy/CNjAG9SXpu12CRl7lSovEgLBdoM9DlfA0czQr9OkKh1lAQu286d0m74HsGGGVnYRs3cOzmk9Oml/HL87YJUVVo8kdegCBiA8l7MiCLtMm86NGgXfDftxeFsygNHRRKeXdzQHF+ayQ1Fg9ZJ1JDVdmJiCs/0C+n6HGH2bzVuEbYeYdrkp7JOe8p9klxve6F+Zmn88SxG6TcR36VatYEDYmRf3j/K9Mwx+bOTyNGfInuL7Tzh/W0xPBIH0sPYJ9MXwYjEj61ZHfsYYGz9VrL5iga5SP73solCdzuLSkAWGCMS0d6qV06Zw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4099.namprd12.prod.outlook.com
 (2603:10b6:a03:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:17:19 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:17:19 +0000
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
Subject: [PATCH v4 7/7] accel/qaic: Skip MHI restart on PCI state restoration failure
Date: Thu, 17 Dec 2026 17:16:17 +0800
Message-ID: <20261217091617.24097-8-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KU2P306CA0044.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:3c::16) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ce1f7643-e4d1-4d51-44f7-08df5c1e8cbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	i+ozMT+f+WMTJliCeuc+fnTihluDkvsB+UJuPj+tDYkQD9XhkwwocYedBk2FMXPAcMQylxuzvbCyQuC5/cmIYZ2djn2HNzIhQTkOnOHl/kl85HE/pUOjrBAMXWZJRwyut3CsQKTLflhTrv8L4sMnaF1jKnkn6uoHio6SDbjZmusse0vVyn9k4Vx7u4gyTbyWdnOauXzVUVJaQsCAKCPhlG9KST/+9Bsgm5sEBnOaj2V9JCR2e+j7NC06YS0eCNOtJtj7yO1qjmPf2nVOojQ4mQDNAmRjacZampb69cARsXLVkChbRHsgHjQx1tbXngYy5ucOXnC3bFJBwD7D8rFznYtccdz8VIDL69U9xCwFUOwRXaTwV1D1KidbQDQTN9PU2qm0V8MBsTyFz9MFY+ZsyD7+MX6uEqi73vUCrAX9jz87MqvoYaAO2RoS5SKY20T0yEQLEsbBk+3Y7+26p8KSQfQ1LVD1mQx7ay6W7v4C6qAnMWMcpQ7+wOOnP6qqnfXt1Z0d8WC50eBANGhqZIbuh+GrIIr3LK+RHI0lZCer7Ptzm0d9qZXkKV8kfoCLsYbvx6PCm9oOlRJcQg3aunv1BifGh7Pd3BVOXl89CBH1eH6S4z3KNtNXHEl+11gHqdgbAh5pdqsOzLJ2UZdhZLM2NoRi52qIq/u99GFxbpW3atHt+y5DSQTNPqURv/srTAcVmfdySpI5BLG5S5Cz91Ch2Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Eh1wHsy/rntjTVv8Q59/V5vcFSZSuA9CJ51sw5PzP0qBhwTjyk+vMpAPhL+s?=
 =?us-ascii?Q?SxVm3zqY9Xgxac2FJNprQ423x8Razgds/vM8hcpWolcxaQ2vJSkkJRgNJXZn?=
 =?us-ascii?Q?/XCLDvTBbUu+2lHsvBoiyY9qJDWP2Z/7RLk68mubsoKXSAJYY64FBbVM5Kms?=
 =?us-ascii?Q?WnxthH50flB3PJ5jwb/udNiBAibE5P8aGfSxW+cyvS3gMPGNNugd9Z6Q1FFA?=
 =?us-ascii?Q?35d/lQXDE1rlph2llwBIzvzj1nYTg096U23x/UMG4UNEfEtCJcef1Y+bOL8f?=
 =?us-ascii?Q?3Blbp3drh22AKUXPbfuGxu0ks04vWyR9FZWTTN6fPNEIB1XlSiAcUlHRW3ff?=
 =?us-ascii?Q?nlWyTSM2d2WoZxjEMICjfX1/pxJ20sH8n86QX+Apgk7CEzLFmvl6gHkwf8RZ?=
 =?us-ascii?Q?M0qjI8Ha1OV7Ak9r/o9W4dOF5Mwm/Ikr35NzWq10V8ad/MYAXI7rCFyx/axU?=
 =?us-ascii?Q?OxvJY5LHBC6RDFoQ3OILQ7QjNU2L0ktA4II/kjseWU2mr5M9+g3o4mBFhmEa?=
 =?us-ascii?Q?MIg8tcVdXoHkqGHReJHiqUfJTfmspWFMY/qKPQAN51ovBfSVAgZVI8zIgDCE?=
 =?us-ascii?Q?J9wNgk2zwVqupOAaPJ8rPjNEr1uvCPu03hks5xfkqIoCiQZAAWryspkO1PHv?=
 =?us-ascii?Q?u9tIMDjmYbqU2Lawn0J+gNTFhAKvlCap8F5jE0cZIExOGsfOnlHA8N8eVmv9?=
 =?us-ascii?Q?3UsdpNOS/x/v7qF//ayY07yb/EW632tDDopE4pQiCk5L6taJkYYRnHbGKJn5?=
 =?us-ascii?Q?sDJ5r3VqDJM8O6TBN32iFihWvEiFPa+jYgampxDB+m//H8BFEQxg/pO+d/SU?=
 =?us-ascii?Q?V3J62wQrsK+kXVUFcFU8ElbIDUosWPWRdrr0LQ86hl7tsTWajnjdDa6HT4rK?=
 =?us-ascii?Q?G9KMOwPbLfS5+ZcpdEzkA3oRF2sLVI6SkvM1kyvQVYS5PEmKrd6HbRD9dpCe?=
 =?us-ascii?Q?7sJ4dsDuoc0fQjyw/AM5FL84Rdcm+m41VYF0+5UNmw9VlIXiGz8zcLWHCQxd?=
 =?us-ascii?Q?KLnaygtzZcR2JMRyurUZNnsg2gzJDZOGyF6ujRnRWlgdQdXaIfkc7O5z4I9B?=
 =?us-ascii?Q?SMuYmrrth1wvN36g39CtCdo42sL4CcuBi5tgZ0Cqq9s/VmUp95cxtcbEjSk7?=
 =?us-ascii?Q?ASftg6C0WmoUDz9weiXbNVyO+GT9fH4UwrEU9XA2E2b5XF5Ujed3nT5JUhdQ?=
 =?us-ascii?Q?rQJ+jNpgjUz4iBwKjIR7O0aZgvP6YysabAMsnsshuVVJm+fmO27DNajIOFOQ?=
 =?us-ascii?Q?WQ9nQnUzcX58+p5xHtKuTKsukFFKZPzPquIa3/Xhq7zmYBCCwGXMlxNYuzyW?=
 =?us-ascii?Q?XnSa0D8tQkjSV20B/Kpu40a100gWuBitEQ/LguzImKq9dOnIlEMrImX3SPxz?=
 =?us-ascii?Q?K38tzeWL5ncRRRFs0Cjdrq5FjJjHCQGv4bIkIBLh6wSgPVA31kLrzcbXe0Ju?=
 =?us-ascii?Q?nOVWItMSRBx3JU8aBGY5H7aEpYHhLNGUa7fv1feACBCoO4hc0kN9ighd9PZF?=
 =?us-ascii?Q?Z/D+lW8GeLKIyDr+nQfKTB0WBFnx+57dKCWoJswxGDnZhNaxuVz88zdL0fDi?=
 =?us-ascii?Q?hSgmaKUSppZXtO0jDSnkTnk60uGW1XcbM4iTglO+PnfzwC1Fbok+w3bnbP46?=
 =?us-ascii?Q?AUsI6fvpc3OxhBP2rS4oQuqMgGQ0KtZ9V0ZQJFP/8qIh5kaWGd1h6hoPJaUb?=
 =?us-ascii?Q?eaxz/HM4YSCJaYnLgQnwMD6k5/AP/DaHVuCgy2qtlmC2O/e5?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce1f7643-e4d1-4d51-44f7-08df5c1e8cbd
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:17:19.2757
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v6FC/xvmVcFaOys+Ss7HKXUYQaHXpd9tTsN7ErxWglxIGVfhyeae7svogtwPygNnYSNj9UeQGUZwInuySOAs6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4099

qaic_pci_reset_done() attempts to power up the MHI controller even
when PCI state restoration fails and the device may be inaccessible.

Skip MHI restart on restoration failure. Also propagate restoration
errors in qaic_pm_resume() before attempting to enable the device.

Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/accel/qaic/qaic_drv.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
index 52ac1b906171..383f2b1d2eb3 100644
--- a/drivers/accel/qaic/qaic_drv.c
+++ b/drivers/accel/qaic/qaic_drv.c
@@ -653,7 +653,8 @@ static void qaic_pci_reset_done(struct pci_dev *pdev, int restore_status)
 {
 	struct qaic_device *qdev = pci_get_drvdata(pdev);
 
-	qaic_mhi_reset_done(qdev->mhi_cntrl);
+	if (!restore_status)
+		qaic_mhi_reset_done(qdev->mhi_cntrl);
 }
 
 static const struct mhi_device_id qaic_mhi_match_table[] = {
@@ -754,18 +755,20 @@ static int qaic_pm_suspend(struct device *dev)
 static int qaic_pm_resume(struct device *dev)
 {
 	struct qaic_device *qdev = pci_get_drvdata(to_pci_dev(dev));
-	int ret, restore_status;
+	int ret;
 
 	dev_dbg(dev, "Resuming..\n");
 	pci_set_power_state(qdev->pdev, PCI_D0);
-	restore_status = pci_restore_state(qdev->pdev);
+	ret = pci_restore_state(qdev->pdev);
+	if (ret)
+		return ret;
 	ret = pci_enable_device(qdev->pdev);
 	if (ret) {
 		dev_err(dev, "pci_enable_device failed on resume %d\n", ret);
 		return ret;
 	}
 	pci_set_master(qdev->pdev);
-	qaic_pci_reset_done(qdev->pdev, restore_status);
+	qaic_pci_reset_done(qdev->pdev, 0);
 	return 0;
 }
 
-- 
2.43.0

