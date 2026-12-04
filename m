Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373376;
	b=gWbBuzYcljDdFAud93+yrHJtCZjhX9tnlFIK0TANhvOp3acAgaRUpxtrXc2rjYlapsCk
	 LyXl7oqmDzLD+g6FwAew+CdSvLoPMES4qbrS4Yt4FIBLhDCyZ/xiGXM6+EbEGr4+57L4g
	 EZZ47uF7ZhdRW3gPnCqGGQ+fq6i8QQCtRPgGDn5dcK4/nWhkBYasWwrltCxjacIJh6ub5
	 P4Lfq2VAri8bkq0fpvrNO8Z2BR37BzgHyBFTaI/SkJQyoOnj7Q9pec5KIbqjB8voN8457
	 CkDdZO5sPrJxYeBA47Kzqr4zXsJVPzEgZpzeJcpmjz6AvI7dFG8Le9edT/5UmB8MF/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373376;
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
	bh=ZEALK/hZnO4CXb+XulhIbKwIgt3SaJVv+iFcxuMmJ3Q=;
	b=4kq6sGrK036buzNfPPZWSbGXWCswUiOnTe7vRYPFOJDaqT1PobmxpiUNP/PWGgUmZ7+f
	 aN+uTBiJg+GSAz5nbaiPUuh61woVIrgHNcqi1fSx6DdqmH+0ZG+9+kJGksF9Qur5+r8DJ
	 u20eb66eRDbQJr3tex9NuuEnxe9pFDSXSie/q8fJt5b+aimP+DAcITGFse7Z2ebxXvC9v
	 nnhTFT1IAV1LZ0qrJbxIqoijmHS1C6K5gP5q1L9VRNZtWzjPCWkpS24zZNGMiAcElkP7o
	 c/1pVwDJb1K3FxqrQYb7xmKcWtZqxqmuUHlzuRTO1gWTs5Dec/pjOQSBml9jKrk99Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Qe2qDRuM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.43
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011043.outbound.protection.outlook.com [52.101.65.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EECF60A262D;
	Fri,  4 Dec 2026 08:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EECF60A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Qe2qDRuM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cJO5ODqELMKiwfPO6If6OwG865deeC97+tNCtRKKOU6oFau85C+WUt9DxcKuFp1uB7o+9w7GSOelOY9CoBA7c4qGSgN+vd0Ul4q70evOYqkMiRAvweevX+QrYppfNO15CW8yr+TgjxvJ21VJUhzVsMAZ/IG0MjLXHk+0rWK/xVArCAWXymBxr680bZHTf8qwiO7NQBHEkkSk6JiVDCOCFAuPEuXMGmAehXtLVwqxYIputSfUl6UZFkaVcrwpSUP2IvO2ik2jouleBvyf9dqYWIN2zU1vbW3BgZb0Qg7Y/dlmDOpZBioGEN9THiPQPijG6rV0v9JvDZUxisgF0lY9Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZEALK/hZnO4CXb+XulhIbKwIgt3SaJVv+iFcxuMmJ3Q=;
 b=ZOqEgCfw61DOKAAMczQMx+1jWWcmKCWDg5uKG1WsrHp76fj/yP36RYm45rqRvfaVY7QcpMhoc0qoQHCb4MzXStK/WijmOxkYga2c16j/8y1ri/yltky5pWdobyL6BkBumPIhq6eCLPFgNgoIhBterB0K9FDPVNC7xjxpIkLN5vj2cHeUcn5VABLZP7u3xCgxJWYAu4HMhW3bHET90OPzwzb+lDsp2CZotq0WiwPkL1p1iSqrOpGSEsaj4pzvMlCnKOfTL0S7XosSY8ZSdX2aWmyuyYe8w8ycRh3qBlla/Xr5jNYw6SJL+ClRsl+16V2Jaa75t0hYBkl+rh02hrAtog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZEALK/hZnO4CXb+XulhIbKwIgt3SaJVv+iFcxuMmJ3Q=;
 b=Qe2qDRuMlHYLnVHy69Wy3aBs+xuH1bH/bECk/zYd1lg2+r+Askwpkv8bwNpofZhqGwTS7XsIVALu1qZnx1p3q5E4wwmQVdVRb3Ft/0hNmFIQz/6cLr3DjZn8HD8IDHmUp264+rGDlfQ5rFbsa6Teh7zLU1W9WGvyFIUZxJBdZA3jqpZ0VvVLHSaxwMpUSDvAlv6zYaL7Z51GrkJrAEXjuFXrT9jyr9Y9LcXaOPRPTEgXMVJcIVPWLbnfX1f2ZhVN+OcWvw2SKeOsiAVwOe6kp5VHoDasvJ3FytLmFXMtI2ps2446p3HjfCv6SR5ndvl+BRseu8Kgj5hikqh3RxFCxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by VI1PR04MB9884.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:36:08 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:36:08 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:22 +0100
Subject: [PATCH v12 13/14] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-13-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373343; l=22610;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=xbAbcxciMPvd5T3SKK/F/H6GWDptVGMOJckCeOlOURI=;
 b=L18wOBHtl513s1pDB6emCNYiLYcBwPREhKcoPDUTQ31qzhpnn8g0NsZJzmeSQ9Cby3XnqBez7
 mF0OQ4Q012lBzk/wy3Ox5Td7/fVyiq0LdOh0X+XG66ZOCetEZ0aqPQ/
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|VI1PR04MB9884:EE_
X-MS-PublicTrafficType: Email
client-request-id: 21450d50-e9cc-4ecd-a653-c69a41a32e0a
request-id: d7ded847-0dee-4896-b584-08df51e1a4a3
X-MS-Office365-Filtering-Correlation-Id: d7ded847-0dee-4896-b584-08df51e1a4a3
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|7416014|261102123227099003|921020|261028144727099003|56012099006|261026121527099003|261022075727099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
 jyzGg8A8KB1u/pc/D4w4CXCh0xpAAfd73l8xgoyondgGQMZ+iQrdU59vXvl1L2rsAtE+zLNFFLd8MevIPpZFi2PxJJV5XkBfQuWeaSH+iLuXEqSBVL2nAbDmarBLmYUDlSDujIXdPWF1khXJEDthWI0sCdWjmUTNy+UgzuqsVxzB/qpQPMJAUMDXusDmXUXaa67R72jlaA9P1xXhYVa2osNwnrQjGm7Vj6FzT+xFtsJms7vcZA/o0dRMl/5xCg+zgkz76vcg5e5P23Ti17FjMmzmo7iFfU72hkP7Pu3APYsIfY18tKxwf4IdZAPTUG/rnqv8lHxjutwgtIIuTsWCqKmz2L8qGtvneUM9N4SQR9SooI9FxVIp8j0eexaMk6lRPItmBjHLpRvjIS/rJk0RWNmEGQllxmRNc9OdmrdkYGyxB3byT3j7DCLl7DNtkbJXn0IqzcrpBLsPM3Zq+qbCUzqdmS9OUVjBuVCqOH76DccJzeVlkjiMGFfk11nwoawjOG0U6d7fIKIRrXn6kFqiU70e61N6l35/4sQdtYMD6VoWecN2kAr/33EiP5fXoQy47nEVDL7eAusJWf8L65vwoBqYhnHKqqHWqN6kHY39VXSdXrh0ZzEXPFVE5i3AaIyMmxAucbQdrGqffhnsxwOh1KY9YrJW8IC5QhXGa1LsPFQ+goe7VQIYCgMviC9qM3yWzvLxCFgsAogwjUS4eTYUlg==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(7416014)(261102123227099003)(921020)(261028144727099003)(56012099006)(261026121527099003)(261022075727099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?SkRJdE5oTmdkMGRaYVlqSE1MM0kvb3c0cHB5VW1yb0lnOU5GSkhGejJBUWNo?=
 =?utf-8?B?ek1SUllvNnRjZEdoclJsd2ZjdUNkNUxOSDBxam5XbFZYWFMyT1kyV3FsalJM?=
 =?utf-8?B?aEVMRFlmWlRZdHVJNDArUTFCUlQ3NkxIenFmalhvMHNkdEx1WU1XT1NIUXNl?=
 =?utf-8?B?a0hUS2w4eFU5MFFGVUFVV3AwVjE4SG4xaXhmM1lMMlNtTndrd3pHa3RUcDg1?=
 =?utf-8?B?b1F4b2VNYUVmMjVzTGk1ME9QZzZOUk1qVVZQYldLQU0xRWRoNWoxK2E0ME1C?=
 =?utf-8?B?SXl3SEJBWTJqUjlhZzJxUnZxeUlKRTM1b1A3a3hlaFdDYzlZelNkc0JCZnRx?=
 =?utf-8?B?Q0dxY2txWmZGdW9QMXp6M3lTanFLM0tLTG9BQzlKVFN4ZFFLcllpV3d6a3Zp?=
 =?utf-8?B?ZkRXTjAxWmJzODNHNFZLd25uRllWTGZxVEFwR2pKWWtiOExUYitaYWlSLzVr?=
 =?utf-8?B?MkFpRU1BQTd0cGF0d3c0T2EyTmNaM1NDanVsSnFnTlNUcXM1VndOcSs0VmxJ?=
 =?utf-8?B?YkN5UVpVZEdiYWJReHkxT0V2NVBIU1NsSjdPNEY0VUxvckJmbnU2NWZOT1dI?=
 =?utf-8?B?SmlkT0N6NUFFZXZSZ0Q0SU85OEN1UjZjeUV6OHVxRGtEd25ocEtGcnlBdjBw?=
 =?utf-8?B?a1FVZkdNbDZJbWpWL2F3dm1rdzdEMW14QjlRQzgxQjZkdXE5OHdjVlBEclkr?=
 =?utf-8?B?a0FndWR6MnFLTnB3dmd2Ukg0TkJYazJmNEZ4aVVQWHZNRG9Ec1Q2MHAzMzBP?=
 =?utf-8?B?WG5xc0NNTWROMGZVcFYzTEM4TTVVZDNhbVNYOUhtdVFCM2lkbDk1UXhVMjJK?=
 =?utf-8?B?ZThxNjA2T0tieXNEY0ZXcFloVENlTlJyQ2k0NWIvNjJ3Qzc3dHhFOFVvTy82?=
 =?utf-8?B?ak5hemlsa0FSU3hBc3FhckZQMW1zTTZDL29aWFpQSXNTRWdlcmhuTFozallF?=
 =?utf-8?B?Zkx1cDN0TzhGM1ZUQ2pqUm5DZlRmU1hianBscDd3Y2hrNzRsRHFFWnZTL2lC?=
 =?utf-8?B?NEdIYVdVMDBJUmlMTCtmSXFrT01WTXlNZ1VOblIxcTUrcnFHQVFBRGhWZjAv?=
 =?utf-8?B?bFY1RHBVdkRPZ1RRNDZmWldzekpwa1RlNHU5Y01JamJjY0M1V2twNjRUQWtR?=
 =?utf-8?B?N1NpcWF1K2szYjNaOGozNUNvcnAzczRhS2JMTXFYS0xTWnViUm9qdVphRUlj?=
 =?utf-8?B?M3FGbHJLTDZLNEs2VnkreDdCSGl2MzlwdVpDczBWMExrZ2pUQWxRdUtydFJR?=
 =?utf-8?B?cWdoSDYzcXNCOW1oRFNDRnlxaWxEeHQyM3VHQkJabElDYlAvZ0UyVHU0UWdr?=
 =?utf-8?B?OUpyMjR4RkRybzh2eXVxdmpnT1VMSk92NzAybnhXUk92MU9Pa0x1ZmhrTjRx?=
 =?utf-8?B?MytUczlHMFFad0FsWFltQTU3Z0M2bkkzNUVuUDNRb1REMTZ5Z0k4ZnppL3Ji?=
 =?utf-8?B?dTU5djE3UE5KMk1iR3hUYS9ybjNTMHlvUGFHV1pEMlpzVTlsb1JXUTlCaFh2?=
 =?utf-8?B?NnZmY0xCUHBBUHJXMUZMa1JGUHZCajZ6LzdYbEU5VWRUUmhUUEczdngvZVJF?=
 =?utf-8?B?RlhxZmpBUE93SlA5RDVtQjhZRDRFVlJTT2Y2VkVLVVdJd3g4RHd3RlphSnFT?=
 =?utf-8?B?dmxhNjNhUTFuTS9zZmswT3Mzd3pJSnR0QVhVbGcwcHUzVkNrMWZKdUV2aGcw?=
 =?utf-8?B?U0JuaGJ4WGhJQ0x4RzBhaTdHbUxLcmVicUE2UzY0ZGdOUUJJR3V0blZMRE91?=
 =?utf-8?B?K1M2a1dPbzFQMzl0cFNxZllvcUo5ME5YTktISnN0WGx4ZE96NUUrSDNRWXJs?=
 =?utf-8?B?cFI0THIzUDNhUUVSQjFReDNnVWZ6RjNQYnExSERMTCtSQnJJT0lZd2xLRVcw?=
 =?utf-8?B?WjVjRFRmS3liZmNUNVg1bVJFTmlKU0ZMNUViUnE1SzB3UmJ3c1dBeDkvVTNZ?=
 =?utf-8?B?bGYvd3FmUTE2OU5QdG5xRUFpMUo4dG1TRDNuaU9ROFpETzcza1JtdllCemlH?=
 =?utf-8?B?V3hieTZLd3VGazZ5cjJSUHdXN3hKSFVpT3d1QUVsbFFzRzF3NHZQTytXWVhl?=
 =?utf-8?B?YmZIeGVvQ0JaN2tlSmxkMHZnWjd4L0I2RGlSOGY0ajFYbzE0RXdINGVMWmJS?=
 =?utf-8?B?T1J4N3dxU2VvdnVsZXlHNnZMYytJcGVGUm5QOEEwVkZCZUtncWFuOVpoSFho?=
 =?utf-8?B?SXp4Z1R3R3U0L2g2aU1Eb0NUbUlxVUNUY0lQcTdSNlZFQVlRYWtBVkZZQnBZ?=
 =?utf-8?B?OEFXZ3ZkV21ieUtwOGpZSkN5ZlRHYVZQQnMzWW11cGJQSFFIYmcxdmpEU3Js?=
 =?utf-8?B?Rkw0LzhKWTMxd0k4WE54ZkhLdEhjOVMyZ3BsbklWK1E3MVpPZUVwNy9tV3FH?=
 =?utf-8?Q?P5b9u/BV9otyON/c=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7ded847-0dee-4896-b584-08df51e1a4a3
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:36:08.2539
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wdWgOcnoHEY5RtFMFcAuMjSDATfdkIu1FaVj5sgz6nCpTlexosKWp3lDHYHtO/40VgeEX2xsblzWFcpYyTxAFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB9884

Add support for the UFS host controller on the NXP S32N79 SoC, built on
the Synopsys DesignWare (DWC) UFS architecture, using the UFSHCD DWC and
UFSHCD platform glue.

This controller requires S32N79-specific initialization prior to
UIC_LINKSTARTUP, including:
  - programming SCM.ONE_US_TICK and HC.HCLKDIV based on the core clock,
  - applying the vendor-defined M-PHY calibration sequence,
  - selecting the M-PHY rate series and applying the RX rate-select
    override before each switch to an HS power mode, and
  - clearing the DWC BUSTHRTL low-power gating enables (LP_PGE and
    LP_AH8_PGE) and clock gating (CGE) after each HCE enable, because
    clock and power gating are not supported on this platform.

The M-PHY supports several boot modes for loading its firmware. Only the
mode where the firmware runs from the internal ROM is supported for now.

The connection setup done after link startup follows the Synopsys
recommended sequence for this HC/M-PHY integration.

UFSHCD_QUIRK_PERFORM_LINK_STARTUP_ONCE is set because the link_startup
PRE_CHANGE hook resets, re-initializes and re-calibrates the M-PHY. A
single DME_LINKSTARTUP is sufficient on this platform, and issuing it a
second time would needlessly repeat this sequence on an already
established link.

The "core" clock has a fixed rate set by the clock provider. Pass
UFSHCD_PLTFRM_FIXED_RATE_CLKS to ufshcd_pltfrm_init() so that the UFS
core enables and gates it without an OPP table or freq-table-hz.

During system suspend the firmware removes power from the whole UFS
block, so neither the device nor the link state can be retained. Set
spm_lvl to UFS_PM_LVL_5 (device powered off, link off) so the core does a
full re-initialization on resume.

Assisted-by: LLM
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/Kconfig         |  12 +
 drivers/ufs/host/Makefile        |   1 +
 drivers/ufs/host/ufs-nxp-s32n7.c | 546 +++++++++++++++++++++++++++++++++++++++
 drivers/ufs/host/ufshcd-dwc.h    |  12 +
 drivers/ufs/host/ufshci-dwc.h    |   8 +
 5 files changed, 579 insertions(+)

diff --git a/drivers/ufs/host/Kconfig b/drivers/ufs/host/Kconfig
index ff170c0b6da0..e8ee7dd05f1a 100644
--- a/drivers/ufs/host/Kconfig
+++ b/drivers/ufs/host/Kconfig
@@ -168,3 +168,15 @@ config SCSI_UFS_AMD_VERSAL2
 
 	  Select this if you have UFS controller on AMD Versal Gen 2 SoC.
 	  If unsure, say N.
+
+config SCSI_UFS_S32N7
+	tristate "NXP S32N7 platform driver"
+	depends on SCSI_UFSHCD_PLATFORM && (ARCH_S32 || COMPILE_TEST)
+	help
+	  This selects the S32N7 specific additions on top of the UFSHCD DWC
+	  and UFSHCD platform driver. UFS host on S32N79 needs some vendor
+	  specific configurations like PHY and vendor specific register accesses
+	  before accessing the hardware.
+
+	  Select this if you have UFS controller on an S32N7 based board.
+	  If unsure, say N.
diff --git a/drivers/ufs/host/Makefile b/drivers/ufs/host/Makefile
index 7d8db67eb23c..a2f4a1d0b3ae 100644
--- a/drivers/ufs/host/Makefile
+++ b/drivers/ufs/host/Makefile
@@ -4,6 +4,7 @@ CONTEXT_ANALYSIS := y
 
 obj-$(CONFIG_SCSI_UFS_DWC_TC_PCI) += tc-dwc-g210-pci.o ufshcd-dwc.o tc-dwc-g210.o
 obj-$(CONFIG_SCSI_UFS_DWC_TC_PLATFORM) += tc-dwc-g210-pltfrm.o ufshcd-dwc.o tc-dwc-g210.o
+obj-$(CONFIG_SCSI_UFS_S32N7) += ufs-nxp-s32n7.o ufshcd-dwc.o
 obj-$(CONFIG_SCSI_UFS_CDNS_PLATFORM) += cdns-pltfrm.o
 obj-$(CONFIG_SCSI_UFS_QCOM) += ufs-qcom.o
 obj-$(CONFIG_SCSI_UFS_EXYNOS) += ufs-exynos.o
diff --git a/drivers/ufs/host/ufs-nxp-s32n7.c b/drivers/ufs/host/ufs-nxp-s32n7.c
new file mode 100644
index 000000000000..8d73a7179d99
--- /dev/null
+++ b/drivers/ufs/host/ufs-nxp-s32n7.c
@@ -0,0 +1,546 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/iopoll.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+
+#include "ufshcd-pltfrm.h"
+#include "ufshcd-dwc.h"
+#include "ufshci-dwc.h"
+
+/* SCM Register Offsets. */
+#define SCM_ONE_US_TICK			0x2C
+#define SCM_STATUS			0x30
+
+/* SCM_ONE_US_TICK Register. */
+#define SCM_ONE_US_TICK_MASK		GENMASK(8, 0)
+
+/* SCM_STATUS (MPHY_RAM_CONFIG_STATUS in the RM) register fields. */
+#define SCM_STATUS_PHY_RESET_MASK		BIT(0)
+#define SCM_STATUS_SRAM_BYPASS_MASK		BIT(1)
+#define SCM_STATUS_SRAM_EXT_LD_DONE_MASK	BIT(2)
+#define SCM_STATUS_SRAM_INIT_DONE_MASK		BIT(16)
+
+#define SCM_STATUS_PHY_RESET(val)		\
+	FIELD_PREP(SCM_STATUS_PHY_RESET_MASK, val)
+
+#define SCM_STATUS_SRAM_BYPASS(val)		\
+	FIELD_PREP(SCM_STATUS_SRAM_BYPASS_MASK, val)
+
+/* Driver-defined upper bound for the M-PHY SRAM init to complete: 3 s. */
+#define CFG_MPHY_INIT_TIMEOUT_VALUE_US	3000000
+/* Driver-defined poll interval while waiting for SRAM_INIT_DONE: 1 ms. */
+#define CFG_MPHY_INIT_POLL_INTERVAL_US	1000
+
+/* Clock validation limits. */
+#define MAX_VALID_ONE_US_TICK		SCM_ONE_US_TICK_MASK
+
+/* CPort definitions */
+#define CPORT_0				0
+
+/* Driver-defined upper bound for completing a Hibern8 transition: 1 s. */
+#define HBRN8_POLL_TOUT_MS		1000
+
+/* The M-PHY sequences below program exactly two lanes per direction. */
+#define S32N7_NUM_LANES			2
+
+/**
+ * struct s32n7_phy_reg - PHY CR (config-register) write entry
+ * @reg: Register offset/address
+ * @val: Value to write
+ */
+struct s32n7_phy_reg {
+	u32 reg;
+	u32 val;
+};
+
+/**
+ * struct s32n7_soc_data - SoC-specific configuration data
+ * @vops: UFS host controller variant operations
+ * @reset_config: MPHY reset DME attributes (programmed while PHY held in reset)
+ * @reset_config_count: number of entries in @reset_config
+ * @calib_mphy_disabled: CR calibration writes performed while the MPHY is disabled
+ * @calib_mphy_disabled_count: number of entries in @calib_mphy_disabled
+ * @calib_mphy_enabled: CR calibration writes performed while the MPHY is enabled
+ * @calib_mphy_enabled_count: number of entries in @calib_mphy_enabled
+ */
+struct s32n7_soc_data {
+	struct ufs_hba_variant_ops vops;
+	const struct ufshcd_dme_attr_val *reset_config;
+	size_t reset_config_count;
+	const struct s32n7_phy_reg *calib_mphy_disabled;
+	size_t calib_mphy_disabled_count;
+	const struct s32n7_phy_reg *calib_mphy_enabled;
+	size_t calib_mphy_enabled_count;
+};
+
+/**
+ * struct s32n7_ufs - S32N7 UFS host controller data
+ * @reg_scm: SCM register base address
+ * @soc_data: SoC-specific configuration data
+ */
+struct s32n7_ufs {
+	void __iomem *reg_scm;
+	const struct s32n7_soc_data *soc_data;
+};
+
+/**
+ * ufs_s32n7_phy_write_sequence - Write a sequence of PHY registers
+ * @hba: UFS host controller instance
+ * @cfg: Array of register configurations
+ * @count: Number of entries in the array
+ *
+ * Return: 0 on success, error code on failure
+ */
+static int ufs_s32n7_phy_write_sequence(struct ufs_hba *hba,
+					const struct s32n7_phy_reg *cfg,
+					size_t count)
+{
+	int ret;
+	size_t i;
+
+	for (i = 0; i < count; i++) {
+		ret = ufshcd_dwc_phy_reg_write(hba, cfg[i].reg, cfg[i].val);
+		if (ret) {
+			dev_err(hba->dev,
+				"Failed to write PHY reg 0x%x = 0x%x (step %zu)\n",
+				cfg[i].reg, cfg[i].val, i);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int ufs_s32n7_configure_clocks(struct ufs_hba *hba)
+{
+	struct s32n7_ufs *ufs = ufshcd_get_variant(hba);
+	struct device *dev = hba->dev;
+	struct ufs_clk_info *clki;
+	unsigned long clk_rate = 0;
+	unsigned long one_us_tick;
+
+	/*
+	 * The core reference clock is managed by the UFS core (it is listed in
+	 * the DT via clock-names as a fixed rate clock and added to
+	 * hba->clk_list_head). Read its rate from there to derive
+	 * ONE_US_TICK/HCLKDIV.
+	 */
+	list_for_each_entry(clki, &hba->clk_list_head, list) {
+		if (!IS_ERR_OR_NULL(clki->clk) &&
+		    !strcmp(clki->name, "core")) {
+			clk_rate = clk_get_rate(clki->clk);
+			break;
+		}
+	}
+
+	if (!clk_rate) {
+		dev_err(dev, "Failed to get valid clock rate.\n");
+		return -EINVAL;
+	}
+
+	one_us_tick = clk_rate / USEC_PER_SEC;
+	if (one_us_tick == 0 || one_us_tick > MAX_VALID_ONE_US_TICK) {
+		dev_err(dev, "Invalid one_us_tick value: %lu (clk_rate: %lu Hz).\n",
+			one_us_tick, clk_rate);
+		return -EINVAL;
+	}
+
+	dev_dbg(dev, "Core clock rate: %lu Hz, one_us_tick = %lu.\n",
+		clk_rate, one_us_tick);
+
+	/*
+	 * Configure the micro-second tick rate generator based on core
+	 * clock rate.
+	 */
+	writel(one_us_tick, ufs->reg_scm + SCM_ONE_US_TICK);
+	ufshcd_dwc_program_clk_div(hba, one_us_tick);
+
+	return 0;
+}
+
+static int ufs_s32n7_hce_enable_notify(struct ufs_hba *hba,
+				       enum ufs_notify_change_status status)
+{
+	u32 reg;
+
+	if (status != POST_CHANGE)
+		return 0;
+
+	/*
+	 * Clear the DWC low-power gating (BUSTHRTL) so a doorbell write can
+	 * wake the link out of hibernate. LP_PGE (generic low-power) and
+	 * LP_AH8_PGE (Auto-Hibern8) both reset to 1.
+	 * Clock gating is not supported either, so also clear CGE (resets
+	 * to 1) to stop the core from generating ufs_idle_ind.
+	 */
+	reg = ufshcd_readl(hba, DWC_UFS_REG_BUSTHRTL);
+	reg &= ~(DWC_UFS_BUSTHRTL_CGE | DWC_UFS_BUSTHRTL_LP_PGE |
+		 DWC_UFS_BUSTHRTL_LP_AH8_PGE);
+	ufshcd_writel(hba, reg, DWC_UFS_REG_BUSTHRTL);
+
+	return 0;
+}
+
+static int ufs_s32n7_phy_initial_calib(struct ufs_hba *hba)
+{
+	struct s32n7_ufs *ufs = ufshcd_get_variant(hba);
+	int ret;
+
+	/* Calibrations that must run while the MPHY is disabled. */
+	ret = ufs_s32n7_phy_write_sequence(hba, ufs->soc_data->calib_mphy_disabled,
+					   ufs->soc_data->calib_mphy_disabled_count);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYCFGUPDT, 0), 0x1);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYDISABLE, 0), 0x0);
+	if (ret)
+		return ret;
+
+	/* Calibrations that must run while the MPHY is enabled. */
+	ret = ufs_s32n7_phy_write_sequence(hba, ufs->soc_data->calib_mphy_enabled,
+					   ufs->soc_data->calib_mphy_enabled_count);
+	if (ret)
+		return ret;
+
+	return ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYCFGUPDT, 0), 0x1);
+}
+
+static int ufs_s32n7_link_startup_pre_change(struct ufs_hba *hba)
+{
+	struct s32n7_ufs *ufs = ufshcd_get_variant(hba);
+	struct device *dev = hba->dev;
+	int ret;
+	u32 reg;
+
+	ret = ufs_s32n7_configure_clocks(hba);
+	if (ret)
+		return ret;
+
+	/*
+	 * Each MPHY start-up sequence must begin with the PHY held in reset.
+	 * The PHY may still be running here (host reset / error recovery), so
+	 * first restore the register to its reset value (PHY_RESET = 1) before
+	 * changing the SRAM configuration. No delay or readback is required
+	 * between the two writes.
+	 */
+	writel(SCM_STATUS_PHY_RESET(1), ufs->reg_scm + SCM_STATUS);
+
+	/*
+	 * The M-PHY firmware runs from the internal ROM:
+	 *  SCM_STATUS.SRAM_BYPASS = 1
+	 *  SCM_STATUS.SRAM_EXT_LD_DONE = 0
+	 */
+	writel(SCM_STATUS_PHY_RESET(1) | SCM_STATUS_SRAM_BYPASS(1),
+	       ufs->reg_scm + SCM_STATUS);
+
+	/* MPHY reset configuration: vendor attributes set while PHY in reset. */
+	ret = ufshcd_dwc_dme_set_attrs(hba, ufs->soc_data->reset_config,
+				       ufs->soc_data->reset_config_count);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYCFGUPDT, 0), 0x1);
+	if (ret)
+		return ret;
+
+	/* Release PHY_RESET. */
+	writel(readl(ufs->reg_scm + SCM_STATUS) & ~SCM_STATUS_PHY_RESET_MASK,
+	       ufs->reg_scm + SCM_STATUS);
+
+	/* Wait until SRAM_INIT_DONE = 1. */
+	ret = readl_poll_timeout(ufs->reg_scm + SCM_STATUS, reg,
+				 reg & SCM_STATUS_SRAM_INIT_DONE_MASK,
+				 CFG_MPHY_INIT_POLL_INTERVAL_US,
+				 CFG_MPHY_INIT_TIMEOUT_VALUE_US);
+	if (ret) {
+		dev_err(dev, "UFS MPHY init not done!\n");
+		return ret;
+	}
+
+	/* Start of initial calibration */
+	ret = ufs_s32n7_phy_initial_calib(hba);
+	if (ret) {
+		dev_err(dev, "UFS MPHY initial calibration failed!\n");
+		return ret;
+	}
+
+	/* Network layer: set Local DeviceID. */
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(N_DEVICEID, 0), 0x0);
+	if (ret)
+		return ret;
+
+	/* End of Gear1 settings */
+
+	return ufshcd_dme_check_tx_hibern8(hba, hba->lanes_per_direction,
+					   HBRN8_POLL_TOUT_MS);
+}
+
+static int ufs_s32n7_link_startup_post_change(struct ufs_hba *hba)
+{
+	static const struct ufshcd_dme_attr_val cport_setup[] = {
+		{ UIC_ARG_MIB_SEL(T_CONNECTIONSTATE, CPORT_0),
+				CPORT_IDLE, DME_LOCAL },
+		{ UIC_ARG_MIB_SEL(T_CPORTFLAGS, CPORT_0),
+				CPORT_DEF_FLAGS, DME_LOCAL },
+		{ UIC_ARG_MIB_SEL(T_CONNECTIONSTATE, CPORT_0),
+				CPORT_CONNECTED, DME_LOCAL },
+	};
+	u32 data = 0;
+	int ret;
+
+	/* Set Connection State to IDLE (it allows CPort Attributes to be set). */
+	ret = ufshcd_dwc_dme_set_attrs(hba, cport_setup, ARRAY_SIZE(cport_setup));
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(T_CONNECTIONSTATE, CPORT_0), &data);
+	if (ret)
+		return ret;
+
+	if (data != CPORT_CONNECTED) {
+		dev_err(hba->dev, "CPort 0 not connected (state %u)\n", data);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int ufs_s32n7_link_startup_notify(struct ufs_hba *hba,
+					 enum ufs_notify_change_status status)
+{
+	int err;
+
+	if (status == PRE_CHANGE)
+		return ufs_s32n7_link_startup_pre_change(hba);
+
+	/* POST_CHANGE */
+	err = ufshcd_dwc_link_is_up(hba);
+	if (err) {
+		dev_err(hba->dev, "Link is not up.\n");
+		return err;
+	}
+
+	return ufs_s32n7_link_startup_post_change(hba);
+}
+
+static int ufs_s32n7_pwr_change_pre_change(struct ufs_hba *hba,
+					   const struct ufs_pa_layer_attr *pwr)
+{
+	/*
+	 * RX rate-select override sequence: assert the override, then deassert
+	 * the value, then drop the override enable so normal operation resumes.
+	 */
+	static const struct s32n7_phy_reg pwr_change_phy_regs[] = {
+		{ RX_OVRD_IN_1(0), MPHY_RX_OVRD_EN | MPHY_RX_OVRD_VAL },
+		{ RX_OVRD_IN_1(1), MPHY_RX_OVRD_EN | MPHY_RX_OVRD_VAL },
+		{ RX_OVRD_IN_1(0), MPHY_RX_OVRD_EN },
+		{ RX_OVRD_IN_1(1), MPHY_RX_OVRD_EN },
+		{ RX_OVRD_IN_1(0), 0x0 },
+		{ RX_OVRD_IN_1(1), 0x0 },
+	};
+	u32 rate;
+	int ret;
+
+	/* Rate change only applies to the HS power modes. */
+	if (!ufshcd_is_hs_mode(pwr))
+		return 0;
+
+	/*
+	 * Select the M-PHY rate (rate series) that matches the mode the core
+	 * has negotiated with the device.
+	 */
+	rate = (pwr->hs_rate == PA_HS_MODE_B) ? CB_RATE_B : CB_RATE_A;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(CBRATESEL, 0), rate);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYCFGUPDT, 0), 0x1);
+	if (ret)
+		return ret;
+
+	/* Apply the RX rate-select override now that the target rate is set. */
+	return ufs_s32n7_phy_write_sequence(hba, pwr_change_phy_regs,
+					   ARRAY_SIZE(pwr_change_phy_regs));
+}
+
+static int ufs_s32n7_pwr_change_notify(struct ufs_hba *hba,
+				       enum ufs_notify_change_status status,
+				       struct ufs_pa_layer_attr *pwr)
+{
+	int err = 0;
+
+	if (status == PRE_CHANGE) {
+		err = ufs_s32n7_pwr_change_pre_change(hba, pwr);
+		if (err)
+			dev_err(hba->dev, "Power mode pre-change failed (%d).\n",
+				err);
+	}
+
+	return err;
+}
+
+static int ufs_s32n7_init(struct ufs_hba *hba)
+{
+	struct device *dev = hba->dev;
+	struct platform_device *pdev = to_platform_device(dev);
+	struct s32n7_ufs *ufs;
+
+	ufs = devm_kzalloc(dev, sizeof(*ufs), GFP_KERNEL);
+	if (!ufs)
+		return -ENOMEM;
+
+	ufs->soc_data = container_of_const(hba->vops, struct s32n7_soc_data, vops);
+
+	if (hba->lanes_per_direction != S32N7_NUM_LANES)
+		return dev_err_probe(dev, -EINVAL,
+				     "unsupported lanes-per-direction %u (expected %u)\n",
+				     hba->lanes_per_direction, S32N7_NUM_LANES);
+
+	hba->quirks |= UFSHCD_QUIRK_PERFORM_LINK_STARTUP_ONCE;
+	hba->spm_lvl = UFS_PM_LVL_5;
+
+	ufs->reg_scm = devm_platform_ioremap_resource_byname(pdev, "scm");
+	if (IS_ERR(ufs->reg_scm))
+		return dev_err_probe(dev, PTR_ERR(ufs->reg_scm),
+				     "ioremap failed for SCM registers.\n");
+
+	ufshcd_set_variant(hba, ufs);
+
+	return 0;
+}
+
+/*
+ * MPHY reset configuration: vendor DME attributes programmed while the PHY is
+ * held in reset. Programs the reference-clock, RX squelch, RX Rhold and
+ * CR-parallel control attributes.
+ */
+static const struct ufshcd_dme_attr_val s32n79_reset_config[] = {
+	/*
+	 * Disable reference clock gating support and override the UniPro and
+	 * application reference clock enable inputs to 0.
+	 */
+	{ UIC_ARG_MIB_SEL(CBREFCLKCTRL2, 0),
+		CBREFREFCLK_GATE_OVR_EN | CBREFCLK_EN_UNIPRO_OVR_EN |
+		CBREFCLK_EN_APP_OVR_EN, DME_LOCAL },
+	/* RX squelch control. */
+	{ UIC_ARG_MIB_SEL(RXSQCONTROL, SELIND_LN0_RX), 0x1, DME_LOCAL },
+	{ UIC_ARG_MIB_SEL(RXSQCONTROL, SELIND_LN1_RX), 0x1, DME_LOCAL },
+	/* RX Rhold control option. */
+	{ UIC_ARG_MIB_SEL(RXRHOLDCTRLOPT, SELIND_LN0_RX), 0x2, DME_LOCAL },
+	{ UIC_ARG_MIB_SEL(RXRHOLDCTRLOPT, SELIND_LN1_RX), 0x2, DME_LOCAL },
+	/* CR parallel selection. */
+	{ UIC_ARG_MIB_SEL(CBCRCTRL, 0), 0x1, DME_LOCAL },
+};
+
+/* Calibrations that must run while the MPHY is disabled. */
+static const struct s32n7_phy_reg s32n79_calib_mphy_disabled[] = {
+	/* Bypass RX AFE calibration. */
+	{ FAST_FLAGS(0), MPHY_FAST_RX_AFE_CAL },
+	{ FAST_FLAGS(1), MPHY_FAST_RX_AFE_CAL },
+};
+
+/* Calibrations that must run while the MPHY is enabled. */
+static const struct s32n7_phy_reg s32n79_calib_mphy_enabled[] = {
+	/* Write ATT offset compensation code to internal DAC. */
+	{ RX_DAC_CTRL_OVRD(0), 0x1 },
+	{ RX_DAC_CTRL_OVRD(1), 0x1 },
+	{ RX_DAC_CTRL(0), 0x8E },
+	{ RX_DAC_CTRL(1), 0x91 },
+	{ RX_DAC_CTRL_SEL(0), 0x1 },
+	{ RX_DAC_CTRL_SEL(1), 0x1 },
+	{ RX_DAC_CTRL_EN(0), 0x1 },
+	{ RX_DAC_CTRL_EN(1), 0x1 },
+	{ RX_DAC_CTRL_OVRD(0), 0x0 },
+	{ RX_DAC_CTRL_OVRD(1), 0x0 },
+	/* Write CTLE offset compensation code to internal DAC. */
+	{ RX_DAC_CTRL_OVRD(0), 0x1 },
+	{ RX_DAC_CTRL_OVRD(1), 0x1 },
+	{ RX_DAC_CTRL(0), 0x71 },
+	{ RX_DAC_CTRL(1), 0x7F },
+	{ RX_DAC_CTRL_SEL(0), 0x2 },
+	{ RX_DAC_CTRL_SEL(1), 0x2 },
+	{ RX_DAC_CTRL_EN(0), 0x1 },
+	{ RX_DAC_CTRL_EN(1), 0x1 },
+	{ RX_DAC_CTRL_OVRD(0), 0x0 },
+	{ RX_DAC_CTRL_OVRD(1), 0x0 },
+	/* FW Calibration configuration. */
+	{ FW_CALIB_CCFG(0), MPHY_FW_CALIB_CFG_VAL },
+	{ FW_CALIB_CCFG(1), MPHY_FW_CALIB_CFG_VAL },
+};
+
+static const struct s32n7_soc_data s32n79_soc_data = {
+	.vops = {
+		.name = "s32n79",
+		.init = ufs_s32n7_init,
+		.link_startup_notify = ufs_s32n7_link_startup_notify,
+		.hce_enable_notify = ufs_s32n7_hce_enable_notify,
+		.pwr_change_notify = ufs_s32n7_pwr_change_notify,
+	},
+	.reset_config = s32n79_reset_config,
+	.reset_config_count = ARRAY_SIZE(s32n79_reset_config),
+	.calib_mphy_disabled = s32n79_calib_mphy_disabled,
+	.calib_mphy_disabled_count = ARRAY_SIZE(s32n79_calib_mphy_disabled),
+	.calib_mphy_enabled = s32n79_calib_mphy_enabled,
+	.calib_mphy_enabled_count = ARRAY_SIZE(s32n79_calib_mphy_enabled),
+};
+
+static const struct of_device_id ufs_s32n7_match[] = {
+	{
+		.compatible = "nxp,s32n79-ufshc",
+		.data = &s32n79_soc_data,
+	},
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, ufs_s32n7_match);
+
+static int ufs_s32n7_probe(struct platform_device *pdev)
+{
+	const struct s32n7_soc_data *soc_data;
+
+	soc_data = device_get_match_data(&pdev->dev);
+	if (!soc_data)
+		return -ENODEV;
+
+	return ufshcd_pltfrm_init(pdev, &soc_data->vops,
+				  UFSHCD_PLTFRM_FIXED_RATE_CLKS);
+}
+
+static const struct dev_pm_ops ufs_s32n7_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(ufshcd_system_suspend, ufshcd_system_resume)
+	RUNTIME_PM_OPS(ufshcd_runtime_suspend, ufshcd_runtime_resume, NULL)
+	.prepare	= pm_sleep_ptr(ufshcd_suspend_prepare),
+	.complete	= pm_sleep_ptr(ufshcd_resume_complete),
+};
+
+static struct platform_driver ufs_s32n7_driver = {
+	.probe = ufs_s32n7_probe,
+	.remove = ufshcd_pltfrm_remove,
+	.driver	= {
+		.name	= "ufs-s32n7",
+		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
+		.of_match_table	= ufs_s32n7_match,
+	},
+};
+
+module_platform_driver(ufs_s32n7_driver);
+
+MODULE_AUTHOR("Larisa Grigore <larisa.grigore@oss.nxp.com>");
+MODULE_DESCRIPTION("NXP S32N7 UFS Host Controller platform driver");
+MODULE_LICENSE("Dual BSD/GPL");
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index a76009b42088..214f7a67bf88 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -13,6 +13,8 @@
 #include <ufs/ufshcd.h>
 
 /* RMMI Attributes */
+#define RXSQCONTROL		0x8009
+#define RXRHOLDCTRLOPT		0x8013
 #define CBC10DIRECTCONF2	0x810E
 #define CBRATESEL		0x8114
 #define CBCREGADDRLSB		0x8116
@@ -26,8 +28,18 @@
 #define CBREFCLKCTRL2		0x8132
 
 #define CBREFREFCLK_GATE_OVR_EN		BIT(7)
+#define CBREFCLK_EN_UNIPRO_OVR_EN	BIT(3)
+#define CBREFCLK_EN_APP_OVR_EN		BIT(1)
+
+/* CBRATESEL: 0 - rate A, 1 - rate B. */
+#define CB_RATE_A		0x0
+#define CB_RATE_B		0x1
 
 /* M-PHY registers */
+#define RX_DAC_CTRL(n)		(0x10AF + ((n) * 0x100))
+#define RX_DAC_CTRL_OVRD(n)	(0x10B0 + ((n) * 0x100))
+#define RX_DAC_CTRL_SEL(n)	(0x10B1 + ((n) * 0x100))
+#define RX_DAC_CTRL_EN(n)	(0x10B8 + ((n) * 0x100))
 #define RX_OVRD_IN_1(n)		(0x3006 + ((n) * 0x100))
 #define RX_PCS_OUT(n)		(0x300F + ((n) * 0x100))
 #define FAST_FLAGS(n)		(0x401C + ((n) * 0x100))
diff --git a/drivers/ufs/host/ufshci-dwc.h b/drivers/ufs/host/ufshci-dwc.h
index 6c290e272106..a62fa56355e9 100644
--- a/drivers/ufs/host/ufshci-dwc.h
+++ b/drivers/ufs/host/ufshci-dwc.h
@@ -12,9 +12,17 @@
 
 /* DWC HC UFSHCI specific Registers */
 enum dwc_specific_registers {
+	DWC_UFS_REG_BUSTHRTL	= 0xC0,
 	DWC_UFS_REG_HCLKDIV	= 0xFC,
 };
 
+/* Clock Gating Enable: core generates the ufs_idle_ind signal. */
+#define DWC_UFS_BUSTHRTL_CGE		BIT(12)
+/* Low-Power Power Gating Enable. */
+#define DWC_UFS_BUSTHRTL_LP_PGE		BIT(16)
+/* Low Power - AH8 Power Gating Enable. */
+#define DWC_UFS_BUSTHRTL_LP_AH8_PGE	BIT(17)
+
 /* Clock Divider Values: Hex equivalent of frequency in MHz */
 enum clk_div_values {
 	DWC_UFS_REG_HCLKDIV_DIV_62_5	= 0x3e,

-- 
2.43.0

