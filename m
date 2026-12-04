Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373366;
	b=0LGIALpRUsWmASfoWsREVGZ46mEJM+DvV2zvieaJyc4oRO6jQSQWmo9tW2Ypg+Sn2lN9
	 XoAWrB7b3jJUzAO6sbdrwTt8RJ5d2wb4fCj0lskLNMRWaYm5n3Dob3BahrCulW+gjRI+e
	 8f67uAunIF2FV1EoiK+JqDtRZTHgfZRPrPB2n1SdrPr7WbTU19suQqWZ1PwhOPUDhsRQA
	 /ojX7fsL8DeWQcPp7s+cRrpT/YPF6xpB+QGrH1R5+uIOqw1kg35HP23EcoPYzKB6jO/sC
	 n6nH9Y59/lirmDDYo8bXxMUIJfTLdn7mVwXEj4K4S1tIMclY10pj1Bm6QbAi4X6mkKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373366;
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
	bh=MzhBgsfh0gp2HHw9116DDO0aIoWXLbGSsP6KEBkec4M=;
	b=yNBVMvwPjsaHZPLrzgDLBBuhcM3zsCavq3esrA245VidB8+nEI3zKzKm4v7fqAuEPTxq
	 ukm+TtRW28e1oqn1cr/toifuDgqPtJ4ugr+klzVB4/Lhi+zyjGwe7WfPCU0J3s9nIEVLO
	 p5EHB2RdjnDOkgg4x9O+iAhN2EVkwu4QraztEJplZOPb2QzYTKs50y1CPcFaLiM0RuAVl
	 JxjdMoZ5UqpNTkJcGKhujItcA/k5KHrt7dAn5q20Ea1gY6BgR8sKaT7G608Ebner7iJzx
	 2MU+TpkkgyRoIPG7fUDT2bLOimRuOW6jpNxs0JJ0VkzlIs9pTmmDyK7clakPQLsBnqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gmY2bzAJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.51
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012051.outbound.protection.outlook.com [52.101.66.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5849D60A2605;
	Fri,  4 Dec 2026 08:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5849D60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gmY2bzAJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j2TVNKC8LSnXeBFynYnTYwgTVA4f2x4d3ZEPN7KfGzPrrM+Kl4/SE4FzmvDmhzy9nKk1pQAAt1Jxowb1Cbo2o7fYVFn4TAWSHPfaxaXeZ/8ZerenjnOrSPMDr/kYE+WxJA1RPI7sP8HyE9HiZK6tfC1KpW5U7mOkf1jcL8oodFgkxGD7dGgzt1y3dTTmVqGxVvRAHdzySZ02d9VJa8xDiVBKQUvxpF2xAydY37pVkjW7O8Pmv5jwwbTGeTk7nkdEWq3oCxD+xuKVMlnYKGYCIdv2/rmAWLbJbpQgEAbD7sXUcCCsEX7nqKppGEWmssfRgy8CuHhuwbtBrLScidueIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MzhBgsfh0gp2HHw9116DDO0aIoWXLbGSsP6KEBkec4M=;
 b=p5D+hPdmmaL/tlTCPFRwhKnVCcvDvdZBcBmkiKvjRcrxClQ0M7yNL7U/g0+7cBjRlkqx4kvCvmM17YL5DJswz/wx84uGfkQKNzbLJGlg2Vv3TejyJgTbhFc3YXnShWqBV2h6EtYdzD/iH5ns7xoIPGMF3b55IdTQTpdE9uImCxNFJZhylrhE1peQyNbmml9GBt/sKhc65LMRFXogmqMLJ+pRk5fcorrQZ0R0K9eKc/F0iQ9i+rEyWQW+seKF61kowjmo3d7DbZRBIBmVRgU9OxD0uYftgV5wAJekgSgsKPGkFo7GIfXSTzJf6YRXmP/aXU8cmEfgqDFTSlGohUb+Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MzhBgsfh0gp2HHw9116DDO0aIoWXLbGSsP6KEBkec4M=;
 b=gmY2bzAJ+na1T52RIeKa+d5gYLq+3iOoxsMSC+UpsCUTYB4KQ+00FaU5C8r3DLGqxltL6igylxFLv8gxO0djsXCvhMMaqaGZpd7PAtjppNtBj27KBMaciNX0lroC+dFh4U6pfdW/v7s1Cab6EH6fU1vCVR4fea3xvtU3sJaZYMjsVO4+X1bdUgIiT37xuvQxnVEBoh44Ebmlv71xlYYx5TR0HkiqG0liq0OG7iRIUxhFOaHqWqzBsS4asy+r35rJDhGij85Im6haaCfGnojWy5VjgNAJEPjjxBQgMi2Mza6+OhPy8LIKhvklEuj5JzSgfLuy/ADSQX/DgZEifEhjog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by GV4PR04MB174932.eurprd04.prod.outlook.com with
 HTTP via P2P; Fri, 4 Dec 2026 08:35:59 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:59 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:17 +0100
Subject: [PATCH v12 08/14] ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by
 offset
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-8-4cf32fc871a0@oss.nxp.com>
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
 aruizrui@redhat.com, echanude@redhat.com, clizzi@redhat.com, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373342; l=1160;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=jFPb09TEw+o0co3IKimWFQwdujSqoSGN2BKqE5DQhEI=;
 b=oiK29MNqy1bCDIGWfHoXJUOYzfegfcprsFM3DuMOsjTLcBRXnFNdRwOrpgDURkC2Pkb3ZMg7o
 10ornJTH00jBl4WhBYuqvuVKmlQkqqSlHRkmCJTtbKGsB1PUK4FLQgC
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0072.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::17) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|GV4PR04MB174932:EE_
X-MS-PublicTrafficType: Email
client-request-id: 66d727b3-d6b8-45ed-a380-8d55e4f3378e
request-id: 9a60bc5f-b706-421f-2d0d-08df51e19f32
X-MS-Office365-Filtering-Correlation-Id: 9a60bc5f-b706-421f-2d0d-08df51e19f32
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|7416014|921020|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026121527099003|18002099003|22082099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
 rwxO3A6Czqy+wbojxwPLiT+qY5vvzlhiInhCTnYi4TydEpUili2tkVB5uqEZAmNgG665mJ75OS5o8gLZldYxTqlWpXFk1OYAGpVMxALU0DIAh+b6IFFpCuwLLOt31V3m59GQNSbqvoEOcSGCsmcYi6Txrel/zD2n/7taVdQnn885KplG/OUdmxMI9lmuRbTsvzgnBbn2iF6G6TUcLtqWnuX6P40yWaTI7fubyLQkPSerxgNGeI1to/ZwcRXOyuuGBB3zJpYZW2mi2DynWLWXLOVgtd7qaxpnKfw4Yj5FSRYl0p3W/11LH9ZO12f1TpD/DP0FDN6TvaDJf7HwFNiwAdqQ9i7GpQC5bJKVnQF3NaB0fhpNKdpbE5ms11vhUDvjY5QhJ+LFLIpSMBNl/vGmMIBb07KXjv1HQ2piIbd/5ahvCw8a5rVOQgwRYJ1dZnbpFXkp4lYNNwqvopHQB9xnmjrFlAKp4Wdn6Y3MhdxRsay8ySQKq41Fq4TlGgA2ll1RDQWAvX1fjIOghCI3tto3lrzYXkrhQR937poNn75zF4S1X9t2VdF3djDlInZBawgwFYZfKvHmHXunwB8mu832xpyMh4pDeVplv4xIXT86AfOPTJRIGW/dqTKFZgQQNfreMWjFG279O+xGdispzCae+TxIHBGUe8XfAdtvFYnQJvdA7IBrWqBt4VHn+IH2us3UbfTLWn5kjFEmVmRTJlBtsA==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(7416014)(921020)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(18002099003)(22082099003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?SmRzWkRCQ1FXZ2ZaMlBGb1BUVnlacTdkQThsU1ZpUDhZSU1JRUZzZytwMkNQ?=
 =?utf-8?B?VmRUNURkQllxNFNtQTJmbGhlLzRySlRhdVhaU2NpSzc0V2ZWL214QnRYS1Er?=
 =?utf-8?B?bWpPeVVmd05NNWpkczNScXJMckNJZlhXNk9TbkwwVTd3Z2IxNGh5Z0IwYkl6?=
 =?utf-8?B?VlgrVmFwQW9XSnNjZEJqcjBsTmNPT0d0cjduZkZHdzQyektGNHh5dWtYcVpL?=
 =?utf-8?B?NWl5M09WMlhnUzRMbHNCckpLMHdDeEFJbnR5NXdLWUtIbFhLaitKd1JlSVcw?=
 =?utf-8?B?MTl5TERZYXg5Q1l1T0JRS3RxWlVLdy9ldU5kR2ZuR3ZXVHlTZno2azlhMFYw?=
 =?utf-8?B?emRlMlBJZTV5Z2piWWNpazk0VVhac21tS0FxTndiK3NndHNMWjVRZE10WmdY?=
 =?utf-8?B?d0dDMWJMWFJPL3BKUi9URWFzUkFxSlQzdWJDR2RxOTBLWjArUjdFK3Y2a3ZC?=
 =?utf-8?B?TGNlUUVId2pySysyZGs1eEo1N1grN3JuZS9GMXhGRlMxdFY2WVM5aUNrU1Bs?=
 =?utf-8?B?TUp2bjVYbGM0S0VWZGIyOFY0VTEyQmJQVzduU1JSRUlCU1MrYkNiVnRCTExL?=
 =?utf-8?B?RVEreUt5VjdMZFh4bERsd2dqVkllZXI5VXE1c2FtNmtOMjhJckpmQ2ZLbEli?=
 =?utf-8?B?aGYraDJiaGE5bW9nbWl2eUpSL084MDhIV1Z0Zm9TSklNRm1FdFovYmpsVEFJ?=
 =?utf-8?B?b3p3bzdjNnI2SFRkazdKR2ZqWFpPS1g4ancyNmRnelptYmxpeWRuNTFSNHM0?=
 =?utf-8?B?MmpxY0tqaHMrYjY3M3FVS3NFOVk0TkZZMC9vVkw1a3grdVdwV3hJS09DYTlp?=
 =?utf-8?B?cE1PcFdXd2ZEd0t4UFZ3WTdLYlpjOC9JQkIwNjF3Zk9RK1JJS2xzQS80ODlx?=
 =?utf-8?B?RnlHamZQa0Jhc3lVVytxZDhZRmEwUUJaQzJSZWlYVmxzOTNnZWNRb25DTy8v?=
 =?utf-8?B?akgrYWR3T1ZGYklOSVhhRi82ZC94eGN4aVVaK294elVsZmlHTHhva1RRUEQ0?=
 =?utf-8?B?RldOOW1uMmtWaUJpY1N0dzN2NEYvTlBJYWpWQkd4dEJnd3NsZ1IrREpQc25H?=
 =?utf-8?B?S0kxK3A2eWdoc1lnYnBibjZtTWp2Q3dMKzg1aUpoSkcxVGIveU13T0RxaUdD?=
 =?utf-8?B?MkFXZUhOZklwM3lxWFFmRzNWdmhxcE5aOFhYUmJuT0JIOVpUTzlsWmhvRndM?=
 =?utf-8?B?NHpINjdzdGdkZVdHeStDU05DOEVVMk0rMlh2aVJGZnFuMERYTDlIQVU0ZjZl?=
 =?utf-8?B?WDl0MFpvTk9WalNmeDhYOXlRWWJ0WHJRTzZON0dEWU1iUXRkMzJ2Z3Y5U2sr?=
 =?utf-8?B?MzhlTEd5TjkwVW1oODNKcktsd2FaTVFUUmRYaWxNSVdTa0owcWEzdjQ3Vk5N?=
 =?utf-8?B?SDAvZ3Y0RHZDdGJEaU9TZElBS3V1RHljSzRDSFZxNVhwd2tNNmdLMkRaMUJv?=
 =?utf-8?B?bko1TGJRTXhEWVJ0NzUwWlFFbzd6L01SbEVpSENxYkwzVGFSRzk0NzViTk14?=
 =?utf-8?B?TnpCUnVwekRtSEpva2x6eHY4aFFqa1dVbmFKcDhiRmdscDdxcHViSWJSdjBD?=
 =?utf-8?B?L0ZmMlN5ekFyTzN3L0JuQlN5RFFIM1lkbXNkMDA1enVyUjM3L1VYNm5BME5B?=
 =?utf-8?B?V3VzVEJsdG1tOFhaVDZEUStVWFNvSGYwOEdjWEFGQU40RFZCRGVxTGI5cTJK?=
 =?utf-8?B?RjZiQVR0cFpJR3YxN0VxeldvZ04xY0MwT0pEMzNlRFV1VWZudm94Y05GbmNP?=
 =?utf-8?B?Z0J5L0pZZ0ZJU3Y0MisyWXVFMXlzL2JvNEcxcFIxM2pTZzc5NmlDVnFmdWNY?=
 =?utf-8?B?cnJ1ZThBZjBhbmF5eFhueDcvcmh2TFJ0cTdCeEtub1hSSzF3d0F2dC9kMVM3?=
 =?utf-8?B?MStmdXpMLy83TTVzdHhZMXRpdXdrYlJOb2RhVHBJeGhiM0dDMm10NGZwTXdE?=
 =?utf-8?B?NyswaWwrRk9YVERUZmRQd0l6eG1uMGp4LzE1b0Q3bDhkSDl3VHVZa21IN2NK?=
 =?utf-8?B?TEU3OUVEMmlWVGR4UG1Zd05EL29jeldzUTB0VGdkeWVOTE8yaHFIL2U3VTVP?=
 =?utf-8?B?aUlLMDFQYXdUR2xiZXI1NnZON2VibWVmQ0h0RUpWTE95TmRsQ2Z3MGh6UHZK?=
 =?utf-8?B?M3JnY1ppZzI3MXBQUHllZ2VmTzlLRDlEWHJXMVM1ZnhiUlRteWxyeksyVXg0?=
 =?utf-8?B?MG83ZEJabll1djh0VjFVcTBjeDBWRnBKUDlzbVVJU2pEZGlLTFhQSGdsZFdY?=
 =?utf-8?B?clJCZmhxRXlzdytPNkNBMVJoZDJsM0JaaWdST0w2cTl2NVBRYW92cDc5Nlp0?=
 =?utf-8?B?R1dZME42WTF4aHRqRGNydUZyMEt3TzdjcGN0TU5XT2lMVHR0YnUrdEhYMjB3?=
 =?utf-8?Q?3vRvUmY8tryQ1DmA=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a60bc5f-b706-421f-2d0d-08df51e19f32
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:59.1168
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xpdEcKQUBOJvDAzhDH9jfJ1fbme9L+pQVdVSamhayR3fD6iQZIn4JCBEj/ndmdNpRUUOas7ypfQM5kRf/lvwFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB174932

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

