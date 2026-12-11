Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982122;
	b=aJHRGYdVVGoH4IPhI/3SyfJYc5uQfZb8Bo0Hz7ojDBWU3DWKkXwOtlw+7Ty5ivVv0znG
	 Sk9RdfbxmyAIzxb8fn0GFfQUz9zLR8BftqOVyMHw+zpl/l99Dc3P6ght4QSruTvL220du
	 oyd48bXC5awBQoAcDioIOXXDhDtc84DDnPiNcNV2KcIBe2UETM8PUuY1n3kgSkuMrxVpT
	 iH7SyM+TBv/DrgThojHsxJO9v6kkMLez4mG1QpLTdgkfw9MAr7u62zRv9z9W5bKwDstfI
	 GXqKhN1BiyVtqutZlp1Oz4d+d0+ZwywbKS5CVb5i3156DRG/bjNjpvqxgS70lsncPCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982122;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Hk5zPP7U2zMquJnI5x2ZxIN5cT5p1XN1s8VEmDL8NFs=;
	b=nGUCa27AqynWBUZIk6uIyj/ksep8Qw5IQt9pGSvY3W+EwB+dIfuOpqF1nrBdwZkokZs3
	 phAeDbmkDSDpd1DfOVmNWDc47McTA3CNZ7TuQKIsrZiRBlYmdMHbPkO/BZlVfXwIhkqzL
	 AJZhlhCUzhRJx7W/SgkfURyEOS+cpTfrGf5KfL77rwupi1Oswo35jBYsVumwgVCIzlGyI
	 CmWcEi0IWOps5X94uyJsdx/AxzGQzsfU+QwEYDNcQpqwaRu+4k6XjLW/yLVYEdZ6r5TJq
	 3BuEOqgNlXiomFKwAqrT+9UDZKxlkDpZQnNy1OVe/podWCr8gczAqmj1UOS1VrbO2qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=p3ghQiuJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.38
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011038.outbound.protection.outlook.com [40.107.130.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6117A60A3801;
	Fri, 11 Dec 2026 09:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6117A60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=p3ghQiuJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CXq5iXBOHjJxcmC01U/e0IWz/2mJxIjBSzcHllBfBHRI8xuT0/2PV3s1EbGVz8xv2oin1a0ehXFbsT5jG4BJDrLIKyMEYZ50DV3gBigmpq1fz7do21Ccx9WY62pXjcqfcXhkMTD9lQHUaxfE7dOa8bDMxWwXGG9kbR77XPp6xSuzxoyvQG5CUt5b8BN03SY/65JlHCr7+gjiUOSpNqyGqD+JtMCQ2KtzE5T62Ld69C5l5UfwBnp8HZ1w0/DG/f/Rcz0vCtrCn8EVGXGHu72gpynd/Q/Dd/A6SiJ7WmYDErsSmSSMil5tNUnQAlLmjeRpCTpBf+wIeN8NAAol/Me3HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hk5zPP7U2zMquJnI5x2ZxIN5cT5p1XN1s8VEmDL8NFs=;
 b=VETWp00eTLkdeU2bjUTHFABM4dSdM9FPimcm8dMH864UgZxyAxvkSym3OUCUfp3mYtk77lDNirQhEJ/JU81Xe6vQOEjQyJHf4Bl0YH0c/Oyaba3bkMUYUVDBdX2XS5nt0BCaTT7aDf/9wp3/AvGXJjN1LYUIZTVoofZqiFEML4OsBWTUwhamTiSLYP059+lDmubRoL4691F8BTNkHKJ8ZnS7RXsiwDVa5zwN5ekflOi6QBv1Jm0cN22PDXa7Kd0MbzEiK9x14roYC4XVd17XwK2vc4ClP8J/tcJotyUiIgiyzat4oqGSyR/IJOCMgsbq0TCpXVN45/7RbLcDo3EAYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hk5zPP7U2zMquJnI5x2ZxIN5cT5p1XN1s8VEmDL8NFs=;
 b=p3ghQiuJjKRFfQyAic5ch8RcDgBIPTF5lny0zMdnqfAWJ4kZMDOApBzNdSvz4LCMS7rSMWS7gGFfdkBlmUMHFmVU2US5OFcb88FsEhtRxgVHEjydO8OuQBekS2IEA3a0xmLAWNccf+Dz/8mSOfffZAA6U2SozbIFlBV4jyS2/qR7z78cDy5enaMaC/K2tKYXWyechtBFsX3GNlvdiqbxeOvp2CxLUN0RvW0JpPKuxDMKIiLNvjamA+MdzoZA0RJovan1pw893JORpXd+AslnlvAXyagh4lOxvjE2U0IaX1yoAviYIQisr8eRPdPzKtKVT+Gb0MYG2KSRpCHNxOxn7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by VI0PR04MB10164.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:53 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:53 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:25 +0100
Subject: [PATCH v13 15/15] MAINTAINERS: Add NXP S32N7 UFS host controller
 entry
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-15-9c196a0a00a8@oss.nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Stanley Jhu <chu.stanley@gmail.com>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 imx@lists.linux.dev, devicetree@vger.kernel.org, 
 Larisa Grigore <larisa.grigore@oss.nxp.com>, eballetb@redhat.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=855;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=U/lHfYRgj1EMs33fxI/lEfszGlRibOwgnkDdXzIRbq8=;
 b=Oytg+2zyMePxGN+JULj58TM9j4B8A76BSuRNpORry3xky+nuiJ2W3EJCv7VQo7Qgdbuo7JJnq
 ilgm+78G77ID0X3n6I9vwo+CT4EfhWXwKOyFwLPmO7S3LpCawzLdOif
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AM6PR10CA0092.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::34) To MIYPR04MB12551.eurprd04.prod.outlook.com
 (2603:10a6:290:78::24)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|VI0PR04MB10164:EE_
X-MS-PublicTrafficType: Email
client-request-id: 271ffe4e-1536-47b0-8fd2-808436372fb5
request-id: b17fd637-6e29-4cbf-841b-08df576afccd
X-MS-Office365-Filtering-Correlation-Id: b17fd637-6e29-4cbf-841b-08df576afccd
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	wDR8ojWGEtwSxKoUIBbtmjweSO2ANMS5MBvPWtZfnk+oTb40uT4WqQGRVaTg0INr+oLTRPIRlDDnbrN+QSEHRme+6mw08cRmvHdldOa4BTutYo86Q0H/MGY1W8iA+O7f/vpmUUz3PM0hFYwkIU285pvPRmg5nGj+07IDDns3yzvXtZ/j0eBMmFGqsskUJPJ8z7lGEdSsPWbLJw1lfn9yHMivPH9B9qrVfbZvvUfmlQrTGp7jYESmOy7hc0y4RRmPPLbvVjsIZtL7zC2KEl57W37wQNwuiyGluiDiCMWrtbh7Ur4hX3ZW3uxQbaJXJxD/c0wUb68an1HWPCjYm/9TkeBzKOZUtyt5rqeBycIBWenxGwkEaEPxAtlvqPTLo9idGcLGS0btIp8tY4yZEvBTJQFDIX6+OzibgmY748hpo2NrQ+mezwbGOZT8K3DITbdrp4d5eHKs5RMt676z9cQfpSkOLZMyH9q7vSDE+dLmWO+ZbjNLDcg3yDZhABWDptwyVtnYg+t1M4HiQeU9eAeJXXnTxDXHkmFNh4QJJ8XoOxE+VXj2oHYbF/cvLG8Ztx3Sp91rdPZMQXnyD+RSSp2pBXeaT97Hx5nMKWR6aPnKzM2VVUG/cm8YQ1pTMNPluMBOuTmZxzHuNrtqrkoOJMO3+35d+Cnpm5+ZH5YZtco+zjE8VjlTuN3Jc82SLp3FKuUbg1HR3Pb/66XBtY5xQ4pKvg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QU5FNEVBdHpHNDE3RmROZGtkcEV5aGc2NG9VOXAwenRZU0o5akZlZDlYZGpN?=
 =?utf-8?B?L1QwQ1lKZnN5L1NPWUV1c29aWDF6S295VUdJVHNkZ3JHNG9IU21yb1BXdXk2?=
 =?utf-8?B?ODhmTlV0LzExOVhtalRjY1ptem5NdjV1MmYwMFpUYXlBTEVjdVBzZ1VNZFhm?=
 =?utf-8?B?WnFhTTFlWDFoQStTbVhpWlUvdFVMMzdJc1hzaitnUFFtTnJGWEw3c1dUNDJI?=
 =?utf-8?B?N013b3NFRWY2eXNxa0NFNjhZck42akQ5SWFjT1lCcUF0LzJkQ0p2OWlaR0cr?=
 =?utf-8?B?RmJZZXVPb053aC9aeWpXMUxIVmlxSllLT3g3Y212dFBxQ1lvZ1dwa3A0eHJz?=
 =?utf-8?B?Z1BkVk4xMW9MdnlQU2FaN205TWNSdEJIdmNFU2hmdmp3bzBCUkVNaWZ4TDM5?=
 =?utf-8?B?Z2lMcmQ5R3lNTnN1eXNGRTdvMDRMNkNoWURoNUJGS1JtNWpRUjZFNk03NS9G?=
 =?utf-8?B?SmV6M3pITEpYcWVId0tUcFhuV3BGckR1LzUxblZPejFwWTZxTGVEbVgrWitQ?=
 =?utf-8?B?U0FLK2wwN2pMYUJ1ZmUxaEpOOUtrWjcrWEVSWmJuTjFPZEpsbHkzSFE3MUVW?=
 =?utf-8?B?RFNtMmRuV21hUzM2b1lNVXowSlJDZjdYVzdibU8xRDNlSzRWdjJCc0lDQW5t?=
 =?utf-8?B?bkpScmdnNFpkeWg0Wk5UVjdYOTA3VU9HZ1B5UVhTbDRZMnQ3dlQvWXlVOEtD?=
 =?utf-8?B?TENMbmlKcHUrdWsxQlQrYkhZWU95dWcwRUp2VEhtblBrWnZyeTRISXBWR0p3?=
 =?utf-8?B?NGJ2dEQxK1VJNlBzZDNjVkVTV3BnT0RMRHd2blVCc1V4c2VPQ1Z6YWZCZXpu?=
 =?utf-8?B?U3RWMGtlU2xEdnp2bE5vc3BFRlhVbHdWblNRcXFoKzgrM3RjRVNkaEFEUEhK?=
 =?utf-8?B?K3oxY21IT2IzR1hJendLNkpETy93dENPVUxtcjJWQVdRY3hKVC9HQXNWRUFj?=
 =?utf-8?B?Sm5BdHZscktZdnJnKzRnNG5xMVB3YVkyWmNCNXZXUjJ6ZHd1eGdRMitWRW5Z?=
 =?utf-8?B?S3lvWnJKSUtkcTg1VFRCaDVrTk9xV0tZbU13eHh5aVpzbEkwbkxXOE5YeHdt?=
 =?utf-8?B?R1FmUlpySXlmdjNYK29OSC94R3A2aXVBb3BsbDBhYlp6NHYyUWtyWWYwTDVq?=
 =?utf-8?B?cml2cDhOZmF4ZDlPaGZackJhY2Y3ak00VkxhUDJDNVZOM096d0NicU43eUdZ?=
 =?utf-8?B?SkVXdkFhc29uaDZ0Tmp5c0dMZVRqL0wrVXhTTFdDM2FQRWVTbkI3WG43cEZa?=
 =?utf-8?B?amM3VmxpMFNoWFlVNW9MYjhEWlZtVk5leXJuczhhODZlQnNnSGNoUThjb2N0?=
 =?utf-8?B?akFHYlhrV1J0cGZTWGtUVlhJdkhzS051Nk5xMnV5VlVoMGZvTjdqV0tWMUV1?=
 =?utf-8?B?dFV6cTQxako2aUpvTVYwVEFEMlJUTWdIZkFqVTlFeGtMd3Y3dWZOak9TWlZn?=
 =?utf-8?B?ajFTY293VkY4WWdTODZSMXBvR0NRS1pnb3VWWG0xZVZnZ2Jxbkk2bkprUytU?=
 =?utf-8?B?dWRRYXM3NXBTTHJEaXl5aVBKSFVrNG5WeTQ4MkpkdTlPOEthWG9RcmZMNVpZ?=
 =?utf-8?B?dm8vMmdpdDZtTjdYQU9YOEFNTXJqcFgxblNuc1VHalM2RUZDZ0dNQ3FVZHQ0?=
 =?utf-8?B?aWwvK1JrTWtoUkthbWJ4eUgwY1hONyswVTFNR2ZXSmE4bDZ0K0hrUzRvblo4?=
 =?utf-8?B?WHJPZXk1SjQ1N2g4ZCtVNFRPVStrakkrQ2J0cmRHbTJPTEMrejlTb3N6ako5?=
 =?utf-8?B?L0lXaEpRbXVMQjBadjFNcWNvT1QyWlFZZUc5YTN6bExNOExUc0hjZzZvVzBR?=
 =?utf-8?B?T1hBczJGYTRORUdGL3JUSmpKUU1Ib1RIQ3dzcUR4bmJPZ1FnR3JYbUR1ZFhi?=
 =?utf-8?B?azdxODQ3Y3Z1ejhRVlpwcGZkSnhhNEQyN3gyOWZEUHJGUGdkeUdlVzZaWTJ6?=
 =?utf-8?B?WUZCdXN0OFAzUFcyK0xqVktzQTdOY1Z3WnYyOG1XYTQ4bDMvV2Z3VnUyckFh?=
 =?utf-8?B?Nk14aGFxUGprV21PK3NWSEJqd3lROGF2YXhlVi9lMlphUGxDQjV4aEpzMEdu?=
 =?utf-8?B?L1hYbUVGeDJvcVBJRmZlSXIrL0YvbVFjcUN1aTRyVUdra3A5K21qUHF0ZnhV?=
 =?utf-8?B?YUdqTXlLZU11QkxuWUNCTXFBNTB2Mmk5STY0RVkvdWt2UGp4ZGswblU1RlhY?=
 =?utf-8?B?ZTlab1gyQXVYc3VCM21vdThSb1hjc1N4RE9UU0pXNkw3WkxiSXJLZFB0ZzFx?=
 =?utf-8?B?WlNTZ0paTHJMVnozeEtpNUo0WTZTSi9sVTl6UnYydGUzN01tbnVEL1lqdHpk?=
 =?utf-8?B?M1c2K0xSRVVGZk1sVHIzbmRhK0Z4QWVNd0RkaUlaNGVyWWRxaXU3MThUTSsx?=
 =?utf-8?Q?iLdMf5OcLsKJTKsg=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b17fd637-6e29-4cbf-841b-08df576afccd
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:53.0040
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GAfi7iQ5jTZkAMXykqCCOB0qqtolV61npFBtXVsO6VAyy9NnnlGgpNrlFHtXAH/XVLjFe/CJGCP0JgwoOgkvSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10164

Add maintainer for S32N7 UFS host controller driver.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 02ac35ecda70..5ac05704301b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28839,6 +28839,15 @@ L:	linux-scsi@vger.kernel.org
 S:	Maintained
 F:	drivers/ufs/host/ufs-renesas.c
 
+UNIVERSAL FLASH STORAGE HOST CONTROLLER DRIVER S32N7 HOOKS
+M:	Larisa Grigore <larisa.grigore@oss.nxp.com>
+R:	NXP S32 Linux Team <s32@nxp.com>
+L:	imx@lists.linux.dev
+L:	linux-scsi@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml
+F:	drivers/ufs/host/ufs-nxp-s32n7.c
+
 UNIWILL LAPTOP DRIVER
 M:	Armin Wolf <W_Armin@gmx.de>
 L:	platform-driver-x86@vger.kernel.org

-- 
2.43.0

