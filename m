Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373377;
	b=E0hA7rXujpHKyJWE7yAiTh7FsKnlYURtNO9z5rZRyoQKcfvAaNnBMiViW1RdTvblx7pG
	 VKkTojaBbPTlWf2eiEXgn915HazPsW4jjmAUfbMvKCCD7r9Sm2C7Cq4xyb3aft61/MvYC
	 kx3KWEgHswm4ljiMFO+5hDzDKaGHi3fyPrFpDHjq8dFGpGmwcQSiMRsYHvN0UVA6sE6p4
	 BQ7ILO+xzs7kU1fdP56HP/j980AZSZg35VyuO6G1AS8CVTy3632/rs7T7tHRDXebuy9GA
	 UQxoSr4j6vevLjO8sIATxJhz/obHKbBDTZRLtDTWlEQq+SvapJfQVrMZKaYStgfHK6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373377;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:X-LD-Processed:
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
	bh=NdAg0xmCWpSUe89zbs+gTEeV+RpkhS8mszEcamNb/EU=;
	b=SNLsOvm2uiFcVcVWrMV27Bnl8LoyA0Z9Eaj1EvHFblkc0CE9DJ0FSN215V1pNFCEj07x
	 SeighKk4SjL8zNJbE/YYw6bZH6DKxEEfQUipYtVh2uHmk3PtIrxuWL5cVZLT7EQRmjUcC
	 X29usrWdblG7wVzh5IcqNwogHFw5fCNHZ8Y4TqASjMffmEfkrs74I/Bzef780aQJk9iUR
	 gWT5usLcz+3YHCiMA3bkHbPQjLNyysAUqHlNyBPPZoqnWjD603DLFrCe8WESdVDuoCwLl
	 QIqrJiuWZQe/TPkmJCYaAjJdVRyyxRppwt2nVwKzqtEfBgNQmn8LGmON3aqtjpQaWYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g6u73Bhj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.71
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013071.outbound.protection.outlook.com [40.107.162.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA4D60A2609;
	Fri,  4 Dec 2026 08:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA4D60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g6u73Bhj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qOLEwpeq19d/Z6nVagYyM4uNPAIqgQm3NsDdnUTpnbXCi5TvSQFoS7mNveISh8MxQTJbvBFMaAlJ7NaFTGfy3e+wFxdenI/ZdOrx9zr7UwO6EXVG8Aq5bXH/V6ptvF35VnBCNufwDwojFfdx3QjD9szl+Bom8qnlfu2Mo0t7NFZLA7Y2GJl4G8pZ7u0m5CzDYW5koP67hWQdTz6rZQ8Lf6ShDa2OsJh70CSP+SkFmdc/mQX4nFZJP/Ck6kdh7QArt6Ng2E0+nAuX9Ko1n9Zwr41ihzK7XGRLlMkwt/HwazUSGeBWx8h0SkSVqTA/oUpp3bYLGG7+0h139yIpgOQQZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NdAg0xmCWpSUe89zbs+gTEeV+RpkhS8mszEcamNb/EU=;
 b=yc7JVEZCl/ZGu6FApzTkHfkfw333sabfVWwQ7kOY6Srh71zbw0tmBkqDU0aHb+GnehMN4MPinXvxYVoFT+3lkweGdpr+FSJyeOrT6bjrTUbTX+xZWUlDaZUkynZ3wU1IPjxnhNcftGPBF/E82Xrqmq8/SWl3kZy1IKxd1/C7tMz7PWVio7iOM+H83CThSUYa8nIvbTSg2p4gn0x5O2WvbTwki7ysMfR4Jac5wkhS8qEHLZ5c0sE6iTIGjF1mzJ9or1MKT/S1avJSmYDzRMY9hq5mOUyvgZGRUxuap/rHCdKDNOhai5eLusmlEioQo0G3B1+SfSx7LVSa8WHHyTSciQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NdAg0xmCWpSUe89zbs+gTEeV+RpkhS8mszEcamNb/EU=;
 b=g6u73BhjDOEwQazvbP8mtlEEXXiK3DUdfvhscEQnOfi0BX4oxRMKcwnjwUl+H4wgZxhq2abSciE9vvkEw9d8s4xbo+FXO0GvT9cUMRrTn5B3L3TaCv4fpxrgKscU0jYF9JemISu2ISmOlUeArdHPNN8QF8RTjPcnL4UKoSRXaYQpJ53E40kPlp6TNYLsBZB+B36fqfe+kjlxSlbKC889MDMaoZ41IHWctsaT1+mGB2vupQKaExsEgya89YqqwhiNAWBh5HqdgZGgeIn4GF+S5VasSYj/wGevTBRO0e8cRkodVGmBscMO1nyO8XdsN3W5dGYe/XMADfhJRpHKEV5NJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by DB9PR04MB8480.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:36:10 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:36:10 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:23 +0100
Subject: [PATCH v12 14/14] MAINTAINERS: Add NXP S32N7 UFS host controller
 entry
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-14-4cf32fc871a0@oss.nxp.com>
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
In-Reply-To: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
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
 Larisa Grigore <larisa.grigore@oss.nxp.com>, eballetb@redhat.com, 
 aruizrui@redhat.com, echanude@redhat.com, clizzi@redhat.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373343; l=855;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=q5fZZi6nGFZkAZqMhOp7pecYYzCKqjcJFotJcqJPipY=;
 b=FyByGVeDfIFQxAgCh7+4Fz+8xGKN4pgEFXO+7nUC9kODzQoljCAJhbIpu4wHCcySqoIRL7zDu
 MHBcR4URX73BoiFCUFaSh981Qb172NQTt3VptvLlSgYAdGRH+fGXkoF
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0070.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::12) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|DB9PR04MB8480:EE_
X-MS-PublicTrafficType: Email
client-request-id: 588a6b40-60c7-4cf4-8985-44f122684c26
request-id: 655f6e20-b290-4834-41b7-08df51e1a5bd
X-MS-Office365-Filtering-Correlation-Id: 655f6e20-b290-4834-41b7-08df51e1a5bd
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|7416014|921020|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|18002099003|22082099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
 PA44mJI3pMpkAlNQzvI7Je92bog2UTDf2td9CpBdbfWetFIZbmEdaKtJEt6wxb0WlR1JZ4Mh8hjwIceVU55kkCxHNoF1QwbMEmgkLxTIT8c1b511Ok75UBk54YFLsoARGZzPcp+OJDCJDFkdOzkGP3CE7Od9fFMXHQkrRs378hIcwX+IH0xY8d/37DMmrLXlBi6ZC/rnrNH+aXU+GLLxz9yXn2LwjyG/BM0OgQ98h8e0qpVdYXKwHM/iMfTEiQ8ySeRilmdFpRhynYgM52drv+P9oRta7raVoeDyaWlaaP9nZyWJ3jinPPDyR6+5OaDQ04paG3/vWLfKT1TUTveqev/o/FZcTQuetkTfIzuBiwfvG58hH/dnfpHooMnSOmI4WWc82ep094lmdFRDq46PBHgrTKOAGriY0kq5ouVwZSoUqP1Vj48VkJf9dF94StPg9VnJBlLFfm9FEkcpawoxIQ6juiD0dPdxQX9p3iVxT/nvGeBZjLzfIsgQAie1J+N6XVXF8CzmiRdOu2sWu48NoZvIfDFfrC0K1gKt6ajMspQ3ra7VQeh4WF0iIsz9537Y83aO3nkScSpI0O4dfUAQsguvvEvQu1glHT2m9fbbDnREqfiocqz5ZnuLLe0RA27z8pCm7EMeAld3q5qIIuWUXm57YdRCQBUVyyDm2mcIe2BTlgkxzHhi6oLpPmNQGYM4MXGqwLz/JTvVfE0Hkr2xAA==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(7416014)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZDhrQ3pSWlJDOEw5Y0lBTXN1ZUdVNWFKQkRuQTZpa2twcGZKRk85Nm00dTJo?=
 =?utf-8?B?MlpleXYwMVdudE9HLzB3Y1V2WVRhZDhXR3hTSGt3OHJyZjN5ZVQxYVhoVGUw?=
 =?utf-8?B?cCtkeW01Z0pUVm9iaysyY0dmclpGS0xobVNZdm1xakZ1dUpGd1d2Y0V1RTZ5?=
 =?utf-8?B?QnZaV1djUmFjNnJXbmpMWkxPc1grWXBxSk1mM2Z4ckdxak1rV0Z5UnhmNURy?=
 =?utf-8?B?SXQvc0tLVFZpRmQzdUVEa3g0cWdacXJ3QmtWVlBaNHJRS1hMRWMxbmM0aGJy?=
 =?utf-8?B?UjhDbWk5ZDBaa2tnZTJhTm1QS05RUGtjTGxWUTBxNkg3cFFJYTVrTXJLUFQ0?=
 =?utf-8?B?RXIrZlZJR05La2dER0NJR21UUDZlWG9LdTJYclJWblZUTXR2QUtKYVdZVDdV?=
 =?utf-8?B?ZmpJc0lPMGNhaHYzcHhyZkpTdXhlcEp5OElDUTdlcHZha0pSSDZobE1XWUFx?=
 =?utf-8?B?RGQrUU1BNjdlMThjN3dRdTJ4Uk1naWFhMTU0NUlZbDV6c203dDhYb3BibG1x?=
 =?utf-8?B?TEMvNm9hT2h2aEMzTWhtS2JjT2F6djN5RVB3SXpIZDk1NDFoWGl3clh3VWpW?=
 =?utf-8?B?cDl1RU5ZVng0RTJYYTl0MmNWeFRNVldWaFlHbTZiWUhDRmphVzhXUDRib1Rw?=
 =?utf-8?B?UDFYWUdQTUtWV1MrVW5QcUZhNTlNUVEwV2g3K2prT0dDNTNXU2g1RWhDY0JD?=
 =?utf-8?B?UXptaXAwZ2lkSnNyT1kwVWhPZDROQmpQRXZ5RjgxeTFRTmdGclJCU01BQ0dv?=
 =?utf-8?B?bTVzczlCQkJlZWkxMjhHc3htTnczSzhhc2VuMUp0U0RMS1RwbWJXeml6UVFU?=
 =?utf-8?B?ZmdQWGs4TVEyNE10K3I5blBxaHNVQUtiU2t6bTJETGZ2ZmJHTytPUksyNHl0?=
 =?utf-8?B?MFhRczM3dEx6QVhuWnF2UlJyNVdLUzdWU3dWdjgrbGQwaE80eHRRTU1XQURz?=
 =?utf-8?B?RHN0T2FkS3Q3ZG5Ydi9IL2N6ZzRLVk1QaGRISWg1U2t6Z2NiWFBHeGQzRHZS?=
 =?utf-8?B?MU5hYjQxbWxrT1crVDlnTHhMek5COEp1ZTEyMFB4UG5YUkN1V2tWaFVRZHVk?=
 =?utf-8?B?bDNGYmtQa2lBdUFQblJ3K2M5Qk92Zmd1V1JYbXcxV21hMFdDMzZhNFBQNGgv?=
 =?utf-8?B?T0RCZ3FrRXo3ZTFEdmZoa1RlZWdXZ1lvclhqakpYSmVpVVlvTUl6NERwdnoz?=
 =?utf-8?B?bUtaQkJuYlpJcjBuSlYvcWtPSlpOcGN3Q3R1anBiNVVuZzR4bVpBU1E1Q1VY?=
 =?utf-8?B?V2ZMSC9HK05kRkNwNzQvNUxaNFc5dHp2TlA1MDM3Ulc1aFdNL2R6YWhtYUlP?=
 =?utf-8?B?aVZkc0tremp1WEZxZ05rVjJBczRsQnBZUFRzYTV6MzF1TGxpcERFMG5QOG5R?=
 =?utf-8?B?YnhPWFNidHRtbnp5UnU4Qmp1RTlYbHR6Wm9XM3dPbks3L0ZMMytGRkFwOWFN?=
 =?utf-8?B?N1U0TXVGNmc4ZHc5dVFlU1hVaUZuRmJPVDNEd2g0RmU1aWJQYVRvdUtxUzVP?=
 =?utf-8?B?MzJuNjk0WitMZkpqZjBYMmE0VVMvZkJpeGk1N0ppWkxKUW9JeklWT2xLalhj?=
 =?utf-8?B?OURQdWZUeWFLNVpyeWdUSWdUbUdNQkoyMmgxR05tcWR1UmpwUWYwWk14ZUN3?=
 =?utf-8?B?SUMzaFFKWmNSRjRuQnRGY2hhUGRWZjBabjVLK0lKT2Y0U2oweFRZaXNHTmRG?=
 =?utf-8?B?ZXQ5d2E2QWE3NGlXbzFwTUR6NXpIMjhkSCtKUDlwRjZjZ2xpeXJkdTlmemIw?=
 =?utf-8?B?dEw4cVg5eGM0T2tVQVJTRDlnOUJIY0FOZGNpc1B6LzlTUkJPU0E4ZG03bnIz?=
 =?utf-8?B?SDRTS3pNd0ExSy8wbGZyalJXRUZYVGg0aWZ3Qm9PWkxzajI0VDVaZW44OE5C?=
 =?utf-8?B?UUcva1dZeUJPc2d1VTBhMm1kVXJ0UW5kSkJkVnBsTnhuNWNIYmRzdnIwakc0?=
 =?utf-8?B?K21sRGJlQW85T1J1Y1laWTBoSjBqTnB2Ym5tZndNVGxXc2dZYXQrZzJnUTd5?=
 =?utf-8?B?S29HTytKb0ljRUd5aU9iTjg0UmI4T1ZvMnUzbnhienJMMDUzS0xGbmdBVEJP?=
 =?utf-8?B?TXFuaHdsbm9oL1RJa3BmTVE0dGE1SUx4MW5NNmttb2RZb1NPMFVYQzZ0VkxL?=
 =?utf-8?B?dlhoeExJWEg2RExmeVNPV0h3S3QrYnAwWGVQK0V0N0N4SkVNVjNLZk1pbTZJ?=
 =?utf-8?B?Q2JnbHEyVEhGZlcxZ1lTZ3pEZS9hejNEWml4d2ZpV0xiUzZRMUhwdGRtbjc4?=
 =?utf-8?B?OHpjRjFPZTRNRE5HemZ5c0VSV3BwVEFvMmJoeWJpeFc5dWs0VWRNNlV2a2lK?=
 =?utf-8?B?S0N0Z3EyckVHSmhFWnI4STBpalp6ZlZWb2RmTzdyQ3E3d0FCMnFNNEhoQ2RJ?=
 =?utf-8?Q?MKAZb1W4npqgpv9g=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 655f6e20-b290-4834-41b7-08df51e1a5bd
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:36:10.0931
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L91HeaIGOXFHbXzKLUimXw7fM1SfXEo45opYZHG3TElESt0eeC2XoEaAPfXp2Mz70PnIQ6suahrvXXHIrhGUSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8480

Add maintainer for S32N7 UFS host controller driver.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 056408bc086e..dad017aa9d81 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28862,6 +28862,15 @@ L:	linux-scsi@vger.kernel.org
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

