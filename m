Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939308;
	b=GdobkzwVxu5fkSuzoLHidsMoZCyEqbh2XyFH4/gKaX8hQ7SQAr+sW5Pc31ILkJPed7lv
	 jyVjSFs/2pKPGPiUIQLaj3TjwR925sQAKjnWIU37LuHNcGv72QO1xOpba/R7r2Ctvt5Z7
	 b7tzHTPQkJYxRXWm5WGGILyIUfiPkQt3ir0IKnYSAtoN1Xc+uBwOhP103dgXuW3b8UdtH
	 lZj3TlUlb1q6izeg0pOPPpvbKKzc3iNn54fEh0W1f9G3d4thZXQ6E0bMFRT9WZ+a7jH1q
	 K/CYHu3Sya56ZmhlqodjLvcYYTY/P7GGIKYn1yuEvRhNoc8T3uITLHLriPeunXI5HtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939308;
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
	bh=nla20Zx7eUWDfcI04DUSSM32jvwr3vZSmS97uYGkTUA=;
	b=ziX07RwzuGwHUepvjgszQ7ATBpm0cXkecF14fsPMii55DsOuNIrKE9a4bwJ5rMpwhNL6
	 1HoOkD/pVbyxLuMletC7yWe+mNaiJj0Jb7WipaJz5rovQMyyTlQ9VFINVLvqnjTz0+qOc
	 lKvcC8gG3u7Y//ultfHo/wE+zz+F6uDrZfhny01Fkrz8Htn28T4b3Zt+MPisHN0pfaEiS
	 2CcKx7WSXpiYDuOCfwHqQDRCwMw/l38d6xkv2y2ZlznYwYN/GuF9TG02Gkq3fOpiW2GE9
	 vVrJP0/SpxJc7j+SW9/LUEUywbvpJCWCB+vTNJHwjlNQf9ZTSqHWWIKpMnhDiF5PcDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Lzsx9plE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.21
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013021.outbound.protection.outlook.com [40.107.162.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126BC606A69C;
	Tue, 22 Dec 2026 11:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126BC606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Lzsx9plE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h4YIYt7wOEfjquJrNwv/zXZrrmait5sNzyKmBSint5K5d6ue0PQMF1sfrcWars3m9g2j3BEZgwQomO/joMoBlPrEYSDUNtE+916LUep7wM++FXSmjX9FtwZE9xP9iNRGygDMumKBPRFkTZzTwttjUaHD4YRmTR4tJo1vmtWkoXtOmz2D9R5Dr1wPqu5tFUVSvm7tSuYV8n7Gty7CixCDDLxucZAmcWK98+IanwYpaNRMMnq+QtkMSBO3n/NzcSUjb1WeBnX0yrMqa+zXg5iubHIcP29n+W00fsIf+42d+VeFQT3eI/jO5cliOQ4ALjTCf7jtkB7wLeK+FZZTecvLIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nla20Zx7eUWDfcI04DUSSM32jvwr3vZSmS97uYGkTUA=;
 b=kTN4fKzjM4Ax93HdOGy5GmRbUWWk6RzQh2zaHYeStHLhLqUngztGplWoUEZGEyQDuUiR91HW1tVwQnrcH2Ka802MH5tQR9H17CX/Ksr6T1nNgX4TSwEMZXhhsuALkGKIxkkyEEeuxeGw+aN2NSUYRnzRM8KrDZuuk1mUPE0F27l3U7Rw1rCYC7uuV4KfvkLZ12jok1YwrgXCSSTsgj+sZ18PXgRYGWKOTwbfKZVcQR8ewlY7QE6jzQ1W4vvMfGzZBT827TiGAaEqGgBYXXK9EIYiXWJYPCiYiGwzeWpXIzoWiVdiA79sd6bl+kiOQQjn2wdaJInZf4GnKyu6iSASpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nla20Zx7eUWDfcI04DUSSM32jvwr3vZSmS97uYGkTUA=;
 b=Lzsx9plEEZCNqQPMcZmQrPQd4LVW/RS97gBq64FY+RfAbhN/31xJEHHPsVZ6kw4yRp1SMW6yNXHmiLygHvcxN75vcQd5ugKMwwI9wIxYfJaX9RXLsAhc40QWP8JuJtzg4TQYZBlgQyBjnuWhSRW67JYnckbeZhX+IZW1ytYYVqFsZ/JdGvfsk8Cl8Jh5IaL5XjQbwWQRvTKW2CjOp+JnaJN+YUHygfqwj9XWrUGNOPIe6U+LonHgYQpgPVrhdpv+HhjdnZNjCevH29JWke9mxwqajIuiIJu2swhtFw29uSygwokU2obFX++2qf9VL+eDTbb5jKqcZ+ZyzLtOalSSCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by AS8PR04MB7765.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:04 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:04 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:57 +0100
Subject: [PATCH v14 07/15] ufs: dwc: Export common clock divider and link
 status helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-7-3de35659645a@oss.nxp.com>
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
 Larisa Grigore <larisa.grigore@oss.nxp.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939276; l=2414;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=6aY+n2YwXeXr9Pr0bvyHXHhXU8llNiXS6RwVEn+I/HI=;
 b=xPYolgnP4to9SLzvchVpg5tKk/hPddRsLJUmfFmt+zjS0r9+RW/9nhFSx89P654n3BKTiHGoM
 KUQqw+BWXg/CDs7Ve02ggJf9SyMpXZwtgT1/hrOz1ctKWj88oydyjaw
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P191CA0037.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:657::16) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|AS8PR04MB7765:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1dfdd506-26a7-44e2-866c-a4fb6dafce1a
request-id: bef6ae9d-f6f1-4a52-d209-08df601f9f0d
X-MS-Office365-Filtering-Correlation-Id: bef6ae9d-f6f1-4a52-d209-08df601f9f0d
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|19092799006|23010399003|56012099006|11063799006|6133799003|921020|18002099003|22082099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 7BygowOHv6NAaQKnP4wnk7SiY1JEJfoW2AmQ1WbkXgTrOxiIXsohcSN7BQWg99/ofWiAT+UMqTJiYGlek9XEfm9M1HA1KCwgoUkcBNDgR5fBM6DyDPanduk109Zg5vznZUPcMSD51j0DKRAge7HxnSfsd6ZndGW07Bp08cTXki2Ml4g9qt+ZnU1SM4xlh9WqLmZny10Bjld2Cw9ZGAt3+N6tI4rIOFE+lm9ZTZSsEguCYFGr7M9KTSFnUeFmeQI2eUsNFIXIIj+qvGA/OHfHDGWHDApRRbW+Ap0zBea6zV8SEeVWXo61LLr/hxTIxgQZDhd8lBnSUvRZTfSzgWkLzwwx0VhYpgCDEcPtGDz8W2zWkN+DpQ5XhXQR/IKwfA48a7EbV9mvlZ84Re03XfOKu3WarWXQiS27LdgwUpgqQ9ZLbF4M9Z4Snc59nOKayJQmXXpCkl2E38lZzwniWSiscQGbI089KjwXJ1Z98odn8VVxffUEmKAZj/AmT1eGVFefvpcE1Kgv0057PYARjR4OXSakg4Bjd03FCcG6tQH5clZ4267yN/WxjbO9gBOXMGdIRbTpD3zbPU27EQ+G4/WchGHFi1h8/8jOgPe1nJ7j4NjFLzGttHdmDPB8j4IJTmPjXMI3CEbi//UaLETYFwfuTQbdLVUErmQtcEQBT98zngP+21nV4y3kqv0B8Y6nbZP16hHExH6IfP9K2Vj+eRMEyA==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(19092799006)(23010399003)(56012099006)(11063799006)(6133799003)(921020)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?YjZjTUI5K1ZMc0xEU0cxL3pRMFJpNldrZlpXV0JWck56clRXU2dOR0RwbTQx?=
 =?utf-8?B?SWdmcERCeU5XU2pvQ0ptQzAvNERBUTJpMEZqRDZCUlZjTlcxSXVCTlMvdFZG?=
 =?utf-8?B?NmhHdWRRalhUeG9wYnZhaThSYVNrNGRud1lwZEF1R1ZRY1BUMXFYV3lQZDZ1?=
 =?utf-8?B?NnlrQ1JSbWYwQkFYdmsrYnhieS9OODlzbmcxc3VhcFUwQWthY0NiQzRRNVBh?=
 =?utf-8?B?MVRaUXFIc0hxQUNYS0JUNmlmdTlXeG1Tdy9Zb1k5NGd1eDY2YTVmemNaZ3hZ?=
 =?utf-8?B?Y2RBTHpveWh6dlN3U0JNUTBkd2ZycVd5K2ZrQWRuenIwRHRkV2VySFN3elRl?=
 =?utf-8?B?ZDFvMGVJbE5neGdPVEMxK3ZPTXg1ZU43cUpnT2NqQnZlbENRTjhYbHFlTm1a?=
 =?utf-8?B?WkpXWkZ6MnNmMEhpenNVNUo2Qnppb3VSWWp6WmJWeUFDK2RlNW5PN2g1bExS?=
 =?utf-8?B?M3lNZzhOZWg2U0N1d3Jwa28yMkxEQ2ltYzhlZElKdXJYRXB6bXg5cCtSVU9v?=
 =?utf-8?B?ZDdNcmdYVmpCbElMaUkxTjh5STJhSVhkV093QU1Za3pkQzNReURMOVN5Yndt?=
 =?utf-8?B?VzhnL2RVd29Xb1VxaVNIV1FIN1ZLN0ZmZjZZaUxyVmk5R2QwNVRrcTNSWTZp?=
 =?utf-8?B?V0NOZDRNZnkzWVN2SjkxWXhyMmJhVFlMYzV3K1plTHZxWktydEc1WlVtbnQw?=
 =?utf-8?B?Z2FRU3NKK0l0ZzkzOHBudmN4eUNtVEJPQUVsVWU1UmF5blROWFhqOXFubWpx?=
 =?utf-8?B?eXlRRmwzcXJ1RUx3aFN0aHlnNlA5MGNhRXdlUHNWZ1FHZXZzTVFkeTRFby9J?=
 =?utf-8?B?ckZTNXY1NjBZMmU2b2xBamVpU3JLSWJZRC9rTDBvWDA2a3piYlFRL1NrL2Yx?=
 =?utf-8?B?R2Rtd05sZzEraUxBMHdpb29mQmFXTlFGTms4bG5rODhJdE9KVVJ6RWZOcTJD?=
 =?utf-8?B?OXZOMlgrNkpMLy96N21uVW1xZU50MmFjNHE5S1k0WVdEOXgrM3pteE1wRURM?=
 =?utf-8?B?WkRscXFocWF2eXMvT1drbythSjhTSDRGaVhlNVBKeDBRRG04SjJqak9kaWxk?=
 =?utf-8?B?WGV5VnRsRzlUSkkvSVFpYSt5VEVyZ1lTUVRkMzJSc2ZwMXBBdENDcjdlT09J?=
 =?utf-8?B?MGo1d0l6LzMwdm01emxhZHFBYjlwSGNkZFhmNFFORVlvVjh4RWxpd0hoYVFh?=
 =?utf-8?B?R2NCbTJsYnNkd1BJRWtsUjhEb2NhODA0enhHY3JsQTlZRFNIMkt2SlM4RVBG?=
 =?utf-8?B?YnFWbXplZG1yblhJazExUzNOdHEyS2d0dUtUYjQ2eDR1WXVRRVlNaFZ5Z3V2?=
 =?utf-8?B?RUgwNm1paUxibUFRQWUrWCtsNEk4eDRSaHg2OFhlZk13NHNyam1FdHdVZmYz?=
 =?utf-8?B?em13N3hDc1lFZml6bmtRNnNlZmFFMHFsUnBYbjA0YitzaDlZUmNTYW5oekpx?=
 =?utf-8?B?ODdUWjkyNER2UDJSWmlCSkVPMlFPS3Y4SDBuOHlHV2hNN0kvV3RXdzc2RXJQ?=
 =?utf-8?B?amFVRkN4WTBqcFJuZW41R09xQWFjejcxYVBwcXQ5WVpXNVM5OHY2cXhJWWEr?=
 =?utf-8?B?VjJUbkQvaHAxQUxWMlZ6eGVEai9lNzhoeDNNbGR1YldWNUlSZ2JZZzFPYld2?=
 =?utf-8?B?cGw1RzlYd09sSmxLZGMvakI1VlNPRWZwMkg3bXFYUU9HNjZncnY4TnBla0RV?=
 =?utf-8?B?c3ZRaW15aFUxVGpjV21DTUMvRVpIU21lcGxBZE5DRlM2SzF4WVlGL1RUSDV5?=
 =?utf-8?B?NDRxVm1maEZCTDd5S2k5ZTR5OXFmNE50N09ZSzRnUTNoY2FITEpHRHIwaWpP?=
 =?utf-8?B?NjNWc04rcjMxYmNiZnJZbkZ2L3Y5azFoTzdiNDB6VWxtdjJZUzRiTjhEMlMr?=
 =?utf-8?B?OUFwVm9JeGFlTDUwTjNFMzBXZEJMOFg4eVNEbnI5RG9nSVdDQmc3YTdoM3JR?=
 =?utf-8?B?L01Dd1VLY1NyclJiVEhHQlp4RUlKSUNCdTZyQWpYV0UxNmtvNzhpdXQ0a1Bt?=
 =?utf-8?B?YWsxQTJTRjF5bkRUcDA5Z3ZUQUU2THB3N3ZvN3dBSTNicWtvUjYzY3o2Nzdq?=
 =?utf-8?B?ZEtrR04yQnBQbUNHekhkTlM4K1MrRVVYYzYwZUltNXVzQ0M1S3k0VnRDdTNY?=
 =?utf-8?B?VWFka1AyUWlBcEg2RzdIaUduVk5aMklSY3dtUnRjOEpoQzB2TkdreDhSMHkz?=
 =?utf-8?B?ZUI4OWplU2V5ZkkrejRha0xzYmFoT0ZXTzBEZERGdnBaOGJsY3ZoemtOMElJ?=
 =?utf-8?B?NDc5VHZ1Um1ENXkxRVQ3MWxWUDJRUDVFUDgrcWV5eUdlQ3JCYmhVbUhBcFdp?=
 =?utf-8?B?aUZmS1lSb09RRW5ydVEyeURxQ01qN01DT3dPUkE3Q25HdWJ3Z1UvQT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bef6ae9d-f6f1-4a52-d209-08df601f9f0d
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:03.9486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FQVNFDBux/qEuJtYJwg97/Gi9h7e4jzLqnmV7RjkcERk6TCBtxpMEEXOviR1s5Qj4xehUSaZnQna5k0wkjyOnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7765

Make ufshcd_dwc_program_clk_div() and ufshcd_dwc_link_is_up() available to
DWC-based platform glue drivers. These helpers are needed by platform
drivers that must program the controller HCLK divider and verify link state
during their vendor-specific initialization flows.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
 drivers/ufs/host/ufshcd-dwc.c | 6 ++++--
 drivers/ufs/host/ufshcd-dwc.h | 2 ++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index 75b224862e8f..4a77a7ebfb5b 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -39,10 +39,11 @@ EXPORT_SYMBOL(ufshcd_dwc_dme_set_attrs);
  * @divider_val: clock divider value to be programmed
  *
  */
-static void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val)
+void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val)
 {
 	ufshcd_writel(hba, divider_val, DWC_UFS_REG_HCLKDIV);
 }
+EXPORT_SYMBOL(ufshcd_dwc_program_clk_div);
 
 /**
  * ufshcd_dwc_link_is_up() - check if link is up.
@@ -50,7 +51,7 @@ static void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val)
  *
  * Return: 0 on success, a negative errno value on failure.
  */
-static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
+int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 {
 	u32 dme_result = 0;
 	int ret;
@@ -66,6 +67,7 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 
 	return -ENOLINK;
 }
+EXPORT_SYMBOL(ufshcd_dwc_link_is_up);
 
 /**
  * ufshcd_dwc_connection_setup() - configure unipro attributes.
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index d8673cd54d4c..53b523ef59df 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -47,4 +47,6 @@ int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,
 				const struct ufshcd_dme_attr_val *v, int n);
 int ufshcd_dwc_phy_reg_write(struct ufs_hba *hba, u32 addr, u32 val);
 int ufshcd_dwc_phy_reg_read(struct ufs_hba *hba, u32 addr, u32 *val);
+int ufshcd_dwc_link_is_up(struct ufs_hba *hba);
+void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val);
 #endif /* End of Header */

-- 
2.43.0

