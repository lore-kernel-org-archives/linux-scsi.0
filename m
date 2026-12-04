Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373355;
	b=x3tVkgsEc+mPsssxZkc6i+dsY7EqAJIe2gcc0Vx/iz+a4tz/sgTU8eZ7ZtcrMePWxIr+
	 E2fE4K4lb2B3iTRFyYMpIoPwvxVjmnJINf5kIvJsB1RRXsfHi44eNkMVf4h2tKZk/eMiS
	 WXGzrLCINTIR8u9ngU0JPdJlZcLsix/mhBv+hZAbtJE0sB1cbKmjQi9SuwcFsLZ7eK2rw
	 68MsnmxxrT/JmWvxpjlq0Zi/089tQHoBZCZvsRCBq9yorsYFJhggNJjUQz1fqnuTBBWij
	 ACbuMuMRBr4zYlh3GFb0QZDiToAJEzpFVGH4PqgMw/bWj88RQyVNlEQaS8jGBF4D4qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373355;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=VJslnNp+BOoMYAijsNJeHy5+ApOq2KEMmhVOa5mlZf8=;
	b=hBMba0p6xx7sKZZq137SknREYMSxoBZ7xUDkefIknqkgstiR83x0hfNiug/KteFxUYDz
	 5xWbcq0lZvhDnRQfnoYB/+4H4MqgoaaxTvICZedP1CurN2V3jnKnTQt2d0W4Thju97ult
	 iI8yxfTupcbL7ZrRrhe7Y0CuKuTT2zVfGtJRhYeKsLuSdMYBtzOYbmo5uAMh8cZ7Lrenv
	 hOKmhc3LZy6ebEB4NBXgW3dOzSu3Ks3pcssT4WUkdGafN7ccODhPzEkfJwqClXe14UGrH
	 17SqBEyNhQoHH+1oR/pUQ791QUPX4JAuHGOem8PEvfgQiwRd5xvEo5TZLGAkxK8c2Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=our7zqse;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.54
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013054.outbound.protection.outlook.com [40.107.159.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AA1606A68C;
	Fri,  4 Dec 2026 08:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19AA1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=our7zqse
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y+rqwW7e9rqasQVBr7ff2ggaFwPAO4qaef3HwZB4kEqM+U9J53Ju/deXX0UfYA+lhB+MVC17mMnKbP0kbIzP2y5P0nj9k5phJNeQPw5eQtqZL6EpNih5qzLjQ5w7leyTAi1HuM9ciDFaU5V8VByrxJcEBii6QmUozyO0Kzq+KZ2ozTAOis292ogsVbHE/2osT618DooQ0tq84ZOK1n50QRcabqD9u0DXNIM/NE5iVOtqGqeOidvufDYCyHkgc3BOA/HUnIErj6I7l+7tA/Q12ajDWIu5m5g9uUoVevUItdObbtOjiyHvtUisMYmht8bf/WCPsNzjtnFfiMrxvXNVHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VJslnNp+BOoMYAijsNJeHy5+ApOq2KEMmhVOa5mlZf8=;
 b=wpMpRom0SnbvMwlm2aEQZyrBU/HA7SV7fFkYQ+sA9cXxDAsBzC6bTD0iy4GSqH9dm7eOFdfOUJlcl4ltjCutrT4epakDjsTFXxjotxGE4AsEqcmi7ltNEB7JAVUvqTGX6obfvHypSzFHY48jbxV9MVvdHyeXzqnh11cTJmoPdInnAfUmklQCVp9Zwh7igVcTYfyEif9RLQkFcF+IS6YdCwr6fHa+k5dGTzQeRO9PL3SW1uCM0Osrca5g2kVpK6bNeCUbXeof9wBabmZXavms/AyyTinf6boaOHjdHd2aaDgqtr4YLr3a4gxWIsQJ285JWvOvvCIeSJWfT+THjIg2EQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VJslnNp+BOoMYAijsNJeHy5+ApOq2KEMmhVOa5mlZf8=;
 b=our7zqseGrPQ6G4Zn9dvArByS6yv8TPsq8LGonY0CWJax7m87rsdeb8Pd42Kkvu8FZrTOODXMitsxsQwRnsXprMplvqawkvIcKRDHsbAzpXj4zK8HCujW2OmikJNAPbe7W9cD0ZJybZJu7gKEiZkUk5GsJj7IOBc3Ha5vFzT6xzY3YodMk2bmM4SnfeauU6KXo2DCUT3pMg1Be6/SflWoWsoMr+4IsY6pyeCu2xAH1f0ZPOwRMocvOPsig+zmlRR3C/eQvuRTRp9NngZ4u+70jHZ93drGlei9vTqwO6Taof2R3HBTkysX3kpViokliw1vpav3saPnV5AihgsTWQRzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by DU0PR04MB9670.eurprd04.prod.outlook.com
 (2603:10a6:10:31e::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:35:50 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:50 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:12 +0100
Subject: [PATCH v12 03/14] ufs: unipro: Move Tx/Rx FSM state definitions to
 unipro.h
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-3-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373340; l=6648;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=trkoKEdgDJvEOwdUNPcivOaHNBCVHWr9HRiB/HK5M28=;
 b=QQTnZOFjhTsEklxxUd56tQyq9LHn9/MUyC1u+4SPZ1Jr6Kb8Xn4VUK4KmWFdYkWt5SCrdSQys
 pisx/xUQqH/CiJ83/cFC5z/SYQOvk73SBUuXke8MGpgL4o8EnljrARr
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0043.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::17) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|DU0PR04MB9670:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e5d2cb9-6f60-4194-22c1-08df51e19a1a
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|7416014|18002099003|22082099003|921020|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 h7k7XYL/7qi5+GkJxKKPyOHumA3KjnFyVkb8U+R/1a1T+ezowdY6pneovJPwR8Ou7xh5LLy3OunbnphNVECejfi74nxqcFHgqCzUMPv3+hRaJDncc4tR8WMEYw6o+HsWPtFpuWe8K4n8cRofyDWE8MjCGp+Hvz2Qf+6RG8EwbxK+ma1B7peCer6T9T2Ei6IQNIZCcYutjyARErsuk8KT+xgcohWvvYD9dWmIXgxgpqAhl6Ibs8TmE54D2hXV3MBcXp7/dXypp0W6jba2jzgQOHlhmtGpu3gEbRHHSO2ptnOh/cICel7eYu3MLPsWUJ/uEtv/YpPgrUg4cUGreQUTTUlK93x8nJjn1Xa+2u82EeVMRftbxcSo11OWHKn3l4aGEw8w7wVJxjxNusUr7vw9GS+F6z8BiiOCIE414HDkH6k/xKgmbUwzAWXXJ8CDVJPYqtLUTw9/5jJ1zaF2liD9yrdQUWhRpPsSmq13hnEQHsfCH+f5C2KedzTJW+O+lAng8jcT/0zi+FVt1oiw+llXolMJUqp1BNerWpotIX7fT755jL3irNKVNC38pFrTYf32GTpqpNPvGE2actGbvpWXNfv4kkQZ9sxnGO+XuXRmPAPiHhkGZrr9pJmkNSjIah7FjqiS0KMfYjfwCK8uskYImWB/kArljncar8//STZjFAvuczAzJw7gIN2TsH41i2BgAIdgK0Uuj9sqXtYHpRsfzA==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2PR04MB12558.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?bGNaOHRhWk5KZjVIZk05elVWYWpPQVp6Mi9oWWlGaEpYbDZCc3NYUThkaHA4?=
 =?utf-8?B?MjVIUENYTUp4dFJTVFJTZXk4M2dUQTZpbWhZb2ZKSkZyb0lFcnRnbmcvSENt?=
 =?utf-8?B?MU1NWWtRb3ROREd0bVZSRTNYd2hpUE9RRTZxSUJjUEk1NFJwckxSUUp5emhF?=
 =?utf-8?B?YzNiU2grYWRpZkN0M0N1WGRDdlF4OWtTMW5KenpFSC9YTS9RaWJxSDRFQTBy?=
 =?utf-8?B?dmZpenBaMkhsYXYweVpnT3F2MElBK0I2QVpvam4yQU9lcWI2aFVWam8vRnpt?=
 =?utf-8?B?OXl2bUZBWjNJRkpnU0dNV2dtQWlxV1BGZmo5M0I3dVovbFpHVkNwdStjWmxX?=
 =?utf-8?B?Z3MzQjNEU3pUSXRaOGtYeVlzS1ZyM0t3YjQzWStyOUxpcmFlUUVMbFBIc3Q3?=
 =?utf-8?B?NWRxUlJuUVhUNGNJUHpTQ0ppTlNOQ28yR0dhc2ozdEtQS29pUDJwZFJqby9T?=
 =?utf-8?B?RFN1SzJFSStUeHdVSUNZbzFaY2RYcG42QUoxMzlZVzZhYy8zOXNrS1ZKVVJn?=
 =?utf-8?B?Z1Q1M211Y0hPR2Y0WXF0LzJ0Mmd3NncyaEVGYXJXWDhJTGZ0QUVWNFFYQk5l?=
 =?utf-8?B?Sk1nMzRxU1ZKWXZtUXd1WlVGWVVBVVVxTGs3Wm1DclRIWThMekVub3d6T2cw?=
 =?utf-8?B?bUJ4a2EvSFFaKzY4RlhoWTdXUDdtRjRhd09HRTVCU1l4ZVQ3RTFFUk5EMWp4?=
 =?utf-8?B?eGZBS0twdUQ0UVBFNjVsODM0THozeGRjRHNEdXJDYmVPUG55cUYvdk4rNDdO?=
 =?utf-8?B?TmlHSHJ6Uno1K0ltbWZLaDduY2wrdG5lLys4NFhLN0pwTFVyb0VOVFlJNVFB?=
 =?utf-8?B?dTIxbC9tN1ZQQm9hL0lrc1lKZjJUUnVVOGlqdWRvOVMwS0IrblZFNmRnUmpX?=
 =?utf-8?B?TnB6Y1FoOUNqQWVZM0JLOHV0NkdodThibXhGcjlMckRWRUgwV0J2WW1SV083?=
 =?utf-8?B?N05RMExDcWZUaDV6b0hhcWNhejRtUkRGbWRnR3VoVlh4c1lVWTVIbjhQZ1F6?=
 =?utf-8?B?QUxVRmRvVEdzVzEvQ0NYdTBNME1GRzRyTFNpK1V5NHgzUlMvbjZxS3hma08w?=
 =?utf-8?B?OTl1UTUzN1JsYVM2VFJKNURlWWFveUJ4dEs5cGxFc2UrNEdOWlhveGNRazFV?=
 =?utf-8?B?UjdGZk5ScEFaMWdldjVRUUowcjFtbENaaGJMaFY0Qkh1b3BCWDVqb2pVRGxo?=
 =?utf-8?B?djVOR1NsRjBoUXdoUVJsczFPb3ovU2ROQ2w3dnlCUXQyRUlsY1laQjAxcUZa?=
 =?utf-8?B?cUZrSStIeDN2R1F0N3pFdHgrWmVYUXNiYjVRTVA5djdhNTVQZDR0emtaVVFu?=
 =?utf-8?B?R0lHcW41eW1nTm12cGJ2cXpkWTFCYlV3b3ZhY3pmWEk3QW8vaHlObmR1ekxz?=
 =?utf-8?B?RkYzeGZuL0kzOXZQaVJzNHZOK1daTTA5UEJBeVE4MisrUUxjRHUweXp1M0oy?=
 =?utf-8?B?WlpER1A0VE9GTm0xZE1yTjJtUnB6NzJxNk9oRGNPbWhGaDBWWE5BOGkrSDVH?=
 =?utf-8?B?KzIwRXN6OUg4QURhc3Y1WGovS1k1M3BWVFNYQ0NFT1lod2lKTjYva0tOcnhM?=
 =?utf-8?B?UHF5L0FRTTU2c0piUkN4ZzFhZ1RZZXJvQmpLK1VBaUlWMjlHUEFNVVVZNDBW?=
 =?utf-8?B?czNRaTh4RndBaTRDbTdSbmsxNTkzeTlGaW1CUTNaVkxXbXR2Yi9jL3JnSTlq?=
 =?utf-8?B?MHUxUGlRamFXVmNRWGpSUDBGYmhDUCtwZGZTUTNBK3pqbi9xNG9EdjJwM3pl?=
 =?utf-8?B?bmtaTTA0NU1qTGRRMTcyK1JyZFpybk53MElSUWM2N1RleTErVDN6dFVSeGRa?=
 =?utf-8?B?aFYvNmVZeWExRXgxemNjOGIzcTdKQy93a2ZCem9PWVdQWE1wcTZXcW45VHdt?=
 =?utf-8?B?aHZpR0ZsaE84T3NFekhiYnQyVVpKclZqb2RsVjJ5QkZPdnZsZnRiUm5oM2Zr?=
 =?utf-8?B?ekN5L29hK2dxeDkvdTQwRUdhWWsxSE9NOWxQN0RwclZrbTQ1VzBGNTJPS1lE?=
 =?utf-8?B?MTJPUTlhKzZqSDY5aWlJSkR4OThFRHZjeCs5NW5HeDBGTXdwakRkdGNrZzl1?=
 =?utf-8?B?Zm5tM0tLcm5EdzRnSXdRS0dDMmtCL3dlZnZiY1J0Q0xTcVFhMHAwbjFxS1Nk?=
 =?utf-8?B?Y21jR2Ira0VKWkVlMURrdkJMTUd5ampVNTNtbHVuQzlscTQzUHB5Tk5hSGJB?=
 =?utf-8?B?VytOaHBQbWRKVnF4MHBpSCtDRGxSWTV0eURDbm1idDU3M09IL2htaTRkSWV0?=
 =?utf-8?B?UWoxa1NBTVdpdHdiSWtTejE5akt5QlphVGZXOU4xSFk3ekxsUWt5SXVYUnNi?=
 =?utf-8?B?WXBMaVUzTU8zZmtENTJ6eTBPWU12NitkNnFlOWdmdTVMclZFZDBaMXlaQ1ZE?=
 =?utf-8?Q?YTXFBJzBObQUkBis=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e5d2cb9-6f60-4194-22c1-08df51e19a1a
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:50.5611
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FkYUuL9jyOuJ7D4dH00RWVMiODqbYUuFQdDALPvwDmsz9/JP7g/IWCJnZ0fz9h7rrL1wjRNe2+E12r/V3WjaZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9670

Move the Tx/Rx FSM state definitions from ufshcd-dwc.h to
include/ufs/unipro.h.

These state values are UniPro/M-PHY related and are not specific to
the DesignWare UFS host controller implementation, so unipro.h is a
more appropriate location for sharing them.

As part of this move, drop the driver-private TX_FSM_HIBERN8 define in
ufs-hisi and ufs-qcom and repoint their Hibern8 checks at the shared
UFS_TX_STATE_HIBERN8 enum constant. This is a no-op change.

Since the definitions become visible to every user of the shared
header, prefix the enum constants with UFS_ (e.g. RX_STATE_HIBERN8
becomes UFS_RX_STATE_HIBERN8) to avoid polluting the global namespace,
and update the existing AMD Versal2 users accordingly.

This also prepares for using these definitions in a subsequent commit.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/ufs/host/ufs-amd-versal2.c |  8 ++++----
 drivers/ufs/host/ufs-hisi.c        |  8 ++++----
 drivers/ufs/host/ufs-hisi.h        |  1 -
 drivers/ufs/host/ufs-qcom.c        |  4 ++--
 drivers/ufs/host/ufs-qcom.h        |  1 -
 drivers/ufs/host/ufshcd-dwc.h      | 19 -------------------
 include/ufs/unipro.h               | 20 ++++++++++++++++++++
 7 files changed, 30 insertions(+), 31 deletions(-)

diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index 65cb0b5028b9..3469e49df133 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -118,8 +118,8 @@ static int ufs_versal2_enable_phy(struct ufs_hba *hba)
 			if (ret)
 				return ret;
 
-			if (reg == TX_STATE_HIBERN8 || reg == TX_STATE_SLEEP ||
-			    reg == TX_STATE_LSBURST)
+			if (reg == UFS_TX_STATE_HIBERN8 || reg == UFS_TX_STATE_SLEEP ||
+			    reg == UFS_TX_STATE_LSBURST)
 				break;
 
 			time_left--;
@@ -138,8 +138,8 @@ static int ufs_versal2_enable_phy(struct ufs_hba *hba)
 			if (ret)
 				return ret;
 
-			if (reg == RX_STATE_HIBERN8 || reg == RX_STATE_SLEEP ||
-			    reg == RX_STATE_LSBURST)
+			if (reg == UFS_RX_STATE_HIBERN8 || reg == UFS_RX_STATE_SLEEP ||
+			    reg == UFS_RX_STATE_LSBURST)
 				break;
 
 			time_left--;
diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index 73eef0e0d278..d3fd340f2dd1 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -34,8 +34,8 @@ static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
 				      &tx_fsm_val_0);
 		err |= ufshcd_dme_get(hba,
 		    UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 1), &tx_fsm_val_1);
-		if (err || (tx_fsm_val_0 == TX_FSM_HIBERN8 &&
-			tx_fsm_val_1 == TX_FSM_HIBERN8))
+		if (err || (tx_fsm_val_0 == UFS_TX_STATE_HIBERN8 &&
+			tx_fsm_val_1 == UFS_TX_STATE_HIBERN8))
 			break;
 
 		/* sleep for max. 200us */
@@ -56,8 +56,8 @@ static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
 	if (err) {
 		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
 			__func__, err);
-	} else if (tx_fsm_val_0 != TX_FSM_HIBERN8 ||
-			 tx_fsm_val_1 != TX_FSM_HIBERN8) {
+	} else if (tx_fsm_val_0 != UFS_TX_STATE_HIBERN8 ||
+			 tx_fsm_val_1 != UFS_TX_STATE_HIBERN8) {
 		err = -1;
 		dev_err(hba->dev, "%s: invalid TX_FSM_STATE, lane0 = %d, lane1 = %d\n",
 			__func__, tx_fsm_val_0, tx_fsm_val_1);
diff --git a/drivers/ufs/host/ufs-hisi.h b/drivers/ufs/host/ufs-hisi.h
index 5a90c0f4e90c..6af6a268458d 100644
--- a/drivers/ufs/host/ufs-hisi.h
+++ b/drivers/ufs/host/ufs-hisi.h
@@ -43,7 +43,6 @@
  * M-TX Configuration Attributes for Hixxxx
  */
 #define MPHY_TX_FSM_STATE	0x41
-#define TX_FSM_HIBERN8	0x1
 
 /*
  * Hixxxx UFS HC specific Registers
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 67c2a3b95e58..31ea7b294a42 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -424,7 +424,7 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
 				UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE,
 					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
 				&tx_fsm_val);
-		if (err || tx_fsm_val == TX_FSM_HIBERN8)
+		if (err || tx_fsm_val == UFS_TX_STATE_HIBERN8)
 			break;
 
 		/* sleep for max. 200us */
@@ -444,7 +444,7 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
 	if (err) {
 		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
 				__func__, err);
-	} else if (tx_fsm_val != TX_FSM_HIBERN8) {
+	} else if (tx_fsm_val != UFS_TX_STATE_HIBERN8) {
 		err = tx_fsm_val;
 		dev_err(hba->dev, "%s: invalid TX_FSM_STATE = %d\n",
 				__func__, err);
diff --git a/drivers/ufs/host/ufs-qcom.h b/drivers/ufs/host/ufs-qcom.h
index 944b2e532a09..1bda960c1d87 100644
--- a/drivers/ufs/host/ufs-qcom.h
+++ b/drivers/ufs/host/ufs-qcom.h
@@ -11,7 +11,6 @@
 #include <ufs/ufshcd.h>
 
 #define MPHY_TX_FSM_STATE       0x41
-#define TX_FSM_HIBERN8          0x1
 #define HBRN8_POLL_TOUT_MS      100
 #define DEFAULT_CLK_RATE_HZ     1000000
 #define MAX_SUPP_MAC		64
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index c618bb914904..a5e40e7604a1 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -39,25 +39,6 @@
 #define RX_AFE_CTLE_IDAC(n)	(0x4001 + ((n) * 0x100))
 #define FW_CALIB_CCFG(n)	(0x404D + ((n) * 0x100))
 
-/* Tx/Rx FSM state */
-enum rx_fsm_state {
-	RX_STATE_DISABLED = 0,
-	RX_STATE_HIBERN8 = 1,
-	RX_STATE_SLEEP = 2,
-	RX_STATE_STALL = 3,
-	RX_STATE_LSBURST = 4,
-	RX_STATE_HSBURST = 5,
-};
-
-enum tx_fsm_state {
-	TX_STATE_DISABLED = 0,
-	TX_STATE_HIBERN8 = 1,
-	TX_STATE_SLEEP = 2,
-	TX_STATE_STALL = 3,
-	TX_STATE_LSBURST = 4,
-	TX_STATE_HSBURST = 5,
-};
-
 struct ufshcd_dme_attr_val {
 	u32 attr_sel;
 	u32 mib_val;
diff --git a/include/ufs/unipro.h b/include/ufs/unipro.h
index 9c168703b104..16b2051f7241 100644
--- a/include/ufs/unipro.h
+++ b/include/ufs/unipro.h
@@ -466,4 +466,24 @@ enum {
 	CPORT_CONNECTED,
 };
 
+/* RX_FSM_State encoding, MIPI M-PHY v6.0 Table 50 (M-RX Status Attributes) */
+enum ufs_rx_fsm_state {
+	UFS_RX_STATE_DISABLED = 0,
+	UFS_RX_STATE_HIBERN8 = 1,
+	UFS_RX_STATE_SLEEP = 2,
+	UFS_RX_STATE_STALL = 3,
+	UFS_RX_STATE_LSBURST = 4,
+	UFS_RX_STATE_HSBURST = 5,
+};
+
+/* TX_FSM_State encoding, MIPI M-PHY v6.0 Table 47 (M-TX Status Attributes) */
+enum ufs_tx_fsm_state {
+	UFS_TX_STATE_DISABLED = 0,
+	UFS_TX_STATE_HIBERN8 = 1,
+	UFS_TX_STATE_SLEEP = 2,
+	UFS_TX_STATE_STALL = 3,
+	UFS_TX_STATE_LSBURST = 4,
+	UFS_TX_STATE_HSBURST = 5,
+};
+
 #endif /* _UNIPRO_H_ */

-- 
2.43.0

