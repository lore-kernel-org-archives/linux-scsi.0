Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982113;
	b=b6oiiwwU2DEAgDyRoq/A85NK1LFUHZQCzZK8NQ8e3NG3QxZQwU7FYA/ZmkpjwnpFFo+K
	 bpRCKfNHc+32SVigOyy7VvSBNbLaLRGLSr3RDzwVCeLFhzlAYB5EZjJArZosXhUEqRApj
	 oOV3igC0K86C+I7nW+e/UXmqEIOkVwu1Adge9+L5MVqY54HwzT2VCJzNgOHvNaec/uiVU
	 okJ1S7PD32sEtlZJGNx1ozj1AhFDemAyR9vUmZ6XC7BzbdNqfJlfR9U7RARzLyYRheD2p
	 P1e4u85RnOlq7cyv64dugbJGPXBZo53hg6hMUZG+lcUiQB7bySupKhoyGdOEI2lCl3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982113;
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
	bh=MzhBgsfh0gp2HHw9116DDO0aIoWXLbGSsP6KEBkec4M=;
	b=TrP25K52Qx3GG28t6uRfLikTKxlNCX3VrM516iU7ivcizcHAAK9EFQsVvbT0iMckGV8T
	 NHvtesEGTB2z5wrk42ABpqiCRS5IaBoWv0/kreo2NH1C2KdrwJ54Gvj1ALsvxdXJ+EhJC
	 OWcqVnoenpN7rQvmPNVbwm03WUuVNNRlraFQ1T8kUqM0f2dUy/5ssgTUtWmcxG3ct2qa5
	 plNHpCrG2ZR8ufo2cd43e4GWlILaxIm/MpxmJyxXrzFG2sHFx+8NVr3vwEnpQXzy96b3J
	 rTiDeOSWkW9lw5v4vKYctRyc+5nwUJZMIUTHsl1g5y3gSrY1c5QDF199Xx5y1xrN7TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kUhdykKF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.41
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011041.outbound.protection.outlook.com [52.101.70.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6C5606A329;
	Fri, 11 Dec 2026 09:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6C5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kUhdykKF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xheqwJr3SALN4u4EP8GVgSyNCm7iSRb7i1ZmfJaz5DbmGbgaeMq9s601Vn6A+5G2F0x2qRhfcmL1TVI8yzxchoNX4CJcRU3e7rub5H3pQpZ21CypvvPeom2SpALWhN8fk4iYfOQ2TA9UNNjOOOBGaLq+2Fk8eMUDO2HRvkL05iwh9xfTdO41C6KyuFqAA1Ta9a09zHrHSdi1bAYzJnwG+F0l/JDm2AMWR7644Gb34sh+pIVAnNM8gRAYBEb+csRhUKFLa8H1yczyER5fCcMymA7JVpDv62aFoZfcGXUPCn2SaAkJcc2hvLIUTyOAQPCWtMpdUO1sDLqHQu81+Zu4ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MzhBgsfh0gp2HHw9116DDO0aIoWXLbGSsP6KEBkec4M=;
 b=jVbwWFHQE+p0HqQrpsvu7HHKZvW9hYcTpMzZfGKWtRnrs8YP1MzPOccgZESR5eKjngczOcqIPawcFo4K08oAE4EGl5GUAQAE3xxKon2MbIV7kHYppTMxsfu4gs5jXHRw1Gea2VBsM1FwxbJhYBAP/fUcZWfCTnM/oBFiNr5uN66fbgHBmzgQ4QNyBLi9sEwbdpPoIIK+u6PHHyQ8YHTmAgJpd9AHNd2atdFQWEc1wXP4pDYU05+xcB88b1VVL7jKhaOKKQRv/U/G+ODAmTwiO1JU2RNaJAfM+M/QeZp6456yPW2Xm8gxVY+Y1ld4u4a1yeScpXPzt+r+apzv0iE+xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MzhBgsfh0gp2HHw9116DDO0aIoWXLbGSsP6KEBkec4M=;
 b=kUhdykKF9qIvBvAcOfhW5V8b74nry0rdSL6j21lG7Neoa3G+PCaiSq1SueGgfEOsCBh1iwqBOMvjhPp1Hx4w87SNkFXbWdnuWatCpsF4BCZXHbKqvSXjft6sQwHOK5pS6t15ZDNnv2LdHNggpySElmGEFednUnIza+LL1WXTKnwyw1zI5y8sd/BhxJDteX/Zue5ylLPHF1l8N97NBjMN+7DBvsJn2TIZPzUBjYzKWdIRyVi14CKIYoNsHT1A7z0AVbvoZJzMJFDp2xloRQPjNeCGccUk45qPgLVjllST1v6wQEVuI3beZtWilahbKTQ7jbJkg5b6cmAYHyebvB8i7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by GV4PR04MB438951.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:41 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:41 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:18 +0100
Subject: [PATCH v13 08/15] ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by
 offset
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-8-9c196a0a00a8@oss.nxp.com>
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
 Larisa Grigore <larisa.grigore@oss.nxp.com>, eballetb@redhat.com, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=1160;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=jFPb09TEw+o0co3IKimWFQwdujSqoSGN2BKqE5DQhEI=;
 b=LvzdCSmKmrrQkv1EPEOGm7xvelzgmVgOP6Xfu+uNW0yGnx8R8vigfTuuqlEvwcarWSUDHiHU3
 c0W9mnJnxgSAaKNf8nVbswkd5fgyqebmd2wg9bF6pzf7y8kiyshcAe6
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AM6PR10CA0084.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::48) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|GV4PR04MB438951:EE_
X-MS-PublicTrafficType: Email
client-request-id: f46894c9-338b-4564-a9e0-5de68b1f6458
request-id: 15f6538d-3fe7-4a94-5ca8-08df576af604
X-MS-Office365-Filtering-Correlation-Id: 15f6538d-3fe7-4a94-5ca8-08df576af604
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|19092799006|22082099003|18002099003|921020|261009223027099003|261021121427099003|10067099003|261026121527099003|261021123027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	jYy6AMq/9EvRFpwcieSD3SsK3JeP0kOXNdQwWgzC9kK9+Dlzg2P0Mz4gIpq/JxOtix1tuu2Qx/vIS/araR6nbA01U+aiYqHnGEFizeDqyYeElo8wStubR14uVYlR743hMPuVh8jj4Sth8hqbxLN8YUf1yILjN3B6r8ZCHQSODEgWd5te8Fp4/m/QHhqJn39XZRStHmLPM7yJ4fPYgJViob6wdteNnRRQrsKkDSxx1NXsA4hZACaFO/UCoR3TpCgRpuXWLGWyim6Pl3TuolqIu19bWy/tfiLc57TCxTVTehZISQrU1u29Jbbf5+BaIhRfBeKRYANu3z5GLmWQFyxso2w2tz+i2yiEH3iM0KI/Y0DpUfu8xX8jFgTiP/tfefH1HhVYRrmFpD3Sk+CJfLf8iXQG+k45A4G3ncSkCxokaa15+In9EJ0zqTeZBOIl1LbYlknuc5Os/NPStf3W1ibp4cWGJjeuSHlbiBJiR4mdzwCmP4iK7nl22puFhqpzfIjgUN7sW0e0juWgqdkk2um4KqGmw4F/bd4u7cM71bY1WYsOydrTMe1wsz4hHdbPs1O/+7+tSwVTC4YTm3OkCyGZxFxty4ptBEV+O9qxJbFKYIF178S/KPCrJYoyRYNbj2l0NrONQWIpaxfRmg/kkJYFZe4R2SyRl6zwbhvlUCsWDBSjF+j1Z+BbX9ROLYyTV4AnQ8EJw9jRAeEcJpq5gp9mFg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(19092799006)(22082099003)(18002099003)(921020)(261009223027099003)(261021121427099003)(10067099003)(261026121527099003)(261021123027099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1VFMCtJclY0aU1aNHZIRC8wQ1BIVFhOQ1c5QVJ6N1lncllKZFNxeGk5SEk3?=
 =?utf-8?B?a0xGTk1YSnhhcUV4WDVqV0k5OTBpa21hU291WXZTclVxZytIbStmNGlpRmhw?=
 =?utf-8?B?UVNSRzg3ckVQTlk3YU1tMVo5Tk1IQTgzMnRjazFUZ1lxbVErNjU2YU91dHVq?=
 =?utf-8?B?bFRTajdscGd6YUo4MTdPNTBPbFVkdlU2Mmg1SUkrZlNvWUtTWEFSazJwWXhx?=
 =?utf-8?B?NjJnT1c1ZXFZNjd2MUl6TEFLS2x6Z3pQV0R5Mm9MamV0T25kS0RGR2U5aVNn?=
 =?utf-8?B?Sm5SYmhoc3hYUDVMYjBZdGx3aUpwMWlTUWE2WVR1ajNhQXovVnhOMEtGSkQw?=
 =?utf-8?B?QzJiZzhKeTJkS3FMKzZ1QkhxdmorNTFuZTJISmI2SnBhNW1pUmg0MmQ0Y2hR?=
 =?utf-8?B?KzJUb1ZwWjJFN0RZc29hbmtsVlhlNXI5SEZwbERDNnBJSmREYmlCUmgxc2tv?=
 =?utf-8?B?UG41K2gxbXBCTWptY09IVkdSc0FnaER5cVpKSUlBeVVOc1puTUZYUWJobS8w?=
 =?utf-8?B?WjI3L3QwS05yZUtxZ2lOQWlaOVN0MVFOaGRGNmpQKzhEVnhXU0FQWkhOdURG?=
 =?utf-8?B?SG9QZlJTTmRXdXZKbVprcWlCSnVzU0xnMFJ5TTBnYXMxSzJQNzh1STVVd0kv?=
 =?utf-8?B?cHpzclFEY0VLVC96R2UrN3E5RmptZUZ1WWVlYXBvNkptTnBjNXNVSnFFZUJY?=
 =?utf-8?B?enlicGlyb3JJbnBsMDJaaHZ2TmNPTkF0U01MSmdOVG92eTc2bE9ybHBXdFEw?=
 =?utf-8?B?OFpXVVE5L2VwU0R4SldidVRudnNKcFV4SWVxdUJIalV5Q2ZhazBKelBsekpt?=
 =?utf-8?B?QXZucGF2bmc4cXh4SHNYbmhXdElubytwS0NsaFZoVkwzZld1U2pGa2QxZ0tJ?=
 =?utf-8?B?bC93VlJNaXg4dVRvajE3a2todTZWUmxvUytnbVRsaDVIem5VbGN1OUU2bmNm?=
 =?utf-8?B?Ri9JVDd1VUxKMXlicjRwSDhESWphbFY2VHBsN2w5TFhaUW5OM0t5M1VuMlNl?=
 =?utf-8?B?YjA3RjZmQkZmYmJick5vSnN4aG1hbWRlVklBMWVFeXV1TnVKYTJqcXJTTTlK?=
 =?utf-8?B?VVJsL1MxS2R0RjdKNE9qU1hRNE9NRjl6b1A1SFNhYUcvUnBUOHRCd1krajl1?=
 =?utf-8?B?blhOYWxuaGVISXlCdy9Lc3ZxTGJVVXZRSlN5SGdNdUhBUWNlTkxHRzlrbTRm?=
 =?utf-8?B?cE1FaDNKdFFBSkNyTWVyeGVmSDF5aXpFdFpkM3VFa0tTa1VTOFBVN0J1UVBt?=
 =?utf-8?B?YzB4SVZLOE1EeWJ5ZG1ZSDdBS2QxUUhwazJYMjdUMVNIRmx5S094V3pycXg2?=
 =?utf-8?B?SHU3eUVRdVRiR2haM0V3d2dUdXlRc3p5T1dmem1wSFRQRnNyc1VqSEU3S29v?=
 =?utf-8?B?WDQ5M2l1T0pIa0JEcFZKSCtBL05jQm9DYWExNVduWkFQL2IrQTRNQXdRdGF5?=
 =?utf-8?B?SmtTZ2dPb2h2OXM1dkxBaldwS0UrVUJoZ1hPTUdrV0cwTk1ob1BTMWJpV1BX?=
 =?utf-8?B?OHptRnFDTjkzeWZ4KzNTWVZwcHhjdGxPdjBHUHJBUnNkQnlJSHJvdDU0akdw?=
 =?utf-8?B?OGRtcDdMcGtwdm5YbVMwNDdGVlBVUElRN0thTzg4OHBBNmJwcFl4amJtbE5S?=
 =?utf-8?B?Nk9BQnc2UXlBa0FxVUlnd2xSWnJMcHppTzFYWEhtenZhWkhwS0RuQm1ueTJR?=
 =?utf-8?B?Q1BtSkNsdVpKUktZWUNHMXlrUjh1RWRnOFh0ckhFNXNqbTJWVjQrQTZGWk9I?=
 =?utf-8?B?bVRPYVEvbU1Yck9hbzdYcGlFbFozV2ZvMHVBOFNWN2ROWTd4Z2hJWXlPSDNv?=
 =?utf-8?B?aDRTQ2NndWJYYTZLQVd1ZW10ZlBQTStscEJBaVUvYjVKdlliUmQ0aVBkdzZB?=
 =?utf-8?B?ZzErZEJIY1NoTVRYR25qWXlwK3RjbUZaTkQ4RnF4MkQwYTdLeDVReTRFMmZI?=
 =?utf-8?B?TVJsWnhUQ2V0LzlFYUFjU0R1UWx0bmNrYTVUMGc4a1lxMmtFaUQ1Z3dWL2da?=
 =?utf-8?B?aXdxRnRpT0xNUUlIcTFQUUtqUE1kK2lVSDJ1cm5KY3hENzAzazhTWThEM010?=
 =?utf-8?B?Nnc5Uk1NNGtyU3EvcEh0TUUxejByOTFKczVwZXRPdkxSNGkvSVI2RlJEb0Nm?=
 =?utf-8?B?NnB5TUxJQXRQSUVrc1B1OEtGZTVpZ2xzQUNTekFGNUVvWnEwUEcwcC9ZaHZj?=
 =?utf-8?B?TlROOE9iM3lSNWJnSGh4dnZoQ21BN3VOWXp4cC80L3NHM1BkSHlocEJnNDB6?=
 =?utf-8?B?RTNhWVVGTXQ0akM1eW5kVFBkdi9Oc3dnK2twK0tzY05pRmpaRlJVQllxb3pN?=
 =?utf-8?B?ZjVVMmV4U1FQdWhMRXovZThEZkRxV05JUytjdjhtY2daMEdkUTg5Zk5IVGYy?=
 =?utf-8?Q?T9ErnOLnFz0vdKKI=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15f6538d-3fe7-4a94-5ca8-08df576af604
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:41.6114
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MZJmI2LPzsFZmRKJ500MDN+rK7mrUd3ZOumJ6kHSGB7aVKxhZ2k45LYqics3Yiiu7LCS85zJJ3GlPTe7N4EM+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB438951

The RMMI attribute defines in ufshcd-dwc.h are otherwise listed in
ascending register-offset order, but CBREFCLKCTRL2 (0x8132) and
CBCRCTRL (0x811F) were placed at the top out of order. Move them down
into their sorted position next to the other CBCREG* attributes.

Pure cleanup, no functional change.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/ufs/host/ufshcd-dwc.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 53b523ef59df..1abf2b1deac4 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -13,8 +13,6 @@
 #include <ufs/ufshcd.h>
 
 /* RMMI Attributes */
-#define CBREFCLKCTRL2		0x8132
-#define CBCRCTRL		0x811F
 #define CBC10DIRECTCONF2	0x810E
 #define CBRATESEL		0x8114
 #define CBCREGADDRLSB		0x8116
@@ -24,6 +22,8 @@
 #define CBCREGRDLSB		0x811A
 #define CBCREGRDMSB		0x811B
 #define CBCREGRDWRSEL		0x811C
+#define CBCRCTRL		0x811F
+#define CBREFCLKCTRL2		0x8132
 
 #define CBREFREFCLK_GATE_OVR_EN		BIT(7)
 

-- 
2.43.0

