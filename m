Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499019;
	b=YeQujNj5znFE/sXH3ph7gHqjFSz9TZcXcpqXTumnkDqepkHaovUcgApxnqEFk9HIOBUz
	 dnzE9KVEyg8ZOB4tYDl3uUnHGkwMRAc0jQIWRB1NvHW3+48IZEGc6rkSNVP0bKu4k/sbX
	 6F7nABRFuhvqEvLYdXRg2LZio+4DwoBQPEV0D/BbV4Zvc+587UXgpa+FBILX9tWaj7F/a
	 o7JE3xfoj8PFIB74AQNwTUkVMMHxgWnsmrIGcdrCHKgypMnZw5eIqbRb6QkxfiAd/erqN
	 dpuUPOcZSqPy/sxPfAkqXql7zvAeO7O/c/4fG+SiVFVlTa1Pp/9+33UG+HK/QnTIbEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499019;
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
	bh=FA1TG6IoK/2DYu7HIMhMTF6ql6R0hov+Y3FpZJ5i3Uk=;
	b=tDXenHJlsCWk/DiCjJ7GknD7fCd0LeO1SUwkNYFulG/Ojfm6huGzvXFTxzD4SNSRTRaA
	 ftlLxE15yncMV4cFAMZsPn5WXHH2DwL9+/hxQwuqOuGnhOd83RZiWpWGYhSbMfdFDn9Ia
	 h3dedJ4Xd3GHnoBpeTkvAubty1Id7X3LLGrPY0siA1sQr/X389wB7ljEP0KS8cTabNxyB
	 703LAuqEPIw5LOBUQn0GgM2x8ts93mF2zgDvOrsf8H1pcpNpx3enuSejRBz/IDxNBKwT9
	 DiyHR9nVo3BUZchM35Rmccbn+SpWmXPCY97NFP5rppuy92k+imzOSIu7A5NqG5RhwgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Grkguoxc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.65
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010065.outbound.protection.outlook.com [52.101.85.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5241F606A32E;
	Thu, 17 Dec 2026 09:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5241F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Grkguoxc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lEJ3KDBdjQIlW9DFMQ4YRTUEbIGuHPgI8FoUBrcGwGSbdLdpjXO45z+1eL1TQhlE3nTDEWD1Ioj9KMHwbk2ndtVZ9PLMQWvKB7kkd+WBfkrrZPPz8N9pLrs+C1ve4Q2f5lOUxVbFWu4pNFtv4UOAfokKTLdqNZzrAs0HG/sf77oUlXm4gEoP5cfWitRSqyv0VZBchpYm3+9w37Hq6ZyYpPeEhdeQYkfpO9pGQyrNL6EqsK6tZ6ptjRgvZ1loCpubIx1atFxbimSkYbyhh4RHf/9tr+v5gPDxHKfHvK4OaS/O5KO+LsQ8FPqwcqIqmPUH5aZJ6IcR+ZzJ3zzrkZOcSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FA1TG6IoK/2DYu7HIMhMTF6ql6R0hov+Y3FpZJ5i3Uk=;
 b=vKe/JoMeTJvILO15pDJRZ9vCde8cKDyhQB6xr2OYQpG1BzWjmhK0FoqBq/kWmCifAVwE5UrVcDRJr5jBOQB+njQDgSNnK5+pUYnC/0UBEmUbporDRZXjUHBuqYidmyfYCihY9ZjThWsUxmmQWSrueglKQ31KM1vvcrmr379KxTSJWo+GQT5aIQ++L8kPcaf5dAK7L2IZd/CJLleS7Yf9m1iYvz8Mg0yZkDWOpyQSNOYZhsm2B3hNLF4f1+dCK8o0W/HgMJiE4kENn9R7ZB/X0S/z2y8dufEMukvIcZyE9H8uSXg8HNK+gduUfhzpVGiY3ix0/YdgefchcMj96YIjRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FA1TG6IoK/2DYu7HIMhMTF6ql6R0hov+Y3FpZJ5i3Uk=;
 b=GrkguoxcGhqr49TpjNNhJgevkAhp6RtPyeSwcZEIRwVpi6jnCKvjr06EmkAhepDaFo16WRebTZzmL1g6TA82QsZ71VGsT3oumCPEAfmFBNayvDcXqb0/tw3wvRosBmyoG1g8pLEtcEXfnI6se/nT5ipiWaVk5eELIwltGCwOi1kZ36MWAM3PxYqffQbuxsd3l5yyzV6rMnpHsPG9tA1n6q3mMXYX+O06vQgcJQUIwBTVKl7+RhS8fXQFQjC3+40sYg5UJ0HlANiDGAte7k/xJwtUrgegzuXrVIXDHjcOozxKDPDDDLonYYTJvjclodhOzA1M7pbQjlDGzylYaWowCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4099.namprd12.prod.outlook.com
 (2603:10b6:a03:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:16:55 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:16:55 +0000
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
Subject: [PATCH v4 4/7] cxl/pci: Skip HDM decoder checks on PCI state restoration failure
Date: Thu, 17 Dec 2026 17:16:14 +0800
Message-ID: <20261217091617.24097-5-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KU2P306CA0046.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:3c::12) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 2bd64941-e8e6-462d-6412-08df5c1e7e76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cwsq30me34pyJ0G1Ni1AEAesVBbR2X7byrbjPjYRlZbK9UC95w9hm3iO3YPZbdp2NfpwQSMaRNCTb8Dw3wFKgYq8bW398UYSwAy/mPJxvkQjh+9DszpnN/3VM/cf5IjvN2tdKqTwH+ziEaOmGJYjh/veWj15ezOyFn7zJS3eSrOGuM4ZYrABjR9WtWZNMmTmjyQlBVz0nBUHbV1bRm4Y1WtjVAihCZ+97M3dE4HJ/qAOTmnpPmJtkiWsYx9rPlbdJ/qXZyQmoiDnNlYWfyjJ3m5X5tG1bYUpJkcl/yUoSlQ3a/9foPnsbNLupvxfbY8s3Xks3JGrOOEVrirscX8EEcAZYiVRMqBrJK+bn2SHUxiEw5RyV17whSrL9BR7+jQ1jfC9msgQphO+Cdk3UFYBwJoJmoauYKEUhwf4vKgHKh99KZBrEdsew9Ey1Qelmcz03Tyzh5KccE0P01uMu3+Bc/XeOX2XlIqT9Qr/cPBuloyF89bpzVIZgeez+rpjn5Ka8Nrb87grl3IWk8QNKomEemVmUrIlyk+r29ALu1sC57KQE3uThExkE3L/NWrmQ6KndA5fYjgPNaLiAfZK1wW8Q5tYv41gnyfoayZntJHp6ccOjJEjPGXi4uoj1PGgdHClqzVyaiXmwe3dT5OckqKBrquJtLnAoVCpopJjpDWsp3asQQZ1MkuxZWg1QNBDRjy+Gyp1AxsyTYt5R3RTTdbevQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RQSNodStpjHK6h9tGI3JrLq44PY7kEMUNJPKj2LZ0kHuXHqnNDGj0Jeuig6p?=
 =?us-ascii?Q?12NGSYbe+ZiV+20CFdTLu/AtvVPxlNUdbJmvBlVlnKYdRrZ2vfvEpDnfGx5V?=
 =?us-ascii?Q?x7+IsOTfgoQRaIONsUDFgeQizVXdK5vhkEabhv+3dd5cYwch62YbfclGIHEl?=
 =?us-ascii?Q?tqEt6bfoIBpyR7CHRzoSWjYvaHgx/kcIRJW7sA8iZFA2WpBF9d7XSza37qmB?=
 =?us-ascii?Q?VuYnTBcs1skZixWc734a4S6/RzmA0zmkrSnpv2kybP8wuz6Hbq+20A32MRh8?=
 =?us-ascii?Q?/COplpGU7qYX3EIVLGoXJzRHTGP/TgfSyOM7GWmvqPlcImDdmzdzEG6oJPSS?=
 =?us-ascii?Q?uoDFNxtlTvcNZBuERlVS8qD//BIDZscqRzG8iq/vftaubpPkb/Z55w59szKn?=
 =?us-ascii?Q?bikALqrgJBvTAAK4O5WySObZwM0YnExvyIg7S3+0kxy54gBM2couC/jeqiOZ?=
 =?us-ascii?Q?X/E+D1y3P1IXw1DyvZ4PWRnoHoGr0MHFr797MoLu+FU0P5PNK0TGORWxU63P?=
 =?us-ascii?Q?Y0+KGmivRw0zGmdtzpdSUi9PjOKg6f/n6FHvIitg4s38UytHGnn38F9F98K+?=
 =?us-ascii?Q?7QpjgLYjCKRLWsIIVv+iHecAKkP179r938iFxnxguXN5GGzOaCNy+GwfO2ay?=
 =?us-ascii?Q?tq/evb9K4xYRQAqpUF1gco4lD+9XGjEe86cIKnusYg0hcqljHohXbMGUiBUJ?=
 =?us-ascii?Q?cklfO3RtsUcUn7AZVkXSXKytVxnd/AcPQRhMJmfBejP6yDlhe7YJ9dHQf8by?=
 =?us-ascii?Q?aAKOfW89W2xEtNMFg8ZKM1Xh45TEzHuVNKdqheHoXf/WptNpVpKK8K/xT7va?=
 =?us-ascii?Q?Rb87MvtxIi9Tbkh78yHoajnro04ZfFW4JiWCrkupjNlROqG3tbpuAgVXhEjq?=
 =?us-ascii?Q?YZiNtGL+zBDqacYnK0wJ4oxFQOUs/2K6HVIHKVGR5Y6h8OAw6PwpaWxfFzKz?=
 =?us-ascii?Q?QeT+WKyNzp0p76B95nZkS1oTaG41/bZ1s4wvC5cJm61w12CJSKyTHp32JRMJ?=
 =?us-ascii?Q?1OmH5kL+yo/Jq7TS2mMrETArHTRXfAx5Pw7nwpJ43ZAbGLq+PHumDbvHIPNu?=
 =?us-ascii?Q?RUHP1mHkWD1KRy+86ho12XHem89eYBC7ecb1NU/K+wEzbDMyl/cf243eGUOQ?=
 =?us-ascii?Q?V9hD62mecVHK6Em2Irg7Z5DJbymkCAubF7IzBYO3+3XLwkvYt7I6RZWgrM4a?=
 =?us-ascii?Q?aOuKziLFIGa+PzoFEV9R6FzASdOCanmOJKrM9ZkLAi3XeNVeFt9dPIDBknPV?=
 =?us-ascii?Q?jocWUfzxXsRD1XhnVsJ8Evosat9mvZPZuj14tIoPa/YW0mw6lVPc1cIsDaWV?=
 =?us-ascii?Q?eMUctoM4xkpPBTJqLe+9d0vZw/vOQwtQsRpgmvVN/bxhauZV9BxTFFpJiXpI?=
 =?us-ascii?Q?S7jHchC08p2bbKJ7x6ZTvl1tLiqRuPpVWXDyNYSSTI5ApNQbmJwi0ctpGx1+?=
 =?us-ascii?Q?qyYzarH7ux6nBzMx5Jw/gAmAl7fVevviDnXjLgSuzBmmHnFyMS7lECXMO3V7?=
 =?us-ascii?Q?EiE67xWQcHAVPlGeR2+61aLYOUocCpbXfLCaioUB4V9F3Do4abz8XPlZDG5R?=
 =?us-ascii?Q?ZQFRKVfDjbtHmgi3cYMAgegS9SPvYKVmm3bQvl3uePcnARLZvxUjYXv5h8Qc?=
 =?us-ascii?Q?Inpki2I9+UhxSSwyKEPNFGxMKWuogSTGXKcrI4H0K1fRAIRNqvWuyltyi0nI?=
 =?us-ascii?Q?BPHNoTUgUeqceMLT1rj+xopwJ1lXZ3Vy6U/4JgNBnCIQEHwuYZVDFBh1tpkL?=
 =?us-ascii?Q?Gh1Ksm5k7w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bd64941-e8e6-462d-6412-08df5c1e7e76
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:16:55.3209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YiU8WIo1/hhfBuABQk/fojs1M89QprlrB/kts4tPXmh3sdQHNJIKkzR4cz+mlQYI0fjPZDD1Qpp6EGKchjPghA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4099

cxl_reset_done() reads HDM decoder registers to determine whether
previously committed decoder state was lost during reset.

If PCI state restoration failed because the device was inaccessible,
accessing these MMIO registers may trigger additional errors.

Skip the decoder check when PCI state restoration fails.

Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/cxl/pci.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index 8911bfde207a..376bd8f96745 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -1107,6 +1107,9 @@ static void cxl_reset_done(struct pci_dev *pdev, int restore_status)
 	struct cxl_memdev *cxlmd = cxlds->cxlmd;
 	struct device *dev = &pdev->dev;
 
+	if (restore_status)
+		return;
+
 	/*
 	 * FLR does not expect to touch the HDM decoders and related
 	 * registers.  SBR, however, will wipe all device configurations.
-- 
2.43.0

