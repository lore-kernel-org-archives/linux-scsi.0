Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982090;
	b=i4kXHC+joU4JgyS4+SAaguSkS9nVhN/nxk8p5n/LBICrJR7EkeyxWVQRQilT2vCmA1BU
	 FxGvZvNalcfLxb30pvbhO23RxlwCotvR8Dt6azdmosJoqAila14EZfxbzbLuezrOCCETY
	 r4Ecvge3sASq5drdMhOJ5dMJb58ATZR0JGr7CM/iLAJldgsfQoa/sR6Xgs+BM59czn0x7
	 9+VntPCFzehm8QzTLgflqlg30uPlwsYr9h2jumYGP1JA8gO1oK+y1O5fG+TAykovvVm1f
	 TJn14NuFwAfceu0FVc37A5tY3eEx435bJ2q0zk4qFW+zmfwD+cDqEF5MEfHwuiViGkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982090;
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
	bh=xm78Qk4lo5ZQJcJ5i0nAexDCtUJzbN8CYPuNtY81Snw=;
	b=EbITXB9HK4HjtkjtMYsLdFQRzGjAFqnhQl4FxJCz1sn+F8+6FdXIHEiORRDq6A3DVaeN
	 Kwlbvawn88Ugovzqp9pVgR5ImHUDrsuERJS5Hzuk4xLw5/dYDrVp+IhqXmgclDnlY3nYW
	 plhtGRs6nbeLEJvojV6Y7xFuDfmhPLQMOMStzJFuEvRwmEL5cL+sGeTXIQp1zPAC6H1ji
	 nwQb1YG/bRiLAj3+X/56Kf7avKdv09qS0QkkJ0Jn/rD0+imw/0d8gqln6oNvPVzL9PURD
	 eVrpjURDAok+nVxwGWS7HO8qSE1W6oobL78qpyYznWTXaKVGZHgD0G2A4hRsWLa1u9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ceb2dRlv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.47
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011047.outbound.protection.outlook.com [40.107.130.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37530606A33A;
	Fri, 11 Dec 2026 09:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37530606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ceb2dRlv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p3XuWFvJj87qT1znmA051h1zieaxwhUt9RMFmg20F742OagcYRgYtVc7eb1oh070hYjYf5RaXPTDeIyUFF6L9x7TPJRV1ArbDipDG1SM/gBGz1cdfJeo68g5vbzzdUwcn8RBjQ8h7ptEm/9ZWF+NcYYxWYHr3gb7rQ+XshGGdxZ7BvXjL5VKsDbEMTN9mG8vII+qoqt1ihTLkx5FT+CWjNeubhIAuqnwU94/4gjZxfp4dhQk1CQ9Gg1sQloa4+U4Jy5iEU42M/BuIgemTgE9iwDKukVSJZ9GHjLnHN4t4AxhhLGACuhUAA5bBVn4Fs9PxqHHa0vuzLnp3rHUiCw4yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xm78Qk4lo5ZQJcJ5i0nAexDCtUJzbN8CYPuNtY81Snw=;
 b=farn4THF2El4SHfGMAvaX4iK5g4BtM1a7dCerfgbOKlI/f5+soexK7+4GjEn+G5npfG68GPOxoayghrqDpRI5BpbSiytePqzNTw4emjuculu7AnSdcWJfLh13RkZk1T+b6Qd+N3OS9rhk+apMTmCCaEFuI+91Z6BFxLQg00zitq7jS3JAzIMk8Cptu4A+sabrRlMogHVIpOOH+2eQV/3Y3QTBpKoBlYDlzzQ1xcshmI3M3cH234b+pO1Qt3Mw+TJ53CTlYDEPOd3fSqvPqjQ6qe0tuYd9IUij2QAwJDLsNed0GuJnuN5lIJb6eu9eaMQ0AXumC10tgm0dj9jQeSyeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xm78Qk4lo5ZQJcJ5i0nAexDCtUJzbN8CYPuNtY81Snw=;
 b=ceb2dRlvwyP4yumKV2cTKaBPcUC+MyUH+sk1Hv+T7r5eA5CFxHideEkTTGHR+ZcvBetpGtsMvyEiPxblSXc0W7Az9LcUln0D4VWT6GYrCi6Vwtxbhb2TBRsjwbOkDaoWkh6buBQTXrIKPP9xcrKOMUOpeT6j/YPYKX3da9/kO0HIaBUaVsCSalHKAa9aBo/Ffl7dHXrd8ZNk13D8Jrmat0/4QG85y84pGEIaI3pt6mKG15EK4KWEYYqdSbsMnJ7PhJuIB/mdlzn36xcwO/Bc88KAnX47Yjgxqlp79mmiIDGPxKDblcSTq/Xg19icK8qS+AKTCcmP4AF3pm/Z7iDNVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by DBBPR04MB7513.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:24 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:24 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:11 +0100
Subject: [PATCH v13 01/15] ufs: core: Return a negative errno from WLUN
 suspend/resume
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-1-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=1567;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=16SM0cp2zv71pcav+9vDjJ/DNremrtvB2DRd2Lajwas=;
 b=TsYF0gALhfAaSOQZUApTdUf/PsAT1GLqdxoZpewMk78tuYk3GkJebWH4fNRAAT/zpDOlMHMtv
 mf9D+z9/nzGArm6utFrbXK9C5OwwraZ6rIhKw+X9HaD6TeGbFQBdHLM
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P189CA0043.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::19) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|DBBPR04MB7513:EE_
X-MS-PublicTrafficType: Email
client-request-id: 78dae425-e247-4dd8-a152-c566fd728926
request-id: 4030631d-6cc2-4a9d-7ae2-08df576aebce
X-MS-Office365-Filtering-Correlation-Id: 4030631d-6cc2-4a9d-7ae2-08df576aebce
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|22082099003|921020|261022105027099003|261028144727099003|261021123027099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	wngjGnBsUosEn6NzSZ2ImxbRGs15XYyTHQ82i/8f1Sd/byBLRmgj4dN10hUjtIXnZQmTL3CHFlPnDxXbPf/LNQjMwNSoNJmoBpsA0f1GRhN3gAm9jZFlQFpKqRaLgYXX5SvW/FjE2Nhc5ZueuGzCKleVpfVyO1y/zDQBm7Iv4FRjKCC1z0FUmM8kbcWGpr818+uYTu1r1sATZFvFZUBXE1sBVfAyqQqZ0y/Ggun03+0H2DfYVkIKU0G0chGkxg0NZLJRQ09mYAqgBUJ5z0c01OImr8fBg/eUfJxRna4Z8Z0xEUypMqpAz/AlKXJy/KyoiiOqg5JXjY/yQF5EkqisGm4pKbHaXuQYeaUY3TPmBdpP06JTRR1VHpbFOW15yPVG0TFni9D7RYGwo0DI2ShicVucIxTZQdiEx08Bux97D1Ot0Yok/dEsSmv3nMqrIqDYeax77hp9C3/2OWQ1SXg5f5f9jYfQ88Ag1IoN93tJSi/zHZ7HuI4Oddw22qfLS0SY6otAn+gs+Pk+0QUpK1H825ZflNacknsvfnazDTnn5Da1RAcKH35VA/NqExdDen5iPsm5j0oOdEcud5+WUonhgSo5MlsGdTtz8DAGlZkMENhD6aUhFL3+15QQ0PTiLCfosQz8SxajI0izuO4EGmZVlu07eyFwCX9DNE4Xhq6CuHck5eKK0k2F72LdxYUy/7Ay
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(921020)(261022105027099003)(261028144727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UHNsUFI5Q0RjNlA0WjN1dCtrSjZ5ZmV3V2ErY0luWk5GUEwvUnAvbWh4YUI5?=
 =?utf-8?B?R2VXenZBR3UwbTk1NXl0Ujg4MGdudFVvSWppNzdPeEdRRmV5akdVRURnU0h2?=
 =?utf-8?B?VnBna2Z2YjZYa0hsVW9IVXFjeFUvUUozSzU1ekhlQkFMNzR4VlpncHZ2ZlJN?=
 =?utf-8?B?ZUNZVkE3VlJyNWN0WnZxSVBERktxUnNBaU5kcVZ0eUN4MmVzV2dsL1I1eUQ0?=
 =?utf-8?B?K3YyaW9WTGhXMjhrWEJJUi90WFppQmlGTTJJOWdXaU5JWldCMHdoNC9sUHQz?=
 =?utf-8?B?Z2ZWbmgxcThTQ1VYRnFXSWFnSVZYY2g4UDlTeDZ0RzNwZ1lzSUQ3TnNicmpm?=
 =?utf-8?B?YmRkVmc4S2dReFp4RGloYlpqcUd3YmJUNFFiUUl0cmw5aStmNGZSZDZWamJY?=
 =?utf-8?B?UFozLzZsZk50NDNKeCthUzVNNUVzbFdzT1NaMFhRRmVJNGp0bFJMcVZQUHRO?=
 =?utf-8?B?ME1GL1V5WXpsSW9mTC9Wa3VzSHhKZm5pcDQwaDRmZlBUckdVZDZXR2s4cnov?=
 =?utf-8?B?d3ZHSHdHelo1YkplSkNOQ3FCbmdFOVFMQkh2R2FBa1dSVGdsUk9GdEQ1UGZE?=
 =?utf-8?B?R2d5SFJjeUY3S0FXaFhpOXc5RUliakt1VS9EWHdNNXNkUktxVHp6Z1lkdE9E?=
 =?utf-8?B?T3FPL1BjZ0U3ZFVRWi9EMklhTDJBdGp0UzNLSVRqVXBYS1djMFZqUkNjKzRW?=
 =?utf-8?B?YXRIMW5XdWMySkVxYlN0WHVWL0dkaUtVclRrZElLbnMwUjl5ZmlHRk5ZTFo3?=
 =?utf-8?B?SUE1RllqRlIvVUplaDVtQ1liK3AvUE8wUnlUcG83RHc2bUFsdWRlUW5Rdzdv?=
 =?utf-8?B?K1VTNW5FY1dTVnRNbTNDUzZEQnM4Wms5Kys5emQ4bmloWFpxbDQ3VlliVmgx?=
 =?utf-8?B?RnJBMk5VMURpSCt0Zmo0VHV1V1h6M0ZPR0YrMjE3MFpNUzh5RGQ3eXpUYkJK?=
 =?utf-8?B?WWphdGxubjNzUXFUSHJGaDRLK2lFaG1JaElqT29IeTF1SFBWZDFuSkxNRWwz?=
 =?utf-8?B?UTZvQzlHay9jYWNZc253eHJUM0VPL0xIR21RYWI4dzhNSE5mbXc3ckNUNENE?=
 =?utf-8?B?ZmhudDVDUFBXeWlIREpvZExKcWYxRm1PdGFpV1RDaXdOdlZuREIzSDRYa0RZ?=
 =?utf-8?B?S0VKNFVnMnFCeDNubjFvWEFZY0FNaVVhQ1FmVjQwdWxEVlNyNzJ3RkdxYTdO?=
 =?utf-8?B?MXc1L3I4OU40eWJXdVMwOW1LUDg4V0ZOMzN2SmtlYzVreXI3NFl2bjE2SkVB?=
 =?utf-8?B?M0wrRXlycXVmcGJUMnpPZDVlK3ZYR0R2NTlnTWVMdk40VmtiN0Q5b3RrcXhZ?=
 =?utf-8?B?aTJYNG03N05BT3lNSTBzM1dneW1YL3hma0Z6cXhrWmdKSFQ4WkJDM2ZzdEJk?=
 =?utf-8?B?WCtENkxmSzFRNEZFKzRWVUFGS2VSU2FrK01YYUJMU2xpSGhvMUpMWTNYWitt?=
 =?utf-8?B?SHpwdU5jYmhOb3dZL0ZxRlBPdGxwaC9kNmFxd2o4ZUxrc3lWRU9ZVUQ0Vmdz?=
 =?utf-8?B?TDErNndkTEw0alNaVm8xMVZ3REtlbCt2WllnczQ4Sncvcmw5bXNZbDRrWUF5?=
 =?utf-8?B?V01MNDg5bjd2YXpScCtzWjhzMTkwMC9WOWNXbGtYMHNpVFJpTWhuaDlZb1pF?=
 =?utf-8?B?WGFzSjdKMGV1V0JxVWFmenJTSXlHWC91alIzOVhPS3puN3dMNWE2cjdscXNt?=
 =?utf-8?B?UHQwZWxhQUF6SXZEdklTTmR1czY2cEZEbzk5WlY0R2hKMG9TQUM5TVNYNGdD?=
 =?utf-8?B?ZnJTOWlZVGhEYWYwcnRTM2dQeUtYQVpPd2hzUG96SG1IejBpTUUwbFpFK0JD?=
 =?utf-8?B?MWM2aVRuQzg3T0lvUC91bHBZM2p3b0lVSE5OeUk0L2lmU2ViaHhpcGxTUGNj?=
 =?utf-8?B?NmtpNmVERjVvNTlLVVgvbWhSNEhsMm9YZHpBZnlJT2JnVDNxZkFxbjMwdW9B?=
 =?utf-8?B?dm5QMVBVM0tOMmdMbE9QL0JxOWRZejkwV29mSHRRcVN5OHRGT3Y4ZFk0V21D?=
 =?utf-8?B?cWx2aXduclJJNGpSTkdoSE1XRGhSQzFHaFJ3WUVKakNLWmFIcjd4ei81Mzl4?=
 =?utf-8?B?UzIrSTNia2tVdllDeDZySy9hUnF0Yld3cnJwelk3ZFhSZm15TmFWQ1Izb2dy?=
 =?utf-8?B?YUNXSnpzRSszTUpkMGtndy95aVJIM2FhQ2NQM1psSVVyeE9idWFtc0YzM1RP?=
 =?utf-8?B?NHpoZEsyc1RRTUFKdWxGQndMRDMzbDZpeWlwYlpyYlFTYkZ0U1k0UmZMR3RB?=
 =?utf-8?B?ZmVQRlNLUXNuUkhocjA3S29TbjZpNzBjc1lScjc0eWxWdU1Rd0FjcXlCb1dq?=
 =?utf-8?B?OHhVd29FTWttM2pLVm81L0I5SGptMUM3T1RzZTloUS9ZbzJpWkRuVGVRdWVV?=
 =?utf-8?Q?qbgi3ENA7kyLiR/U=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4030631d-6cc2-4a9d-7ae2-08df576aebce
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:24.4963
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ImEsGvwS5OxG0mXfSq6/qdPUNRcC0ey3xON+MjKN9viFzSxgTajVI1ykne/lrkqhu3GRPpnY07Qn3XAdfb2jfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7513

__ufshcd_wl_suspend() and __ufshcd_wl_resume() may return a positive result
code, e.g. from ufshcd_link_startup() when DME link startup fails while
restoring the link.

The runtime PM core treats any non-zero value as a failure of the WLUN,
but rpm_get_suppliers() only checks for a negative value. The LUs
consuming the WLUN are thus reported as resumed and receive I/O while
the WLUN is still suspended.

Convert positive values to -EIO, as ufshcd_init() already does.
Do the same in __ufshcd_wl_suspend() for consistency, so that callers
always get a negative errno.

Fixes: b294ff3e3449 ("scsi: ufs: core: Enable power management for wlun")
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/ufs/core/ufshcd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index c9b2eefbd7b0..73d645cee6f9 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10561,7 +10561,7 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_release(hba);
 	}
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 #ifdef CONFIG_PM
@@ -10668,7 +10668,7 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_release(hba);
 	}
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 static int ufshcd_wl_runtime_suspend(struct device *dev)

-- 
2.43.0

