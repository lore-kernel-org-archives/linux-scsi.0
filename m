Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939313;
	b=CyLxBDhF0/v4nV7fScrjD5NpArfwkUxmBtwb9xOhVbUJItsH9VR3AQLpDHnqjYSzg7WL
	 LNWghAja6mnpq0j1n0/PPeokeJoHzNn4ZmPfpyeU+wfRvGkhERC8Sqjbm9ugUGZPaIidP
	 kfgS0nYFAABMQihGjG0ZbaB5AdxLrdZR4PTaZAVLfznAlJ0QmgLEmnaXl3l12S8fAg77y
	 dh2YQF2lzr8lmKwkzKLMgFBYhZmp5qKWZH4K/eBPFrYzQsJosoxfw1/kHxTIp8jd1/nLV
	 TmvsBJtsLGyLvRfzbjiY3tMYXC1oBEkP+gmF/WIkjrMAw2/5keUrlfgb6EzlpXdc2+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939313;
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
	bh=kfMGvvM/g21SZIgBgfgyBMQfvKHlDOvUFU2iT6Qxhos=;
	b=gXXtfnFQwDKAf5KKW+WFVwJs+21ZaPyrLT0soCvKQ+9IPNuovPOoMFczMG0nh1S1UPDs
	 6whc5ahiig7E5pi8KtqOq7CfbZFpI+imIZC7An7wPeQeC/B5zcpUEfesi8B9OpoE0VVg8
	 eYwqBwIfj+/VNjT4wtPN5oqQXpiKU2aBmz/z59j0HZzXtuMQaGVm7yW499i3bq0wCRNla
	 0dg0gfAanTJ1yDqUHWBQ/YN5ZkBveREwgMtJi05QNq7dxYWGxn3YY2cR3lW89hVZrAy4t
	 CE2kvEJcRsvTRjIj2nOCc9ToapFlxvvJnlPKnjHdaXLUQgidtY1S9piQdAd2DeT2x9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NbwkGPcG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.31
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011031.outbound.protection.outlook.com [40.107.130.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0393B606A680;
	Tue, 22 Dec 2026 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0393B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NbwkGPcG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aeP7F3sebrACImWdtfZqp5rWU5krf4VNreSE+t1vDSY4Cc7pIdA5H0y4dRbaoZpGR0YSaqzkAJhbxCUTQOCv00K5vTry8rstbFn36pvLlnPCY//bT5S1Pb3bFemmwaAURH9znm6hZu4jH2oPQxdJawoG7emqVtLezpVChfjrARWrNGlfgerT022Lf8oqVEGCCfiPr5xkicdRMMyppCW7LdTagQhesuf4RROb6BaaUTq+BEQjx1Uyb+xxCiRMdCE9bn1vIfrfyn2G74eaF3Hybp+0ApYwrrSbvvYoOti+dNY4ND/JNxj47SdqOvldGx6T9uVFCRm9K3ajjV8+z3H2jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kfMGvvM/g21SZIgBgfgyBMQfvKHlDOvUFU2iT6Qxhos=;
 b=oopJvmDQr8iZTxU0xRhaPg2gkYnRw41OKFG3TaVDzg92HFIeRCq/WXlwQpkCjhM0UJ+MMMER4A0JNJ1ganazpMg3pnzG/1XeEc2e7mgYdz5Gg86uE94nSdt+UBSsp+lPA8rcsgmJhHHbmBJmzevNU/g2cmI2yo58PxiKDixQydaDdQ/PqhDinnCcbaM6r+obfZ1LGocBVNCFj6lULGDjBQZK0CPGTkNJ/n/ojIewvy/tTzkwkPuNltDCXpOYw1nEJt+/CISSJyQXwzhHsTqQRXOdNIdAbxt3TReQbRscfdEHd++CMTo4UDye4HryQPct3tw5uawcfiyBNkfbM1wlyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kfMGvvM/g21SZIgBgfgyBMQfvKHlDOvUFU2iT6Qxhos=;
 b=NbwkGPcGO3rL/KBEM+ldir8NiXfjebIEq8rNKMFOJBakDLiGGOeBi0v/v9ZrJWddmzNtsJaGnyDkYcVh3zLftCtq2PNQct9L/9KxckozsRi7joXIxTmp5cOUAIyYO0G7roDB/b54ti5ChVTrg/IrkWzwoAc6PyualhxOh7N3ANmQ+KPrHw/RMQcmX4Fj3sqTq0ETcGj35Jyf0Hc5moEOCASm0Kzsno/BHVjAFw4VStfaBvgCEg3WGdkZVl0fSog5qLu2oNymVOgBeKu9KtCcFtQJU2xS1CFaFrEZcqeKNYu51EfKGhwdDnWsQ+352qCuwGAqgpdh3Ltmthzf7FwYKg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by VI0PR04MB12056.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:07 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:07 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:59 +0100
Subject: [PATCH v14 09/15] ufs: dwc: Move shared M-PHY CR bitfield macros
 to ufshcd-dwc.h
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-9-3de35659645a@oss.nxp.com>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
In-Reply-To: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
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
 imx@lists.linux.dev, devicetree@vger.kernel.org, clizzi@redhat.com, 
 aruizrui@redhat.com, eballetb@redhat.com, echanude@redhat.com, 
 Larisa Grigore <larisa.grigore@oss.nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939276; l=1872;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=dTuXNfpHCZ3xEoc4QrK3za12jYPAT0Kw+6BCDb8hIGw=;
 b=/ah+5F6PAYb/cF+yLnTfKRHzgF/QIEHUNRcQiCSSdaBuRiIaoYxUZ+ELLjY7EAjH3ZVzSguoe
 evxqmCivvtGACOZBFz+YTZjjAhoDVMcsIPTz5tEiHpJXphUzbG11Kac
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P191CA0048.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:657::17) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|VI0PR04MB12056:EE_
X-MS-PublicTrafficType: Email
client-request-id: 381fdd2d-56bb-4576-835d-012601dc162a
request-id: d4270f52-5105-4a0c-d960-08df601fa136
X-MS-Office365-Filtering-Correlation-Id: d4270f52-5105-4a0c-d960-08df601fa136
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|19092799006|376014|7416014|23010399003|366016|261009223027099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|11063799006|921020|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
 TtafAHJ4/51VJoWkUcF4OHmPAyUxWF5x6hrqCdZx/zQxiKhDY3/5rm1CdY1OUIinwUVZE562S3hnhJtTBkuzGD76HtSShMCh3ADyU4daLE00cEu+kCZQe4Pi0Zkbzk+gL9gebY8DGHNZjrXkEgYVi+8StdJB8ffOjocQ3pUlT4oNq3RNgai8tELGutpnV9BVujJftiXk3mgn4cJTQ4O/V1H9zuzn5odT4uAK86meHXJQzdIHOxOHxicWG3/EMp3BE18xntfH7Fnf7ixHGxPlRpPpPcmN9CUurwNF2oDthBUzIxwjb3So/4OH8Noe5H8TeMTaIU/o+zq1po0Lcolrx6KoMQo65kbjaCUel8ZAa+ktctW/Yz/Bw4EhpGpCT1Mk17VXfea566NJdlyeRjk6TXPw4gkcG7zvHppqy8KaL5uur6CIDenREN1wGjYSwks5aiYCHUHESZN7AuUo6aZ2CqoFF40trB3/NusRizi4EH5yOGBp0HYNq5lu1wenhM1j4TepZj4EpczCRE6SSCZyJpT8koQLI8Vi25c2+hCznyTYZC231csG/j5g+V6Capq/2AOmO/pC8FEtFBlCPOPTklkPVGpJRxtXc8u8mN6J1XtOzOqoSlaJXfDRoy0v/MObRXlgHpqVE64AdUWVg7NpH0Hz3XLtAvXnqToYK9bXRNSGj7BCzu9X1QlgU5v3EV8QMYEdc6mMmI7GtBygpL5few==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(7416014)(23010399003)(366016)(261009223027099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(921020)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?eU1aRldKTHA0RjlPN0p2TFJodzJyU3B3RFJLMnM3SmhzYzNsZFYzZXRTUnZI?=
 =?utf-8?B?eVpKS3VLZ0hqdWpXbnMwK0VzNGFDWnJ4dFdUakI5dDdINGgrQWVEbUpLUU03?=
 =?utf-8?B?QWM4aXM5VkkxaW9aYkZRamVPTUZqVGJ0ZlIwNWkyWkJRZ0ZxZkJIYjdFak5u?=
 =?utf-8?B?Qm1WN20yUWNUMDRQdlVDT09vajJjNVNPM0tpYmlRWjErenU4RStyZ0tLVXlK?=
 =?utf-8?B?NXZDOE9PUU14M2ZBbU9zOWxjOG04WmFaL21PMFN1TWYrdDFRc3lVcUZIUUF3?=
 =?utf-8?B?SjZ1L1p2S01Sc2JRbFhVZVQ4RDJxR2gxV2Zid09qL0N0cGExRDB5RHVMMnJF?=
 =?utf-8?B?aUhhM2JteUFlWDhuSjIvTzIzVzlzMjR3ZGlpQ0w0bzZUMFBqV04wTjBoa2Jh?=
 =?utf-8?B?ZnpKVDBBUGtCTkthZXZJRlg2Y05IbkpDUEtBRnd6QVRLNjRVNlpBZWZhMVpk?=
 =?utf-8?B?UkZrNWZlZjNldTdSQzBhSFd2RG1HVGpQenU0NjI0TEdZa2lhVGRXMGR1b1Mx?=
 =?utf-8?B?bjVuRU5tVm1hd2VJa2tGTnhTaE9wTXFjRWhrNUhXdExwTElTVDVWemFOT0h6?=
 =?utf-8?B?ejJhb0hxMlRsMzhRZ0NXZ3FJOWVHQlFYRkUxdEk0NXpQZE9tUE4zOUlsS2tq?=
 =?utf-8?B?U0FoT3lWOE1RTHduNTU4TGRQU0xrZWJwZVk3Vmp1aXpaMnExLy9HNlZBMkRG?=
 =?utf-8?B?RFo3VUlvMkx1cjJNNTNGOVpCYmhOSU9vOUU5bVlkUTVJRWoveWpLai9rYUZr?=
 =?utf-8?B?UlhlSGJ5L1REdTZ2eUd0SmRQTUlYTjU3ZGc5Yk5UZEtzYXNuL0NLaDVZYkZK?=
 =?utf-8?B?c2duZ2J3SnQwZlp2WDBLMnIwN2VVb0pxeVpKTHVyMnVoL0lnUTRuUVBGRVVp?=
 =?utf-8?B?b2xUcTVuYnNBREdha0l5VzdWemtQUFhsamNsNUpYbnRtclVtbmFGV29yMVpJ?=
 =?utf-8?B?aCtpclh0QXJlcFRZNUFKZ0hqVEpwdzlrL05QTWFxVER6dzhEZWRJN2lmWGNQ?=
 =?utf-8?B?RVFjZUVnZTRFWENQM090dlJlSFVrUkJsbEFxSTh4QzJLSUxjUExPbVlkaGho?=
 =?utf-8?B?dlZmeWtPOWNFOVhDODZaUGoydVZMZDUvQ0hjZHRFRjNETDFCMS8ydWlxREcr?=
 =?utf-8?B?OXEza3pSVkhWUm9tcjZTdmZVUWtNY0lORU5sMVVXUTZLQ2V1djc4QjJoREpX?=
 =?utf-8?B?S3pUY2s0c0o0WU5nd1YxU0tSZFVjaUlzMVRidzZ5dk90ZU5YdkRaeDhQY2VU?=
 =?utf-8?B?VUcwMzliTjlOSElIUXVWQXU3cHJHcjNFcEVzbFFyVmIxaVJYWGs1MS9UbEJO?=
 =?utf-8?B?SC9ubklOVHJPMTZ1S2RoWWsvemxndlNnZ3pYU1huUVJMK0MxWGJtVFF6MWdO?=
 =?utf-8?B?OG9KTUhHeXR6bzBlWkNVSy9SaTRSNEhrM3M2Si9NM1FUcCsra0xZSWlKMU1t?=
 =?utf-8?B?ZWY0TnpxVTRwWFhSUDMxUEdIYnJ1bktTOG1ySVJ5Qkc5cEs2czYzRjdNanVr?=
 =?utf-8?B?L3QvQWU2OXVrcU5ZRDVYZkg0TjU1WTlmYzdKeXhHNEFwQ1VjVU5DVHdKcGRi?=
 =?utf-8?B?SUkyc29jT3RzWDFLRkZVK2tveEFNR1hSaklwWEg3T2IzN1FpWE0zb1VlSExp?=
 =?utf-8?B?M0p4dFpRYmc1ZGlXSDB1bSttc3g2cnVmTWNTSEs0RHJJTG04Y2YwT1c1S2px?=
 =?utf-8?B?TU5oK3haa3JxMVJ6Mnp6R29XdHgwckVXMEI2UGV2cUp0Uy9vRVUzTG9ERnA5?=
 =?utf-8?B?OTFhcHZjVXk3Tk1UTURCTyt5MFZQWDQyVmQrWVgvNDMyS25uNU5SVU96VVNw?=
 =?utf-8?B?bE5tNjJjOGppZUVLK1F1VHo2SXdrUkF1RnF5N0cxWXNhWTcvbWFsZEJIcm1T?=
 =?utf-8?B?TStLaXF0MjBpT25HanBZaEJ5RlRkdkdDYXlYbU54YnZ1dGR3UkpxTEdneWE5?=
 =?utf-8?B?ZkZFbk1QTVhUZGVKblhxUTF6TmNnb3VCMlNrbStDU1dwV3hVTERyeXdWeTg4?=
 =?utf-8?B?OTBZaE9hVlI5K0FEMk04VEVKMUVpNXZHYk1TdjFPQllzUVFmTDh0VnlpQzg1?=
 =?utf-8?B?M1BYZ0pCMUtPVDdTK1RickYrUVpJU0k4em9aWHlVWWtRNDBqdXpuRklvNTls?=
 =?utf-8?B?S1BDcGxYb0QyWDEvQ3hwVVFlRUQzTk1tUCtDTkVONWVwdnIvNW5TUTJrcStt?=
 =?utf-8?B?NGFrbzlueFBISDRoaXlXTmVuei9ROG0vZzZlZTd0MFBqUnExUXpNdE1mdlRT?=
 =?utf-8?B?UkFhZEJTY2FHNmsxa0ZDbW9uM3lHeVJJeHFSb1FjQTRmTDBKZkw3YmJmbGlS?=
 =?utf-8?B?WjRYMWZtc2JkZk1tczBBZE9IQ1hZL1JnYXFCaXBWYWEwR0o5d1hNUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4270f52-5105-4a0c-d960-08df601fa136
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:07.5763
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yw07YQ5DqAqccfJe3A8ONHllfC1L6Y/jKPcc2wD/iyUU6h8xe5hYnz7DoC0HRcmiqHtkqwWgHkrJhE8vTDpJ+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12056

The bitfields of the FAST_FLAGS, FW_CALIB_CCFG, RX_OVRD_IN_1 and
RX_PCS_OUT M-PHY registers are defined in the AMD Versal2 driver, while
the register offsets themselves are already in ufshcd-dwc.h.

Move the bitfield macros next to the register offsets so other DWC based
drivers can program these registers without using raw values.

No functional change.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/ufs/host/ufs-amd-versal2.c |  7 -------
 drivers/ufs/host/ufshcd-dwc.h      | 13 +++++++++++++
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index 4d6e08ac6ced..dcca6be5dad0 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -22,13 +22,6 @@
 /* PHY modes */
 #define UFSHCD_DWC_PHY_MODE_ROM         0
 
-#define MPHY_FAST_RX_AFE_CAL		BIT(2)
-#define MPHY_FW_CALIB_CFG_VAL		BIT(8)
-
-#define MPHY_RX_OVRD_EN			BIT(3)
-#define MPHY_RX_OVRD_VAL		BIT(2)
-#define MPHY_RX_ACK_MASK		BIT(0)
-
 #define TIMEOUT_MICROSEC	1000000
 
 struct ufs_versal2_host {
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 1abf2b1deac4..a76009b42088 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -35,6 +35,19 @@
 #define RX_AFE_CTLE_IDAC(n)	(0x4001 + ((n) * 0x100))
 #define FW_CALIB_CCFG(n)	(0x404D + ((n) * 0x100))
 
+/* RX_OVRD_IN_1 */
+#define MPHY_RX_OVRD_EN			BIT(3)
+#define MPHY_RX_OVRD_VAL		BIT(2)
+
+/* RX_PCS_OUT */
+#define MPHY_RX_ACK_MASK		BIT(0)
+
+/* FAST_FLAGS */
+#define MPHY_FAST_RX_AFE_CAL		BIT(2)
+
+/* FW_CALIB_CCFG */
+#define MPHY_FW_CALIB_CFG_VAL		BIT(8)
+
 struct ufshcd_dme_attr_val {
 	u32 attr_sel;
 	u32 mib_val;

-- 
2.43.0

