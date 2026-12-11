Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982111;
	b=r+W9D2tmfqniQ9iSeoTLq0FsjTNxbXhzHKo4QzOeAahBCOYs1/Lw+BrAGCyiqxR5uU/y
	 aWA8DGk8bAY+3+g7WPAAQF89xdh5zgW7ZodeChhWQjatyX7IgY0NzR7j/pjODaQpW9kNl
	 7WKF9da0Pcm8942JBXBkpx8526qsEFkAW8v+saqjPgcAHcDx3OtNlt7PnSnfVc8ZwSaI9
	 Zf5jUy4s5osTZs7sE14MpHvxToZBqeE/1bsbb3287mG3U5X/l3B5SaehgZmOpLwkBQksJ
	 PJNRkxpweY49b0TGlRGAZUEjSSi0rDV3RUDYhxQcEFcMn1maFH6UbtqnibZk/r1fAuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982111;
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
	bh=50qksfWVEaNqwGgO1WQTh1capoCEdOR6UTcmyGdq3nU=;
	b=pY2boJyPlbGHvZ2gmah0mjeL+8MoHTZcx3z++WZhqwCZbivPhYlADdHnjIuhnY9fwU6j
	 wpMj8MUdmPq4DHgKrGN404VYcn2c9CGJ2qesCJMpPvPD7209FPUvYEilLv0ebWSBc33KR
	 e5StYOWMU8NWfMPa/OTpNGVnK8ntOXtiWhU4lo/PLP0ffbc+nJF+VZ0ZLYHgAXpw/lfYA
	 Hv+JDcRAtww0ftg/S6wOVMCrse3mMoIPjcEJssNs75TgeSWLyGR07UiFjqQmKG0bklAf1
	 yaNsFN8/95C9QAG0OQ13nAR+SSnL4yzfo87cDIzdbRkEnzgyZO7gbcCYv6VdYjCb0Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZH9ZRXJ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010058.outbound.protection.outlook.com [52.101.84.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7B4606A31D;
	Fri, 11 Dec 2026 09:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZH9ZRXJ0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kBz/lTktbmfd8kwzan7aNzcTl9uO57ng9omr9MdyIe0VuVpOeHTlmAc34qyw7Yc4tB9uPq3TwRVuTZ+cp0cLpguImYXG9tu/EayzaMgFnhev3DhxnGtlG8Hby7awex7RNW6vKKd5HAdt9JDYjA/prj3kglt5lFqilsZshuWSxtbFE7KhNWV7n0MEWJXhWiEHPDn/9hP2XeCNbUKoya1DejEQ3muzNo6y/w0rXdIiIvfqFtXHkPdow9ZB2uXaW4HbgFlg4aJTe9FCtbbPS6BEJ+xllhsWSG+BZ7Vsj7TkLOzTXXq7mgUBNziBFG3JBDUgvnnrowDvEYfwMa/MTWFpkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=50qksfWVEaNqwGgO1WQTh1capoCEdOR6UTcmyGdq3nU=;
 b=Fqmp5J7NKTPcgD+M/WOZ4LjZ5ctvYlF2dmIfHYNQuJcf6CLScxkoUfsrYySgglm/UkMSBw6PiJJYQv65vrJu3KKaV6zHug0YvXUVVPy+/xEN6cljWMqEWVTrkeFRFgeeAI0beC82m8MJh3nBh0asO0sD2dxOi6YGIs+kVXpU0MPBqTZ5nrP3UQ31F2CZOwnqMaKqj3TPZFdN36D1BcASUr3mnZ6/JKV2J3OwLzHhn5lNR4UshnyQkMRGj0C5H330wqMvksdtayk2iGeUzs5mbwruQ04zTIlIdCOMC2KNtHNO2ezBpSZ3KmJtvU0/nTwk658u/vuBx7MyKe75Da5yPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=50qksfWVEaNqwGgO1WQTh1capoCEdOR6UTcmyGdq3nU=;
 b=ZH9ZRXJ0RLfg3RkfvuiHJNdhmYqV3WQ9meaWS8Za56AM+qZDObz+Bm5Kf5hDWU739jrXcpFLRSozIbRryFffE/6DRlSSNgVXzAW45xmNcZIA7S54K78jUE5VS448v2He5GkPR4mnfW7uSK8poBfIncir9wiuWF59CjaRhPsTfEf+s3iGcv29JGwYWVOrHVuBXUy8NSuIYQULZgXtJAqNXFR9DT8clQJaIR3jvdNfoS+0U7UteFtSatUNZ700MND4znMOhBA1f6JTVPrdJZp/ZQ502qnKsB0DsqjFYvQV6rR5LrWzin7q416swmfXp5E1uHxrDn+/AW81iipV1/3zpA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by AM9PR04MB7538.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:43 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:43 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:19 +0100
Subject: [PATCH v13 09/15] ufs: dwc: Move shared M-PHY CR bitfield macros
 to ufshcd-dwc.h
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-9-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=1821;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=JX2nsOabUy/TBGxhVK8w2TevyQp3cyFlyb2qe5sxI0A=;
 b=eu/7VeWEqhGVVT7bsEHfBSgEbrltNM12f6i/Md1NC3GIMacrByi8kd0gFj6PvOlhMPHJfCj6q
 0hKc0aKInXqBRdMTadpjVB8N2NTzJf2ifsFho48WPLUhVwJTGfH7DNA
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AM6PR10CA0094.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::21) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|AM9PR04MB7538:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0b9d1e95-c87b-40b3-863a-b766ce669e76
request-id: 56a56035-8549-40bb-3c6b-08df576af6f1
X-MS-Office365-Filtering-Correlation-Id: 56a56035-8549-40bb-3c6b-08df576af6f1
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|19092799006|22082099003|921020|10067099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|18002099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	KcxdKjCMLLNpQkZLh6rpeWcrVaq9W5htHY3wUTVwObHMXzA6M3DkTh7T0xBSxLoKeOASAJG8oo3E3J/5+t0jPm6x/dto2F99igSOnjpdkWBbj3vn/wZG8HB1fKAzaT2oAPA3xtGD967hx7f5stdkuWPaLu7IyuYBQX8K+x/nlqYNDUqpg7FYfgsW1vdEzQAaDKIMz/tKU7mVs5BoJpluPt8vVOaXcDtGiFWEKxyNZ1HZyo0gQrgyZ9GniaotbgpAsABDIPSt1sdcAfzwiKP185B6D6mNLYDXxdzl21emNo+wm3OSE3I4G0vp/BwOIrCvm2edKdSpcnbqSe8mWqDDojiR9+mNpHFenQZ9oeBIt24WRNudiBzB0CJ58kdsiPmXZm8yvcf59YoWjlsjz6VFX99gN5pt24UIeRU9qRo/hbr7VDinKfXrQIcS5oSp5Epd8QNE+9OYDW1VyD5MYAV+z1bMMqvBq4zftsgAiOWQB5MiW6TvRavvwm/QCClHcLQGZaU2DE/izvK2ai0QrlJIpdEu2+d2N+mklNcx2bFxIlthvEEIeMoyxWpPnwY0z7csYFK/t9yva3iR3Z7rbxaK/mr2HwWmxhLUu5EjLcUl+iUxsR6qtTAoDWpwajWtbgMj89tlK8uuHnQPF/w1l3TihU+TIM5gHob8dAa5XXngirxSF+DXOoglhOkPssduw8qVHhcOo47RDZmximKvVTr9Mw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(19092799006)(22082099003)(921020)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(18002099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WE5xd0dYRzN3emsxN01kZnRsNkY3eFEzWDd2K2xzTG9lUTQ4aEpzSWk1VFJm?=
 =?utf-8?B?c1BqUms4alZpTEdablo4c2xkd0JqVkYrNjBvTENxK3JCY3VRMFoyWjh3UVlN?=
 =?utf-8?B?eGtKNHBMR2JsVXdseFMrRFJyL1Y4Q2s5L1lhUU1PYXU5RWNFVEtOT2hpSFFr?=
 =?utf-8?B?QlZIaEJHbzZYdTc4RGlLSEhmN1pSQUxLb3pFSzVTMk9ETDV5azVISmdFS2cx?=
 =?utf-8?B?cVpJZDBWeVdDZUhhK3dNTVlEUkk3eGFKMWVFcWpobS85cHpsZWdqTGR4Z2dU?=
 =?utf-8?B?c08wbzFEajZGUjc1djN0MjF3QmV2cHdyb3FpYkVTNGcwRi9uWDMzdU1ybWVa?=
 =?utf-8?B?S1B0MjdJbVJraWc2blg2THhFd1dTR09lOVpKOUZZaXZzanZNUk1XcU5sKzVI?=
 =?utf-8?B?YXhJNXVRZnRSOGVCR3lFR1hzK2o5YlQ1TlZzaHZqRTlXVHZEOVgxMzBQSzBN?=
 =?utf-8?B?dmpGWmU1QUZ5akRQZHRVS0g0Mzd1OVhYWEpqaUc5dzhqSCt6WVhqVU1FTU9H?=
 =?utf-8?B?Y2dYNDNCMW9KdWxCREhiUDBZd3cySEJGT2dZY1Y4ZDVZYjRVSFkrQU03ZGxY?=
 =?utf-8?B?aVl6d2V5YWFRNXhFNVRqWlIvNTVjV3AxVmRQa0gwWXVNTlF6b0VHbW9Ob3Vp?=
 =?utf-8?B?UDBIb1VwQ1ViK0Z3L2FiaG5XWnFCNFR6YnBxVDhvNnE0OWxLUHhmekRUeWJn?=
 =?utf-8?B?MWxJc2JDR1pCWWZGQ3hzdlJJZzluUmtzL3NFMjNYdVdKbkg5UXUrM204OC9B?=
 =?utf-8?B?ZDJMSVYwd3NiQ240ak1wUitxbEJ5aExJZlVSN0xIQ0tNSzJiYzFBOEQ0UDBF?=
 =?utf-8?B?NmZYNTdWL0taOGVnZVlYUzZrcm43N1VxRDVsZzdhVVQ5cHV4bGF6QzdmbWJp?=
 =?utf-8?B?NTNoVWp2R05YMDNybTBuSG8rWi9sZlJnMFFxKythSUoydWFMZ1lqTmFYTDNh?=
 =?utf-8?B?QzEzMjFOcGZxdXEwWnR1NFVHT2RRdjBJdkk3TXdCdHQyWGNaZ01UOUMzRFJB?=
 =?utf-8?B?anZVazVaQVAzQU53ZjBCOFBUcjljajU5cjlSK0JGZ00yU3o5NGdUNVhUTEow?=
 =?utf-8?B?eEFiRmh3VlVDMXBxWml6UWg2NTFHcEwzN0dwa1pvcnFMOTF0MnNISzZFVC9q?=
 =?utf-8?B?L0RBR0IxOWc4QnhsR1drV0hub1BIb3FPY3J3RnY0UzdNeHBNV0dIOTZQRjhB?=
 =?utf-8?B?a1htTkxWWjQ1dEhVdU80cDl5RytUaVR6Q0ZZZVpuQ2RHVUNlaytEdFc5Z3Np?=
 =?utf-8?B?SGJibHd0R05yY0ExWERyYjh3SUdsYW12eGNBdzRzc0dVbVFVMGdQeGgyWTFP?=
 =?utf-8?B?Vys1TXNFeFhHK0lpbWQ2QUJMVHhaZGpJQmp4UFYvSUlFeE5EWWVSaEJVM05v?=
 =?utf-8?B?ZzBUQ29vWnZaZnV5Yk9uMGFkRm1jY0VxNmhUUkg5WExnQmp0V1dkb3c1b2Nz?=
 =?utf-8?B?VzdsY1VvbjlqQm1wUnZ6T2pXT0RDRU5EMXFURjZJVWlvVHNmdlUxaHp2NGp4?=
 =?utf-8?B?VWVkSUtOQzFBcENTVC8zWE1JUGMzQjNMNEM0Q3RDQVpEeTdYNkxJMm45dWY5?=
 =?utf-8?B?RStBcG12MUtaSjRudm9ESlJRTVB5UGNIS0dyQzc3YTNKR0x0YmtsUjdVYm53?=
 =?utf-8?B?azRRWG82bk1ndVZrT0hOKzkyeCtab0dqaHBpS0pvMko4Vk1mTCtGSjJhSzA3?=
 =?utf-8?B?TnJPS2JESVR2Z0JzdFJOYk0xQ09XeTNRZnE4TlREV25qbXpkKzRHRVpFV2N2?=
 =?utf-8?B?Um5PSzlsY2ZzdWs0TUlTaUJUSXNzTWRKZVhFRnQ0amV3a1lQZ3F5UFoyL1hh?=
 =?utf-8?B?dTRHNS9YdWdMVlZ0dkltY08wY3RXWmpJNjN4MGljN0R6dm5ITkVuWmFHOU5B?=
 =?utf-8?B?OWJ2UnVsMzNaRXFaVDRTKzVzMEVWWW9ROTVJR0kwRHhXbllFS29DdnlsOFR0?=
 =?utf-8?B?THdoWXY5Nit2MVIxUC9aOVZOdGhyL1lnSFc0VEVoS2pJMHh1OU01Yk9HSVJD?=
 =?utf-8?B?dzlVR0R4VG9ZeWtiU2w1aW1rRmd5RUdoWkl5VFlRK2tCSkNmcktKT3pyZFlC?=
 =?utf-8?B?b3gwcW9uQStSWEFwd29KZE1iOE1KVEZJWS90NzIrNWVKVFNxRzEzR1ZuT3J1?=
 =?utf-8?B?b2M5OUpLbjBHTEI1WjNWL21MWE1WZlZrTDhXNEE5ZjNRaVpUd1VTZkV0dXFq?=
 =?utf-8?B?K2Zib0wyUVpXK0lIVlhKdko3SUV3YWRybkgwS3BZZTArbmxGTi95dlVMYWJB?=
 =?utf-8?B?Zjk2YVBicUlJbDFYaTd5bENsZ1Z6Uzlaa2E4a0d3aGxENzVWRkY5MHpyN1hI?=
 =?utf-8?B?WDFQSFVJQXJuWk1DMElBN1FLOFJscUlPdmRxSXFxRFVKRWFxM1hpRGRmYmtr?=
 =?utf-8?Q?r95+86a94nXeVqk8=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56a56035-8549-40bb-3c6b-08df576af6f1
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:43.1708
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H2S3cObluGhw/i2iUI1Mf/hrcXlHylgq973XltAU1zIg9JhF9Xnn/xVN9J6o3gXytIgjYokHOCZcxi2+Ynaixw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7538

The bitfields of the FAST_FLAGS, FW_CALIB_CCFG, RX_OVRD_IN_1 and
RX_PCS_OUT M-PHY registers are defined in the AMD Versal2 driver, while
the register offsets themselves are already in ufshcd-dwc.h.

Move the bitfield macros next to the register offsets so other DWC based
drivers can program these registers without using raw values.

No functional change.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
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

