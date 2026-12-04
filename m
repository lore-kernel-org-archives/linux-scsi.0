Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373370;
	b=5JFDdkMROZeBIagKVmI5dJNMKibxlJ8UV7IFtu6//QDhgl2tzigvunDK668GrpTiGv/b
	 ipiWe7oLkLre0/4MlOpKXJa3PYcrVNSrhLyaz/jvopiRNHA32Y6piAyVRIdIjyQDb2ee0
	 BNSNOVLiHgrbmPGALn03WeZHJ+UNHlMosQrBzv6YH9pLrVE7SadqoZrXtMY3EjNITu6D5
	 pB2ssDdum4kF6HDDzanfgb4HUD2dSySynKqWShah3rkKUk7w8nJwXr35/l2F2aI6mTuSO
	 1jy6XTRftue1v5KEICqc3w5aHyPzrGEBW7D7lDaeceoclowW9dOxNwAvDDaCrwkIecA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373370;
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
	bh=ApA8pq811NsTV6qyMHdsWvUCB2dDISjHzr1gWZkuBnU=;
	b=4VrLoyzgVPeqOzGvoW5kol2u863UvsHOKbylbI0lCHCAXy0LoTW1/Dok3fCcIwYg1CfZ
	 qZbFAiae9Zsv1NWNu4JsGl0XE1pESx1qo7uHXl3LG4AzmBkmMKh9jmL7gqZi0sAlrOePD
	 CgD/nC51JMf0YPjLZuG8bMUwGSeeImd2xXDLjiwiJzActxL9Dm44+D17jlK/MCip0+JG6
	 cq+hmPPdZQwKGvaqY5+4npwrA6n+Yn80i9v/oHXrFALLl0qTtWX/jJI3PLFDqoJTqm1G0
	 o6exMa5XVuEMLEuuHSMHwoeRoPUMUDBOu92PbyIQDmLgHMwjrcppZnk/rt8p6s58Ejg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NCHOlqPw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.2
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011002.outbound.protection.outlook.com [40.107.130.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ED560A260F;
	Fri,  4 Dec 2026 08:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69ED560A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NCHOlqPw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kSDJfCEc7kJzZx/vvbQagrtDlVzH+kIH353KLoxRreYi12CP5H2K2OJMRLhev+/hUzvyEqu1/sqW63kmUnYEgBevCqLBKRBu7LYX7PqEI4cROELsYDkPWVF8ek4sbTnIOD0HWeqwiWu7DCB+wW6nGkjj2xHd09P/VAvFGoFQcIOcVOVXIEUZE07CBfeq72F7iAdj9w0wLpBxxR2ARa26ELFQ177NMiNWuops8nDqUsTKzdxpcfAgOQSyt2y5Qda6gY9GoHmdDu52G1QgVGarremjYtwyMWrPW9iFQneBtxzbndl1ROgl5Bt2VLJSQCGqXDhesG3/FGaJo6rigtvRPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ApA8pq811NsTV6qyMHdsWvUCB2dDISjHzr1gWZkuBnU=;
 b=nikFgsZJ9Fs9Ev/vblMDO9+ee6UXpMfLUY5Jh+TARelw+u9+bHjxUXxMgIFE9GKlCzQSVnDHiOnZUXVMNtlbg9qxVUOWfCw3ykl3UpsBPTYfvYJxE8BzjQDGmRMNb1PmBUNQ2CNd5CKi6Mp555RkV5v9ick3wwVsRwsY1VXHC4TqimhR9sJGzLe4CVT7b/hGgsPWtPn0bLQxQmfzOT2VZpyS3aa1zeQufA0rCqUukyB23q7h/++cSNMFNDOh/JfIfxENSY4wCp6y08PrpfdOQYItqbYrA+v7uXSgtrLYFKXRFeY7ny2j7tqIinlD8yybWT6I/utp4B52b93OlVr1Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ApA8pq811NsTV6qyMHdsWvUCB2dDISjHzr1gWZkuBnU=;
 b=NCHOlqPwdqSnDLvPuRL/LuPy1bvluDyAkuiZ/61JMCs4oSbJGe0DNtI/xGfRrOSXkGbCmEbgBm0GB2e8WMZVJQTKEHDwnReF8OMCugE1a4Jt19sGBqR43J9wsaDJti0s6giM+VcgKmodCqDmcne0L6ElIWX2pEbNs1FvCG9X/E42MBjQ7zD7K7t/XBZmgCaaWdGl+pGHI5+nhoornh3W0jNGoQTJELpDfify6SdOXxl0jv1mytD/NlXT27a4MBBhvH4piWrHIaYM99u71FUW9fOXB35MWg51nXMnaN0adYPlZaoBrIp95Q4G9sr1nF+6KB43ehw81tjbZ1nMgbyWCQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by AMDPR04MB11582.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:35:55 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:55 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:15 +0100
Subject: [PATCH v12 06/14] ufs: dwc: Move Versal2 M-PHY CREG access helpers
 into ufshcd-dwc
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-6-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373341; l=10425;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=9RAKmLFhADjt+6uzQJ+UzFSzjkAffJGQInKNZDFX7po=;
 b=vTpMbxnnSiR9ZHLkinbyHZIbb08y3LOWtm1/ulWLynguKpCzCfRUGElAOjBl6AS5s/BXPg6mX
 wYfMO+rJ4RWCL6tZ409EW04NoLDX1cNbSHW2x9h+KpUVK1etHF2s0dI
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0042.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::12) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|AMDPR04MB11582:EE_
X-MS-PublicTrafficType: Email
client-request-id: c8ec6926-0dab-481b-9899-78ec96aea4fe
request-id: 6a85d2d4-5e26-4d4f-c070-08df51e19d2f
X-MS-Office365-Filtering-Correlation-Id: 6a85d2d4-5e26-4d4f-c070-08df51e19d2f
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|23010399003|1800799024|376014|7416014|366016|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261026140227099003|921020|261026121527099003|10067099003|261009223027099003|261102123227099003|261102130727099003|56012099006|11063799006|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
 Z05+rDcRqnGZ3gEjfu88drVcvS2bedV8f3Jb8oF6bmqwEwj5x78QYj2ocpXErIif/54R8MwHzbQR4kYUBTrh8Fx30wqFQSKPggZUAUcGDtjpI0O2nyy+JYyi6PZNzUwrWDhIc9OOXtKn7d+2vH0w/UGOsq3SUuxOmfbOfEZakSd04f6q4i9oALFaIhSoCgUNV4t85MrgisRpds6cJ1lYNbf95A0Sqdeq3x35rTlBYrmMmmZf7DYawS3bi4IAvRVvfZr1+GmmGph3+B4wyAb9LbivJ2NLX7hAtU4PYko9E2ItvIWrijslyjCQuYK1cRANJoLrDzwJGfORQzrfZxm/2oQ1AEeM8/tSgo4m9hAkn4z1dVyOIPGIrDtuAhA1yw4PzKPJONizxOvDUkf1eqWYdj6vcRe8ogyVmUOVS/fpbuhzm0Z++r5GUY85eSaX/EXo0yav/j38Fh0MDAe3t7NcywBo9gLLmOY7bcMhzT5NkR022NO2ymYmVLuz4F1LR0t/L/EvH2uCmfJzxrdxARJT0bvrbi+ZpsqsUze66Hr7Wdt/xo3LtBcljoO+A162tFQRv3Gm73jU8VXQKSL11ir1mnu7c3B8mPks6jID2R1MU28DRzUWABsTSg/5akR17Pc9PiXJo4/zN02uiTMGHDKoT/rr6FvEtYObMkdtNMKAkHRlAIeIMtNjhM2BODbL/8gJX7/EhJk0Vl4cfpCRp7C8zg==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(376014)(7416014)(366016)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261026140227099003)(921020)(261026121527099003)(10067099003)(261009223027099003)(261102123227099003)(261102130727099003)(56012099006)(11063799006)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?eXRGU3BCazNvTUV4T1o1T2hscXk2VHFzQ0hFK1lkYjB4cnhlRWs2cnU4K1lR?=
 =?utf-8?B?cGVJanlyLzhVVVprSTNFZkprLy9kdGUvUXlhVi9UWUlsQWdkWWJPam1zRmQ4?=
 =?utf-8?B?b1VuMUY4ZUNlTWtTb2ZsbDV5YnhDdytKOVk1NXpwRTZNNUw5UmJ1SkphUDRs?=
 =?utf-8?B?bzV5NEJFaVpEYTVhcXlFVUpmTk1Ec0czeXByVXg3MDdQWUpxL0xMcmtVaXBH?=
 =?utf-8?B?RHdwQ252aGQzeFZTVUVrZldSL05lOEd5M01CVCtsZnh5aG1hdWt4RlU4bG5R?=
 =?utf-8?B?Z2ZTRG5CMTlmazJVOWtVRTB3TjRqRTFqMHhnT3kxVkNxc0NYUmRhYWdaeVhj?=
 =?utf-8?B?NE42TFBLemxlUTRzYlhkK1ZEekluQkVIN1BaZXprNm5KcmhwakhEU3BPMDA3?=
 =?utf-8?B?VTIvSGVQMHdIeFlJYjA5NXFZbGdxZkNTRkMrT1ZxbDBrdnV6cDRKTUFhWmtC?=
 =?utf-8?B?TDI3cWFZOTdONDlYRy9hQjJva1ptY1pQV1h0NDhLcW9LQzRsSzFGejdDVzg0?=
 =?utf-8?B?TldmWGpUb0lGZ2Z3U1Ird3hPZXh5Sm1iZjBzYlR2QVA5MzR4cFJ6SUdvaFdQ?=
 =?utf-8?B?bnNnYmRzRzdxbDNLQW5WbGpSVk1adFc1U2IzR1A4R3M3WEJ6TFllNVZpanJL?=
 =?utf-8?B?RGkzdEJEZURzNm9WRFJIeGJoSUN0RFIyMmROZzNSRlhCUlBFbENDbFB4VFZ1?=
 =?utf-8?B?QXhGZGF4YllnYzZrQkRXc2wrNzZDbGtOQ0hobm9PZGFXZ0ZnU2hwdytDV2Rq?=
 =?utf-8?B?QlVNMWhIMHN4VHRoM2h0NTE1RkExNjJLYUwwby8yejlsd2g1VFVML1ppeS90?=
 =?utf-8?B?M1ROZ3ppSGFLNEUvbzBuaWJnRFlTU2toWG83TFBEU0ZtYUh5Tmw5Z2FxTk9K?=
 =?utf-8?B?UEJrTHgxZWUxamdQT21XM255UE9CaUg1a09Bb3BJbmpUM0R6OUJkaGY3Vnpk?=
 =?utf-8?B?clZWOXY2V29tQmZFYVVmY25uZjYvK2N0MnFLV3ZhNjd2REdYbHZqZnJxVDlj?=
 =?utf-8?B?N3NPeFo3UlRPL3crTXEyMnlnTVQ1TG5TOVFlVzlLSjAwTlZoVGhzZ0cwT2VY?=
 =?utf-8?B?Ymc0dFliWEdNRHd1VEJMdkV4ZW05SzdpRDBIUG03UTJBV0lSclBFZkhWNnhS?=
 =?utf-8?B?MDZNYTlYOHJoT2Y2NEtBVWRkbi9nUFl3S0pTWXJZSkFGOHVieWxDYXVXWkNx?=
 =?utf-8?B?cmFxQlMzdEs5eitvZEpGdkxES1FVd2F6c05sNkM1SnFORGgwaThKWGxwcmtC?=
 =?utf-8?B?QzBRVmNrN1NuejNUTW9ZUCs1SXZMdDEzV0lqUmNrMFFCeUpIUWk4elNseXFq?=
 =?utf-8?B?dEVQaEhHRTdFRVJKV1dML0ZFSHNMdUNOSTZ4L0RHRExJYWJWNUFxL0hzdUxJ?=
 =?utf-8?B?YnlqcnM5K2lVajYzRUo1Q0JRenR4M21BZFpKdGJpR1FiNHpqTmIzekJKMUdQ?=
 =?utf-8?B?dzQwRm4wVlRESDhqQ0pTek5halYzYjRiT0IxbzJOZU8xUWpKTC81ZWdTc24x?=
 =?utf-8?B?YWF5bGMrc05hWnpaYmd1bVhxclRqdGVJMmsxU1lXc2Q0TlNGOWRUUWZoWWxQ?=
 =?utf-8?B?SmFlcFNjb2JpazV6VEVWZ2U2WEtRSmtkamFOVXBYN1U5RlgzQ0ROYjRsaEds?=
 =?utf-8?B?REFVMlk0MkVyNlhGVGdWeUVZT2UvV3N4OUJZWlBFdGJqcEsyZG9MU2RZa2lx?=
 =?utf-8?B?WE5WMFI5Snpkb1VzWXJwTFhXOEhwRXpxaXJ2Mk5GY3cvcWE4bmVOOXlHSjdF?=
 =?utf-8?B?U3IwaW5wOUhlakRJbUVhcU05SVhWVVVBd2VkTi9mTWhMdVJPNi8zc29mVXpB?=
 =?utf-8?B?V1ZLVS9EZUdGSDNhZVZwdHlIbitleC8xdHE0LzNFZ0lYQThRYkczYzBmMTN0?=
 =?utf-8?B?Qjk5d0NtYjFvREVBeWJicEMzRmpzNmRrbDkxQk9PbkFBTnUvdXBCdlZRUmJW?=
 =?utf-8?B?a1loNEpVT1VHY2Q0K2hoM2kwcWNHdVdPaUFRd2ZtWHdUTDJnaUJjS1dCVWJu?=
 =?utf-8?B?VTl4S25LTGMxdGUyV2tlK0RhbjVuZGhURUdKbG5pWGlvZnMyM2tiUFhYaGZu?=
 =?utf-8?B?N0pjSXMyTkZkSFY0RjBOZDZBZmcxMjIyb0xZL0x3bnhVWmpoWUxMLzJoTGVQ?=
 =?utf-8?B?RjFYakVhUzlBVWZOK2diSFRKbFJNM1RWanZwdmFzcVM2SThwcWVmQ2RoL3FU?=
 =?utf-8?B?ZXJ5SVZLL1lQWS9WeEdCbWlGYmIxcFFPbzBoZngxcm82SEtOOVdYa3JMVFVa?=
 =?utf-8?B?bkxsOVlSR280TVZjei9CN1JzZm01RGlPbVBuVk9Oa29IaTE4L3hzOE56TW1S?=
 =?utf-8?B?VzlWeGpWRWUzL096VnhyQWlrUzl2OGJVbUlPN3hIZ3NocjV5WlRuZWdtSkFy?=
 =?utf-8?Q?qUbFMidvk+YmIPS8=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a85d2d4-5e26-4d4f-c070-08df51e19d2f
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:55.7574
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1uRiC7TDHoyOZQMR+AGu2ryiOM075LGQYl4+i/ZXyZXvvapjE6fiSv2DRAmesQNHlcLRlwaIm4g5jVr0D9c9JA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB11582

The AMD Versal Gen 2 UFS platform driver carries local helpers to access
M-PHY control registers through the UniPro CREG interface.

Move these helpers into the common Synopsys DWC layer as
ufshcd_dwc_phy_reg_read() and ufshcd_dwc_phy_reg_write(). This avoids code
duplication in DWC-based glue drivers and provides a single implementation
for future reuse.

Drop the static storage class from phy_write_attrs[] and phy_read_attrs[].
In the Versal2 driver these were static arrays whose mib_val fields were
modified on every call, so two concurrent callers (e.g. two host
instances) could overwrite each other's address/value. Building the
arrays on the stack with the values filled in at initialization removes
this shared mutable state.

Update the AMD Versal2 glue driver to use the new ufshcd-dwc helpers.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/ufs/host/ufs-amd-versal2.c | 85 ++++++++------------------------------
 drivers/ufs/host/ufshcd-dwc.c      | 69 +++++++++++++++++++++++++++++++
 drivers/ufs/host/ufshcd-dwc.h      |  2 +
 3 files changed, 88 insertions(+), 68 deletions(-)

diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index 45403c2a9b05..4d6e08ac6ced 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -43,57 +43,6 @@ struct ufs_versal2_host {
 	u8 ctlecompval1;
 };
 
-static int ufs_versal2_phy_reg_write(struct ufs_hba *hba, u32 addr, u32 val)
-{
-	static struct ufshcd_dme_attr_val phy_write_attrs[] = {
-		{ UIC_ARG_MIB(CBCREGADDRLSB), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(CBCREGADDRMSB), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(CBCREGWRLSB), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(CBCREGWRMSB), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(CBCREGRDWRSEL), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(VS_MPHYCFGUPDT), 1, DME_LOCAL }
-	};
-
-	phy_write_attrs[0].mib_val = (u8)addr;
-	phy_write_attrs[1].mib_val = (u8)(addr >> 8);
-	phy_write_attrs[2].mib_val = (u8)val;
-	phy_write_attrs[3].mib_val = (u8)(val >> 8);
-
-	return ufshcd_dwc_dme_set_attrs(hba, phy_write_attrs, ARRAY_SIZE(phy_write_attrs));
-}
-
-static int ufs_versal2_phy_reg_read(struct ufs_hba *hba, u32 addr, u32 *val)
-{
-	u32 mib_val;
-	int ret;
-	static struct ufshcd_dme_attr_val phy_read_attrs[] = {
-		{ UIC_ARG_MIB(CBCREGADDRLSB), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(CBCREGADDRMSB), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(CBCREGRDWRSEL), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(VS_MPHYCFGUPDT), 1, DME_LOCAL }
-	};
-
-	phy_read_attrs[0].mib_val = (u8)addr;
-	phy_read_attrs[1].mib_val = (u8)(addr >> 8);
-
-	ret = ufshcd_dwc_dme_set_attrs(hba, phy_read_attrs, ARRAY_SIZE(phy_read_attrs));
-	if (ret)
-		return ret;
-
-	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(CBCREGRDLSB), &mib_val);
-	if (ret)
-		return ret;
-
-	*val = mib_val;
-	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(CBCREGRDMSB), &mib_val);
-	if (ret)
-		return ret;
-
-	*val |= (mib_val << 8);
-
-	return 0;
-}
-
 static int ufs_versal2_enable_phy(struct ufs_hba *hba)
 {
 	u32 offset, reg;
@@ -162,64 +111,64 @@ static int ufs_versal2_setup_phy(struct ufs_hba *hba)
 	u32 reg;
 
 	/* Bypass RX-AFE offset calibrations (ATT/CTLE) */
-	ret = ufs_versal2_phy_reg_read(hba, FAST_FLAGS(0), &reg);
+	ret = ufshcd_dwc_phy_reg_read(hba, FAST_FLAGS(0), &reg);
 	if (ret)
 		return ret;
 
 	reg |= MPHY_FAST_RX_AFE_CAL;
-	ret = ufs_versal2_phy_reg_write(hba, FAST_FLAGS(0), reg);
+	ret = ufshcd_dwc_phy_reg_write(hba, FAST_FLAGS(0), reg);
 	if (ret)
 		return ret;
 
-	ret = ufs_versal2_phy_reg_read(hba, FAST_FLAGS(1), &reg);
+	ret = ufshcd_dwc_phy_reg_read(hba, FAST_FLAGS(1), &reg);
 	if (ret)
 		return ret;
 
 	reg |= MPHY_FAST_RX_AFE_CAL;
-	ret = ufs_versal2_phy_reg_write(hba, FAST_FLAGS(1), reg);
+	ret = ufshcd_dwc_phy_reg_write(hba, FAST_FLAGS(1), reg);
 	if (ret)
 		return ret;
 
 	/* Program ATT and CTLE compensation values */
 	if (host->attcompval0) {
-		ret = ufs_versal2_phy_reg_write(hba, RX_AFE_ATT_IDAC(0), host->attcompval0);
+		ret = ufshcd_dwc_phy_reg_write(hba, RX_AFE_ATT_IDAC(0), host->attcompval0);
 		if (ret)
 			return ret;
 	}
 
 	if (host->attcompval1) {
-		ret = ufs_versal2_phy_reg_write(hba, RX_AFE_ATT_IDAC(1), host->attcompval1);
+		ret = ufshcd_dwc_phy_reg_write(hba, RX_AFE_ATT_IDAC(1), host->attcompval1);
 		if (ret)
 			return ret;
 	}
 
 	if (host->ctlecompval0) {
-		ret = ufs_versal2_phy_reg_write(hba, RX_AFE_CTLE_IDAC(0), host->ctlecompval0);
+		ret = ufshcd_dwc_phy_reg_write(hba, RX_AFE_CTLE_IDAC(0), host->ctlecompval0);
 		if (ret)
 			return ret;
 	}
 
 	if (host->ctlecompval1) {
-		ret = ufs_versal2_phy_reg_write(hba, RX_AFE_CTLE_IDAC(1), host->ctlecompval1);
+		ret = ufshcd_dwc_phy_reg_write(hba, RX_AFE_CTLE_IDAC(1), host->ctlecompval1);
 		if (ret)
 			return ret;
 	}
 
-	ret = ufs_versal2_phy_reg_read(hba, FW_CALIB_CCFG(0), &reg);
+	ret = ufshcd_dwc_phy_reg_read(hba, FW_CALIB_CCFG(0), &reg);
 	if (ret)
 		return ret;
 
 	reg |= MPHY_FW_CALIB_CFG_VAL;
-	ret = ufs_versal2_phy_reg_write(hba, FW_CALIB_CCFG(0), reg);
+	ret = ufshcd_dwc_phy_reg_write(hba, FW_CALIB_CCFG(0), reg);
 	if (ret)
 		return ret;
 
-	ret = ufs_versal2_phy_reg_read(hba, FW_CALIB_CCFG(1), &reg);
+	ret = ufshcd_dwc_phy_reg_read(hba, FW_CALIB_CCFG(1), &reg);
 	if (ret)
 		return ret;
 
 	reg |= MPHY_FW_CALIB_CFG_VAL;
-	return ufs_versal2_phy_reg_write(hba, FW_CALIB_CCFG(1), reg);
+	return ufshcd_dwc_phy_reg_write(hba, FW_CALIB_CCFG(1), reg);
 }
 
 static int ufs_versal2_phy_init(struct ufs_hba *hba)
@@ -384,7 +333,7 @@ static int ufs_versal2_phy_ratesel(struct ufs_hba *hba, u32 activelanes, u32 rx_
 
 	for (lane = 0; lane < activelanes; lane++) {
 		time_left = TIMEOUT_MICROSEC;
-		ret = ufs_versal2_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
+		ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
 		if (ret)
 			return ret;
 
@@ -394,12 +343,12 @@ static int ufs_versal2_phy_ratesel(struct ufs_hba *hba, u32 activelanes, u32 rx_
 		else
 			reg &= ~MPHY_RX_OVRD_VAL;
 
-		ret = ufs_versal2_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
+		ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
 		if (ret)
 			return ret;
 
 		do {
-			ret = ufs_versal2_phy_reg_read(hba, RX_PCS_OUT(lane), &reg);
+			ret = ufshcd_dwc_phy_reg_read(hba, RX_PCS_OUT(lane), &reg);
 			if (ret)
 				return ret;
 
@@ -461,12 +410,12 @@ static int ufs_versal2_pwr_change_notify(struct ufs_hba *hba, enum ufs_notify_ch
 
 		/* Remove rx_req override */
 		for (lane = 0; lane < dev_req_params->lane_tx; lane++) {
-			ret = ufs_versal2_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
+			ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
 			if (ret)
 				return ret;
 
 			reg &= ~MPHY_RX_OVRD_EN;
-			ret = ufs_versal2_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
+			ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
 			if (ret)
 				return ret;
 		}
diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index 71433b4d04aa..37876e863672 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -144,6 +144,75 @@ int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 }
 EXPORT_SYMBOL(ufshcd_dwc_link_startup_notify);
 
+/**
+ * ufshcd_dwc_phy_reg_write() - Write a DWC M-PHY CREG register
+ * @hba: private structure pointer
+ * @addr: M-PHY CREG register address
+ * @val: value to write
+ *
+ * Write a 16-bit M-PHY CREG register through the Synopsys DesignWare
+ * UniPro indirect register access interface.
+ *
+ * Return: 0 on success, non-zero value on failure.
+ */
+int ufshcd_dwc_phy_reg_write(struct ufs_hba *hba, u32 addr, u32 val)
+{
+	const struct ufshcd_dme_attr_val phy_write_attrs[] = {
+		{ UIC_ARG_MIB(CBCREGADDRLSB), (u8)addr,        DME_LOCAL },
+		{ UIC_ARG_MIB(CBCREGADDRMSB), (u8)(addr >> 8), DME_LOCAL },
+		{ UIC_ARG_MIB(CBCREGWRLSB),   (u8)val,         DME_LOCAL },
+		{ UIC_ARG_MIB(CBCREGWRMSB),   (u8)(val >> 8),  DME_LOCAL },
+		{ UIC_ARG_MIB(CBCREGRDWRSEL), 1,               DME_LOCAL },
+		{ UIC_ARG_MIB(VS_MPHYCFGUPDT), 1,              DME_LOCAL }
+	};
+
+	return ufshcd_dwc_dme_set_attrs(hba, phy_write_attrs,
+					ARRAY_SIZE(phy_write_attrs));
+}
+EXPORT_SYMBOL(ufshcd_dwc_phy_reg_write);
+
+/**
+ * ufshcd_dwc_phy_reg_read() - Read a DWC M-PHY CREG register
+ * @hba: private structure pointer
+ * @addr: M-PHY CREG register address
+ * @val: pointer where the read value is stored
+ *
+ * Read a 16-bit M-PHY CREG register through the Synopsys DesignWare
+ * UniPro indirect register access interface.
+ *
+ * Return: 0 on success, non-zero value on failure.
+ */
+int ufshcd_dwc_phy_reg_read(struct ufs_hba *hba, u32 addr, u32 *val)
+{
+	const struct ufshcd_dme_attr_val phy_read_attrs[] = {
+		{ UIC_ARG_MIB(CBCREGADDRLSB), (u8)addr,        DME_LOCAL },
+		{ UIC_ARG_MIB(CBCREGADDRMSB), (u8)(addr >> 8), DME_LOCAL },
+		{ UIC_ARG_MIB(CBCREGRDWRSEL), 0,               DME_LOCAL },
+		{ UIC_ARG_MIB(VS_MPHYCFGUPDT), 1,              DME_LOCAL }
+	};
+	u32 mib_val;
+	int ret;
+
+	ret = ufshcd_dwc_dme_set_attrs(hba, phy_read_attrs,
+				       ARRAY_SIZE(phy_read_attrs));
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(CBCREGRDLSB), &mib_val);
+	if (ret)
+		return ret;
+
+	*val = mib_val;
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(CBCREGRDMSB), &mib_val);
+	if (ret)
+		return ret;
+
+	*val |= (mib_val << 8);
+
+	return 0;
+}
+EXPORT_SYMBOL(ufshcd_dwc_phy_reg_read);
+
 MODULE_AUTHOR("Joao Pinto <Joao.Pinto@synopsys.com>");
 MODULE_DESCRIPTION("UFS Host driver for Synopsys Designware Core");
 MODULE_LICENSE("Dual BSD/GPL");
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 0406f2bb576b..d8673cd54d4c 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -45,4 +45,6 @@ int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 					enum ufs_notify_change_status status);
 int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,
 				const struct ufshcd_dme_attr_val *v, int n);
+int ufshcd_dwc_phy_reg_write(struct ufs_hba *hba, u32 addr, u32 val);
+int ufshcd_dwc_phy_reg_read(struct ufs_hba *hba, u32 addr, u32 *val);
 #endif /* End of Header */

-- 
2.43.0

