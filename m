Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982116;
	b=o3vJX1159C03Jgzl2Ca/ewjD2VCSi5Sa61rbkcQ1JXjv2nr8f9CsTxSFu4aime1snu+y
	 e/QVfrTJMIK5lxaC718L80CBtd9Hq3ajNnS6faRfxeTLtWJ/KOvbm9FwFfGHoFPXcb7KR
	 dtSLM61FcF0bgPpZYQSjif80V0yt4qTZXUNIfztEn7sF3kNv/7p1zFZSASWQAaER+YHSr
	 +Yg/vL92skdtkmyPhFxN3FFfRsERHx3nPi13/JjBQbDwYnNjNZbORVPwMjJPl6wPJiFrH
	 HvSL6TcyFMiIJr5YgUQRITWgMjRl/NvBIdTKDmElVHUbEwLSi52vkMJVqtlWAJFpdAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982116;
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
	bh=WpI6uMCc3UvYE/eDNEZenLD+oOiV0E8HgAPPenUdOqs=;
	b=g/r1X3E5wgV72OGQWFCTaKOZLf84K+vDsM16e3emEkTuzAKU9cKr9s/uXh1yGtCCHkBf
	 5uz5eelupaQ5rBfUGCrTNtQCdbJ6gXyqRRycqW5wrcvCx7FE4q1kxJ0m7YCkesDyGhPbP
	 BkJp21feNeMMBrFnAHCOvSE6T0d2ZR/b3RBDUZM+s3HHaPAuH/NMlWad84w17PchBBlpJ
	 sYz4jGxeUlEAb/iSQQCoAd4TGHYDKWMwDfUUeu5yn7sTZw5EuYP9jBgvuQUBRMci0k5B9
	 fx53Z3Q8cH7JOCfcua1lWfTSpX9QCjuc4Zu9ODCDi/j4m88Ohby1Qy5lBI5h99NvI8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bJseqlGD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.65
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011065.outbound.protection.outlook.com [52.101.65.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A01B60A3806;
	Fri, 11 Dec 2026 09:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A01B60A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bJseqlGD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YwVcVC5Pc41MYcegClCbY0RZrWmGUJOykdqoT/yV4ew4xuwWLwq5UrjQzhym0fxP8+rO/jQqFpKHYdYLX08Qo1XLx79MQ8CzEWVeZ//MBN5oUR6qFw2ol17OUuC2HXy9Nv6hj11QtAMVCgMzoY9+U8Y/CTdaw6yJEhpi4Mz9axLCts323rnPSl4Mozf8xavzZXT9D+35J/bhy7mds5bViFfGy8UEBDMwN47XTiruHHZPxdIPo905dcjNgMlnGOJ2xIT+GxP1yiN12Bq7UShnJOGbM4iNasN19N+SdQxyRqybdwN0LB9PuvDY11Oxo3YvSnIhXk6RPtLbca1ivhADSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WpI6uMCc3UvYE/eDNEZenLD+oOiV0E8HgAPPenUdOqs=;
 b=adrcDshsxcXP39lB/qU487YbPYQgFLq59YUYRwWZIOrCNY9uuR6IlIPIh24lF5kmMk0cAtPsUPh69ZWclnl+jZNRQlSJ6WImf7JnYZDHnADrm1rHncB1W6IxgMhu/YCkG8+84N/EPTzhzpjR8C80ywBFTeiU80Hkk1bRpteNk5T5cHa21BHa/C1a8gWXcdMXr+zbfDtNOJ+2EUlGMOlltD2bLsYjzowNBoghPJTCRpxSytt53/0yvh0zjzqS3qNkNA/8k1aHe6e3NmfXbIFOaF9iLNKM1RGuu9zO/g1P9EGRQ60H0rL1XiOP6JuzFzFAiXdgBVQyi3BZMDXjkC8PfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WpI6uMCc3UvYE/eDNEZenLD+oOiV0E8HgAPPenUdOqs=;
 b=bJseqlGDk8UIAoYcDFKiP1ms+lrox0F/BwriI1WQQ6H2Q7Qr9XAOIcBGZp3TGMMROEEvZBHIwavw6aXzjb+qIohXtP8gymtALnbyBlN4v1P6egyXZLzkVyZGlrojOsuZZAEkJCWQiMR3VmcLJiOm/Q4e0m7endw7E4Ble5dY7deuqCHjEJerElusVWdp/7TdsI37TSGkoFIZelvjGDH/UXL3NK+CiP4tVZCJLQn1Dy3TeKpV+lhNXuiGcyBiF1Xgvk6so70sTsbNgZrNUH+Pg+KA4Xqlk2oyeqLixvf3XOm3wwoKwVLnQMaWNhmf7uJXGQVye3BlMYFK3sDLdrmUuA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by AS4PR04MB9434.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:48 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:48 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:22 +0100
Subject: [PATCH v13 12/15] ufs: pltfrm: Add a flag to manage fixed rate
 clocks
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-12-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=5794;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=gfpDkcJvEuz9ohkYzalTe5JXhCA/VTTkJXlX970pQDU=;
 b=Bfyp46vWdJ11OlTWx4LSVH63dsAHXBJ+T01bb83qprFHSuniZ+p/gpsjsawN/GEykUXlcteNg
 b7hFjEtCqF3C1tzagOwGQgWNMNfsTDGiExyrJX9PDNmIVXxzSSJ9azf
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AM6PR10CA0069.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::16) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|AS4PR04MB9434:EE_
X-MS-PublicTrafficType: Email
client-request-id: ac4c4c64-f95f-49f1-85be-b788c131b7df
request-id: 46e8d4de-09f1-4371-e6b7-08df576af9da
X-MS-Office365-Filtering-Correlation-Id: 46e8d4de-09f1-4371-e6b7-08df576af9da
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|366016|23010399003|19092799006|22082099003|18002099003|921020|10067099003|261022075727099003|261009223027099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	8r0V0na9KLSq1M0P/02qIJpffnL+TsLMLRBE2+mUl//yFgVJvaYBTVr9jI+TDmCT2Y0jiHKhwqyDG7C6dXzueQndEs6/jsqE5u+YFryyqx5EGOuaVOh6xAiJ1HCaOYs7IYzjhcuyK+nSkscK1zfQUKvL7mf78sGrwXvumjX9G2xbRuAxPX2PwRBglZGvPhteTo4W95ZxOIuZhF6fRlpASA9VuEyX1GmzDO/08gglZyORNQaYzdgR9Fw4XGJekvJ8psc53UGpHD3tHYleZSAZzkZ9W/95PFPb6JLKbV3uzY432ujDdIA7nfMIZck6HR+n87Tqzd/L2M+j9UwFqz88+d541y9DHh19SGgA6mqlTh7OMHYajyFPUOidJ9DSUOYunZcdI+hhkda0HB/vdgIoVlCPfevGo7kgw9jz3yU1LI/AcE7wjmG+bOPx8FWXHYZvYSPe8XiHa7fjwmBS1ow5aFt8fFxYFgCPSpfsTcrykY9AvQmixh80BZX3YwK9fdShF5BTAI1Kuejj9D/oELYAU2NCnyx5dGX4lqQQSEnHb98QP1UV5I70zyn7KIaQQN4bXz5oT8SvNtIe71ZntDAJ7LUjSB/Hu1eHFRq8zsMXgjhKjDFJJ0snOPFhTeWNhsx3IJakQI2oBc1CTWY1RcJLsSgacBlMZuxbtkJ2ny8FrT3IKcCot1gIyAa51v2euSlBNn+rM813JixBauTJZgrDCw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(366016)(23010399003)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d3dYazFWNWEwemR4YkNNMXBYTHpidnhNa0duOURtSmI2c1ZIMm5sSmhiL2Zz?=
 =?utf-8?B?czFrVGNZMjQvWnhqTnN0SUtWT2RIQzBlR2p3ZmhHcDh4L0dLNXFxb2ZrSXlv?=
 =?utf-8?B?cHJqV3l2cDloUmtRdXZocWtaRHRia3hEbjMwaXYxaVBLSUxscHRBV3p3ZEE4?=
 =?utf-8?B?TUxMSGRvMmlKemR5ZmZRRm93ZUdVdWJJTlE2Yk8vU3BaMmUyT1RBNDE2azRu?=
 =?utf-8?B?QWRHRHZTT2Z3NS9pTFRyRzg3TXFTclpQNVdVT085UlBsQ1RaMXh6ZHdBb1ZT?=
 =?utf-8?B?SUpWOEkwVnpvS1lIbG12Z1FmSEhlcHp6TGhmKzR3Rm9iR1dxZjZjemtBK0lm?=
 =?utf-8?B?eFBsZ09IUjlTenljd0pHbkVEUFAyRXpKelR3V2o2aXlwZzFCa1FWd0tBcTEw?=
 =?utf-8?B?eEplYlpRY0QyMUhzZlZHeGtlUlBMY2Q5ZXhNN1ZmV3VMZzYxaWdWRzJjZG83?=
 =?utf-8?B?VTE0a2kycU4wVC9JSXMyVlZWNWpJREZwbnJydUh1NlBKMUFvYXJ1blovb29o?=
 =?utf-8?B?OXJsQ1Y0THlBTUtpZzNjUlo3Y1JwMUhacW9wdEJPeGRHN3k3cTJEWWtTM3Q4?=
 =?utf-8?B?SlYxQkNBMmNRQlplMzhLSjRmcTRjZHFTaGlKa05WdVhITFZ0QXBzMXRXSFpm?=
 =?utf-8?B?V3FvNmlpYS9lenhKRUFhanIrb05aVWZLVnlKMG9JZnZkcHZTM1hROE5paVhq?=
 =?utf-8?B?Y2o5dVQwQktjT1RlRDdTT0c2WkNUNXQzVjlydVk1d3lxeENCYWUyL3ZIQ0FG?=
 =?utf-8?B?NnZtRTYwS2I2U1NRUXdxQm1PTW5VWW1OaFpoVCtZaU5UZlpwT1pXenhxS2tY?=
 =?utf-8?B?M1pHYWhZbnA3aGFNcEZPNDdZOXFtTTRLd0ZCa1lESnZsQVR2VDBoSFR3cDZV?=
 =?utf-8?B?TlBYL2pVY0Z2bDlTSk1XWStEWW10Q0toY2YvK2RnOC9MS21PZDlFY2M5SURT?=
 =?utf-8?B?Q2ZPZ2JzNHlBb0ZJRVBsN2VxTjc3S0EvVEpETzJ0OGVPR0s1VXhVcDRpM3NJ?=
 =?utf-8?B?R1A1RHVyWVNLemEza3ZKNG9yRWdVRkN4eWJON1dabWRYYjZxR1dkVVRLV1Ra?=
 =?utf-8?B?WjJvcUNKMmoyRnZZR1V2ZlpJYTBKT1lFbUptZjhwVld6d3BHSWpvYlpKTm5M?=
 =?utf-8?B?U0s3QzJRenJuQlRlYTgxMS81MSt5MmFDTmZobHdpaXVZdlRRQ3ZPam93eGNC?=
 =?utf-8?B?NVd4QUpDbWZuclZoSXZhL0RvSCt2bmM4aWZMYmNvMXVqSTZQWWh1R0luN3Ba?=
 =?utf-8?B?QmlTQkhEYXJod09sSTVCTTFkVmZ5OVhaWmtwNCtUQnE2NlQwd0VraVovbm0w?=
 =?utf-8?B?Kzk4YTRZU1YvQlRyTHllTCt6aE1SMHdGakxCZ0RMbnVDV2lJV3phR2FEQTM4?=
 =?utf-8?B?QjZIMHNqa3pPVVl5ZjFoTEdEMWN0ZmNtMGRubGJOa04xaUJpVUJjNVlibG9Y?=
 =?utf-8?B?SDFBZ095RFRRaW4vMmR4YjNUaWJLamt1c1IvNnA4RHBCMVQzaHg0UENFZE1i?=
 =?utf-8?B?UFV2cVUweFZwVjNRSnJoalRaM3dRU1N0dldQOWlXczVpRzhGUzdSQ05LMFFw?=
 =?utf-8?B?ODdYMUd3OWJUN0VGdzl6RExSb2JxamJ6eWdEZHYvZGhUSy9YY0gzWEF5OXF2?=
 =?utf-8?B?eDhxa0hUeitxRU9qY1pzRVpqOXNRMWMzWGZMSGxFNlFzOUd3S0lxeEFwUzBp?=
 =?utf-8?B?NTZHSDlwc2hySVJxQVJuVk9GVVZoekE4TjEzWisvbGxuektLV0RXZG1rVXgw?=
 =?utf-8?B?bDNpR2NFT1FzNzNJaC9EcGxCMzRUUmFNQmNwWjR6a0RNejM5ZkRDWmJUdHhk?=
 =?utf-8?B?NzhvM1B2TzJVcCs0LzlGRnA3SHZ1dDFCdDRoSTJtejRmZVRHT3JUYzg0K3Fl?=
 =?utf-8?B?R2hpL0dVQmdUa21EYTQvbm1XOXhORHlMcEdoN2pMK2c0U1E1dVFFTTZwWUMx?=
 =?utf-8?B?L0ZPK1plSGg5cUs3ME43cXZqb1B1dXI3OHYxNURZMDMvalFMUFZmQm00dCtV?=
 =?utf-8?B?UWR0eSt3b1BmSHFDNUUrdVZBSVNsbDlsdC93eEdBdnpodENnZTZISEcrWitw?=
 =?utf-8?B?aEpTc1oxWjJ2S0k0dTA5aTZvREZ2Wkh0R1lMMVE3US9ySDNJTXJiQStzbUhO?=
 =?utf-8?B?R05ua08vRSthZGNWUVgyc3NadFpUbjFMZDh0UFZlL3NCSm5BYnc5U2RKd2dn?=
 =?utf-8?B?YkJ4ZmpISUNpektjeFJsMUtFL2l3WmlZU05MaXNYbk11WlJJUzR3UEdHWGVl?=
 =?utf-8?B?YUE5RmUybGVXdGVYTU8rM01LUFlmWFNwTXQxREZyV2paRStIV2FtTE5RUG4v?=
 =?utf-8?B?TW1yd1EvOERXaUppNjNaVFFhd0p0Y1F2REJOTUJ1TUxDem9YZk1NTFUranRo?=
 =?utf-8?Q?V8ohcTHh4COwToss=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46e8d4de-09f1-4371-e6b7-08df576af9da
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:48.0679
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WYXUBrOZd2VnldqGVAXYkl2dJ/Wz2xTyHr1N6CiyKCstL0dQ7C00LSCY9LLncU8DD0I/PAXbjytpUE9OGBqnuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9434

Some UFS host controllers have clocks whose rate is set by the clock
provider and is never scaled. ufshcd_parse_clock_info() registers the
clocks listed in clock-names only when freq-table-hz is present, and
ufshcd_parse_operating_points() only when operating-points-v2 is
present. On such platforms the UFS core therefore neither enables the
clocks at probe nor gates them on idle and on suspend.

Describing these clocks with a dummy operating-points-v2 table, or with
the deprecated freq-table-hz property, only to make the core manage
them is not desirable.

Registering the clocks unconditionally is not possible either: some
glue drivers list clocks without a frequency table and manage them
themselves (e.g. ufs-rockchip on rk3576), and the core would then start
to enable, gate and possibly scale the same clocks.

Add UFSHCD_PLTFRM_FIXED_RATE_CLKS. When a glue driver passes it to
ufshcd_pltfrm_init() and neither freq-table-hz nor operating-points-v2
is present, register the clocks from clock-names with min_freq and
max_freq set to 0. ufshcd_init_clocks() then leaves their rate
unchanged, and the UFS core enables and gates them like any other
clock. The flag is not meant to be combined with
UFSHCD_CAP_CLK_SCALING.

Assisted-by: LLM
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/ufshcd-pltfrm.c | 57 ++++++++++++++++++++++++----------------
 drivers/ufs/host/ufshcd-pltfrm.h |  9 +++++++
 2 files changed, 44 insertions(+), 22 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-pltfrm.c b/drivers/ufs/host/ufshcd-pltfrm.c
index f8b2d64b6b4b..50afc2816dc7 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.c
+++ b/drivers/ufs/host/ufshcd-pltfrm.c
@@ -21,7 +21,7 @@
 
 #define UFSHCD_DEFAULT_LANES_PER_DIRECTION		2
 
-static int ufshcd_parse_clock_info(struct ufs_hba *hba)
+static int ufshcd_parse_clock_info(struct ufs_hba *hba, unsigned int flags)
 {
 	int ret = 0;
 	int cnt;
@@ -51,32 +51,43 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 
 	sz = of_property_count_u32_elems(np, "freq-table-hz");
 	if (sz <= 0) {
-		dev_info(dev, "freq-table-hz property not specified\n");
-		goto out;
-	}
+		/*
+		 * Without a frequency table the clocks are either registered by
+		 * ufshcd_parse_operating_points() or managed by the glue driver,
+		 * unless the glue driver asked for fixed rate clocks.
+		 */
+		if (!(flags & UFSHCD_PLTFRM_FIXED_RATE_CLKS) ||
+		    of_property_present(np, "operating-points-v2")) {
+			dev_info(dev, "freq-table-hz property not specified\n");
+			goto out;
+		}
 
-	if (sz != 2 * cnt) {
+		dev_dbg(dev, "no frequency table, using fixed rate clocks\n");
+		sz = 0;
+	} else if (sz != 2 * cnt) {
 		dev_err(dev, "%s len mismatch\n", "freq-table-hz");
 		ret = -EINVAL;
 		goto out;
 	}
 
-	clkfreq = devm_kzalloc_objs(dev, *clkfreq, sz);
-	if (!clkfreq) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (sz) {
+		clkfreq = devm_kzalloc_objs(dev, *clkfreq, sz);
+		if (!clkfreq) {
+			ret = -ENOMEM;
+			goto out;
+		}
 
-	ret = of_property_read_u32_array(np, "freq-table-hz",
-			clkfreq, sz);
-	if (ret && (ret != -EINVAL)) {
-		dev_err(dev, "%s: error reading array %d\n",
+		ret = of_property_read_u32_array(np, "freq-table-hz",
+						 clkfreq, sz);
+		if (ret && (ret != -EINVAL)) {
+			dev_err(dev, "%s: error reading array %d\n",
 				"freq-table-hz", ret);
-		return ret;
+			return ret;
+		}
 	}
 
-	for (i = 0; i < sz; i += 2) {
-		ret = of_property_read_string_index(np,	"clock-names", i/2,
+	for (i = 0; i < cnt; i++) {
+		ret = of_property_read_string_index(np,	"clock-names", i,
 						    &name);
 		if (ret)
 			goto out;
@@ -87,8 +98,10 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 			goto out;
 		}
 
-		clki->min_freq = clkfreq[i];
-		clki->max_freq = clkfreq[i+1];
+		if (clkfreq) {
+			clki->min_freq = clkfreq[2 * i];
+			clki->max_freq = clkfreq[2 * i + 1];
+		}
 		clki->name = devm_kstrdup(dev, name, GFP_KERNEL);
 		if (!clki->name) {
 			ret = -ENOMEM;
@@ -97,8 +110,8 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 
 		if (!strcmp(name, "ref_clk"))
 			clki->keep_link_active = true;
-		dev_dbg(dev, "%s: min %u max %u name %s\n", "freq-table-hz",
-				clki->min_freq, clki->max_freq, clki->name);
+		dev_dbg(dev, "%s: min %u max %u name %s\n", __func__,
+			clki->min_freq, clki->max_freq, clki->name);
 		list_add_tail(&clki->list, &hba->clk_list_head);
 	}
 out:
@@ -670,7 +683,7 @@ int ufshcd_pltfrm_init(struct platform_device *pdev,
 
 	hba->vops = vops;
 
-	err = ufshcd_parse_clock_info(hba);
+	err = ufshcd_parse_clock_info(hba, flags);
 	if (err) {
 		dev_err(dev, "%s: clock parse failed %d\n",
 				__func__, err);
diff --git a/drivers/ufs/host/ufshcd-pltfrm.h b/drivers/ufs/host/ufshcd-pltfrm.h
index 0dc48c8d89d5..1f612734507c 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.h
+++ b/drivers/ufs/host/ufshcd-pltfrm.h
@@ -5,6 +5,7 @@
 #ifndef UFSHCD_PLTFRM_H_
 #define UFSHCD_PLTFRM_H_
 
+#include <linux/bits.h>
 #include <ufs/ufshcd.h>
 
 #define UFS_PWM_MODE 1
@@ -25,6 +26,14 @@ struct ufs_host_params {
 	u32 desired_working_mode;
 };
 
+/*
+ * Register the clocks listed in clock-names even when neither freq-table-hz
+ * nor operating-points-v2 is present. Their rate is set by the clock provider
+ * and is not scaled, but the UFS core enables and gates them. Not meant to be
+ * combined with UFSHCD_CAP_CLK_SCALING, as there is nothing to scale.
+ */
+#define UFSHCD_PLTFRM_FIXED_RATE_CLKS	BIT(0)
+
 int ufshcd_negotiate_pwr_params(const struct ufs_host_params *host_params,
 				const struct ufs_pa_layer_attr *dev_max,
 				struct ufs_pa_layer_attr *agreed_pwr);

-- 
2.43.0

