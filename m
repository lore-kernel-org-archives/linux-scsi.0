Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499004;
	b=X7WF+wnC7QNPpSk71NFL4/lsvh1pVe5MJRiqZ2dlgW4cyjcjwcruC6m2A5h61o1bQjND
	 kAxkLwNugDkJ8OzcSI/x9sU73ffLLaEOzHFl2gI+u1dVBis5OHT2GS2FlpK7iWZguTk35
	 WZ74pTMFK5uRloyCYsVTNDPMBAF7OQjKqS1naut+fFeFP22qM2Tm4P+5ayvA2+j3H7pWe
	 Qv+ptIEeDR2mxzxWDyo5NO+8Jqf7O9hL3q3Do4henrxISxaLeyP4RRaAqS+3bcQcbeje/
	 3BRvGRpsbfOYspWtEaY97F/Guslcl+46j4Shp+8i4VUVGBtuCjB/U+ncr6j0o7Eu4WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499004;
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
	bh=gYNjYXco0PKZcqHapcLjtNyEwzN2/gD+4RzBawxun/o=;
	b=id0XYJ/p79S9giB2EVYzvPCazNgrYXUV9wKoQnhhHhTztyqsLzIhxrZyNdRKM4YWWJzr
	 aEeDcNs6KrMg436hnZxvFjxyh2xJm3RGbWNkb9BDv14dh89MCTIogoLUuqrXMNfO303oe
	 sliCAmJVIvLHVc/M3t3Fj5ABKinh7faCZ5NAKA/XcOUXmjGbaVXdXiTlumt5in8X+Y0KF
	 QwQBjkWSioEeSw2W+o2IceRlP1ZoA/sn9MPNRFBFPGn5DcqRQFrZY/R/DCyW0TlTUwqhU
	 bDbgvAEVlfKDdwZCKq0aCrNhjVVyaWEd53BiUcJ21Me6kE+zrZli5p6ush4ZQXVPr1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Cn8Ehmp6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.53
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013053.outbound.protection.outlook.com [40.93.196.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4BD606A32D;
	Thu, 17 Dec 2026 09:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Cn8Ehmp6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jzTmNVlySFV8GmueWOTdWRGRYJUHRJP5dPwLFYujwA09y9o9lMiBBwb0XDR85Gg80ve0e1mGm3yqTrpvqdTX2VsNhF48jInEZvw6wEUjgmpMZw38WSj5fS3XxyEVGOzynZijxFBq1MGlRYTm3zeAiDBFE6zI8yqz5DZXy1xuZq5ppGI0HsMO3keUr43+kDD0mIXEPa4f9wyYiJ085itlM6fJnxDXlF415mXcI6QKZkGlnF+9V3UkGt5salYhva8kWQxakZTJHT6UOfH3aOx1qpo72Be05HUBQPos2m+Kxtx0MJufl+mnaMktY1peOPiIsNT16lQtbC2ttP5XTzuOKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gYNjYXco0PKZcqHapcLjtNyEwzN2/gD+4RzBawxun/o=;
 b=eGuV1GpZTkehA2NEZPglaYofdW0ptxU8iC0heGP52aOxD8qRJlxvnAAhmIAE+lWxmyuDPr/ZOasvl4TwKLLHUbjCsPOWDGZhvKZvnFf6h0EEdHX/1yxe6Bc5jvoNVVceLrn7QXpSP5hQYdjBog7bZthCp7tbaEgmWhGmtqKAQnNm0Lg7g5j2kW9jxPdfRGV5wZe+eQpWagsxRwxVF77FjFDGHMleZNiR39ED0GASB7yItncUjVSfZw6N4qc4TrOmzxEeQZCn9bxqGO8njC9k5PTo1vbFOFkBoAb34yswfEgq0Mw+WmCwSX8nhzW17CcOqRpLUhAsu/Zdo79KkaHjCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gYNjYXco0PKZcqHapcLjtNyEwzN2/gD+4RzBawxun/o=;
 b=Cn8Ehmp6ClXyzpxLIgTzNZf7GTcPOOOe9FYsJXVgwjaneF4uP9y6LVi+axTlvN9eNPkyesK8Wvw3BKgXWkEpCxQ5OBUlcJcwvEZ6tZYgCmf8Lk2YDDgLKo40GLParIR5HJEeLc3dTvi18jqKGk7cRo4gOtWAX4TlXOLPwfO0gj1RtlV7s5/oZKaxwB0ZZZDskHNSYwlstssedSCi2qzCOBel+1kCPxzT1Nvb49bfeje/UDMc35CgEnFKg877rR2HvOpEb9hxBwqtBMxfHhZQFveCVKZRvUZaVjwWHNccRz9n2xHd3cikMuE5OW/CQn//bA1KlgrkYTQ5w7rUNUHK7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4099.namprd12.prod.outlook.com
 (2603:10b6:a03:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:16:39 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:16:39 +0000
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
Subject: [PATCH v4 2/7] PCI: Propagate state restoration failures through function reset
Date: Thu, 17 Dec 2026 17:16:12 +0800
Message-ID: <20261217091617.24097-3-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0031.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::11) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: edd46889-9d2a-43d5-9bc1-08df5c1e7507
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261102130727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	CK3CY8ZM/EiFi6IH2fZB4nDaDsfZTW1BpaXI/dcgaEe3o0E0LDidp0lE0ZxEpihRpfJNMtsLuzeXX9KDDPVW94YRVArK9OMHog0b82yGeu3jziBolZa/yzyv9ux09pTbIaXab86I5iQP4FwwfXGXKwg+weHAXB22K1HFVMe70igevMI85d6hxOW08oNkeKusiAu07jKLUqqtUrIWCbvyaRAb2GdcnlLU2JYmOi3/usDL8ZpYi4N57GLbQHQU7MZnJO9zP3gWwMtxXepeYBa5BiVU9C8oSj0lDhUNs8NndDT/6IUxG0MmuxXpvr3JtAUnzCk0GroT8o7EB7OxteeImdD38zn1Tm8sELT08AlsFj7X42QYEn+wll5QDVDIbIG3XVz/u23NRh+px9TvjuVQQXBplNo5Ea8xbRRt+pXqEiItT9tqtYlwdktzltlVTkw90WeEddeZXUT2915iazY4dbLG9K4vLw/e5qkAw2f9ABXuSY79r1e4MNjJf3GzIea0+2kSfAnRTQh7vmhUW/51oX1GaKY7NjaDisPlnhrdvoVsY1aQW+sOWnR8JQ/brPAqNIT1kpyFvg5RV22xrCV2mNVVA9XKomWs3T1vk8q+cMWHG1qmta5IZ47ATDdvAyK4MfnF3a9ycwN+lgYYklBMCwYxB5VQBsPWdH7fLV2uQfgpvUA+qpbcY2adIC4SyTF/4t0L/RGBvd44zaVPLtm3ug==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BnDTFPd2PsIqQoT7qUVitlzjNRpNwqAREVs23KoVX9oVOCYukFSk6hkqbOCP?=
 =?us-ascii?Q?tlxyIsY50HwiHx53U6c56aYvNSq2lN02yi1BGXUyo8ZNaHo6X39V36dnxZXM?=
 =?us-ascii?Q?QDB8lvmn1374OMKMMcY0OA19ZeMiaLexoXUdp5cVIXnVEFxDgUqiiGZGm6SG?=
 =?us-ascii?Q?csmIH5qVrbOnkt4nAmds/7TxC6F9gFmjp7UP2Ws1j/6pW5QHukcas/gHupyN?=
 =?us-ascii?Q?dyQDmKmrTMbRp02eKdna8oh5FL9nDIxMvTRKWkd9b6fXykhRRofiYpIZI7IS?=
 =?us-ascii?Q?kRSSeX80KAaGtXQcvtVjleHOPSP2++sxFousGTallJzM39iWYOyu5j/xLPz/?=
 =?us-ascii?Q?QXiffTb7ENDFHerW7WgW3DiPOgpSbNyN25ohVZ8HptK3hNWINpxmObsDo0t5?=
 =?us-ascii?Q?OpM9xk/u1JQRJYSDX7ljRqgo3T7Uzgv3O4cEHsoyxnioBw0Lp/XQdKhuNqwb?=
 =?us-ascii?Q?qcVIHLpuzPrZYqqYDscvdOyisPl0zPlhBYM3m0JvGV5YEgD4AejKcgoHTqwB?=
 =?us-ascii?Q?zKLfkxT5y+tcH6tOfBGIEagzgRkZ07zxhUsMNi3yNW6LQbo9PMHFAoJWzBf7?=
 =?us-ascii?Q?n5cS3/JMaxdmSURN4021NDl8NqBnIS61pEQz1kXBS4mdd88Fl7Jbky3TRCFM?=
 =?us-ascii?Q?RaZEt1U+zlnHbvZHL61hAy65u1j68xovKwUlSSCYg+u8AMN4v9KzB1RvjOny?=
 =?us-ascii?Q?VZrmHlWCPldc8WWqvw5AKqM54D4qvNxrXi2lOOMUei4jxYbC9NoOTuynBzdG?=
 =?us-ascii?Q?LLoBk4KWk/VjPDGLsfROCPfbkxHeUWo/E5xMDi6klzKu7ZBqnjbKaseh1Dx+?=
 =?us-ascii?Q?gDX1ddY/pp9BzPNqEXWcIrA5zCYWAoQeYhr5DEvWpynVBBxg/wS8gvaZjSru?=
 =?us-ascii?Q?L0o37EHSm7VCucFqN4rryQQaL6OvHVyYy0NsNbSKg8lEwLxXsvnsB8vF8zTq?=
 =?us-ascii?Q?rElOBNixLbVSgrWoqOLzsfqyUelD/XpZzy/EhcFwzxHRiUiaVhYQR5m1s791?=
 =?us-ascii?Q?znWNcGTQ1gwrJM/6nfxfCJaD4LW+IQYmZpnOw4mePolatZics/uO/iSiPxrn?=
 =?us-ascii?Q?njKp4E188voeD4n6PNYZNqLYJtvZbyU3kLGGSCK3/w+Id35SO4Fc+Py6FQli?=
 =?us-ascii?Q?0js8xZrc8YagpzY31r2zcmCeqF52SEMH25MAlzfU4yiWoSeoihL1Sv7G5vFf?=
 =?us-ascii?Q?CKqeYyvv29/J76tXq9vRJ2zhckd6ffOMxgsLP9hxqNbwWbvoHNuO0hYbuixl?=
 =?us-ascii?Q?EsQlo0paOaDv3PGGHwkk1Y+7XzmYgGU5j/qyQKWz3ldWVmwcqRd7Ov7DiGE8?=
 =?us-ascii?Q?GnSusNxpAVsiucuH29nuHQGB2g0dFF6hy6z7kCnJhIpoqeOCJdTYibQtwbGx?=
 =?us-ascii?Q?Gf4B81x/SGyupHLKVXk5+GRNYPSLTEO0nCu0sQhauyxDeVq7LOssl2VCiz+R?=
 =?us-ascii?Q?afrb0nt0mlZbu6iH9GNKcsiwS8RfZjPJdCoXp5z2M7m8fyMzly9Ns1P90K4w?=
 =?us-ascii?Q?O3uLYGbyTU/vS6l+Gf3dO/cPxWOZd5SragUr1Tm6BfV8BzdtFGhjR5YqM88Y?=
 =?us-ascii?Q?kiNLCS0Lh1b51GyNDTYshr7ukO9zD4ITifx6LCoA2Mdt372RgbSk3Xbrdiyg?=
 =?us-ascii?Q?f943v78yFpN3qCUwMEWr9uC2oOpITz9Es0jJdGjXcZvjkgzdxUx2qCTZsd1X?=
 =?us-ascii?Q?F4Wf47Wt1jbB/O7hKiamAyh//n6zTTr7sH9HaH8rE8wVXHsg?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edd46889-9d2a-43d5-9bc1-08df5c1e7507
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:16:39.4839
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JLqUwQpv0RbFdvHA8OqD5Pqb2HeB8LnU1hQCVXzGlSTNabGRV9MPlFseuhOimjDAe1dxXGIHQOUN1bAGP3/dhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4099

A successful reset does not guarantee successful state restoration.
Currently, PCI function reset interfaces return only the reset result
and may report success even when state restoration fails.

Return the restoration error if the reset succeeded.
Preserve reset error even both operation fail.

Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/pci/pci.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index ef274cd4e48c..d4cbf4ff25ff 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5184,12 +5184,13 @@ static void pci_dev_save_and_disable(struct pci_dev *dev)
 	pci_write_config_word(dev, PCI_COMMAND, PCI_COMMAND_INTX_DISABLE);
 }
 
-static void pci_dev_restore(struct pci_dev *dev)
+static int pci_dev_restore(struct pci_dev *dev)
 {
 	const struct pci_error_handlers *err_handler =
 			dev->driver ? dev->driver->err_handler : NULL;
+	int ret;
 
-	pci_restore_state(dev);
+	ret = pci_restore_state(dev);
 
 	/*
 	 * dev->driver->err_handler->reset_done() is protected against
@@ -5200,6 +5201,8 @@ static void pci_dev_restore(struct pci_dev *dev)
 		err_handler->reset_done(dev);
 	else if (dev->driver)
 		pci_warn(dev, "reset done");
+
+	return ret;
 }
 
 /* dev->reset_methods[] is a 0-terminated list of indices into this array */
@@ -5317,13 +5320,13 @@ void pci_init_reset_methods(struct pci_dev *dev)
  * from __pci_reset_function_locked() in that it saves and restores device state
  * over the reset and takes the PCI device lock.
  *
- * Returns 0 if the device function was successfully reset or negative if the
- * device doesn't support resetting a single function.
+ * Return: 0 on success, a negative error code if the reset failed, or the
+ * restoration error if the reset succeeded but restoring PCI state failed.
  */
 int pci_reset_function(struct pci_dev *dev)
 {
 	struct pci_dev *bridge;
-	int rc;
+	int rc, restore_rc;
 
 	if (!pci_reset_supported(dev))
 		return -ENOTTY;
@@ -5341,13 +5344,13 @@ int pci_reset_function(struct pci_dev *dev)
 
 	rc = __pci_reset_function_locked(dev);
 
-	pci_dev_restore(dev);
+	restore_rc = pci_dev_restore(dev);
 	pci_dev_unlock(dev);
 
 	if (bridge)
 		pci_dev_unlock(bridge);
 
-	return rc;
+	return rc ?: restore_rc;
 }
 EXPORT_SYMBOL_GPL(pci_reset_function);
 
@@ -5367,12 +5370,12 @@ EXPORT_SYMBOL_GPL(pci_reset_function);
  *
  * Context: The caller must hold the device lock.
  *
- * Return: 0 if the device function was successfully reset or negative if the
- * device doesn't support resetting a single function.
+ * Return: 0 on success, a negative error code if the reset failed, or the
+ * restoration error if the reset succeeded but restoring PCI state failed.
  */
 int pci_reset_function_locked(struct pci_dev *dev)
 {
-	int rc;
+	int rc, restore_rc;
 
 	device_lock_assert(&dev->dev);
 
@@ -5383,9 +5386,9 @@ int pci_reset_function_locked(struct pci_dev *dev)
 
 	rc = __pci_reset_function_locked(dev);
 
-	pci_dev_restore(dev);
+	restore_rc = pci_dev_restore(dev);
 
-	return rc;
+	return rc ?: restore_rc;
 }
 EXPORT_SYMBOL_GPL(pci_reset_function_locked);
 
@@ -5397,7 +5400,7 @@ EXPORT_SYMBOL_GPL(pci_reset_function_locked);
  */
 int pci_try_reset_function(struct pci_dev *dev)
 {
-	int rc;
+	int rc, restore_rc;
 
 	if (!pci_reset_supported(dev))
 		return -ENOTTY;
@@ -5407,10 +5410,10 @@ int pci_try_reset_function(struct pci_dev *dev)
 
 	pci_dev_save_and_disable(dev);
 	rc = __pci_reset_function_locked(dev);
-	pci_dev_restore(dev);
+	restore_rc = pci_dev_restore(dev);
 	pci_dev_unlock(dev);
 
-	return rc;
+	return rc ?: restore_rc;
 }
 EXPORT_SYMBOL_GPL(pci_try_reset_function);
 
-- 
2.43.0

