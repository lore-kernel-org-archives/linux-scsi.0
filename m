Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373362;
	b=MwLNmbAiAU3qtNfbCSmsgO0tksmJ2yYoZv3EIJtPD+LfPsNfDC75imNT/o3E3mf2Zvs8
	 1T6PZD6V0KEeVxLVHtRxmI44lPLobe+k9bRETRLONdAWQeXiKYiHrYLB00PteC18fCKHn
	 FyRhtwkFfVG7yrhw/H8OzTTJ8DC4nqiuVLjhcBfkzvoUM+deDF52XE+2EUq6HPPwbfDxy
	 PodCn/G6F/ijlRKeLpkBte1MTNbnZtfd5PwyXOmWi5ctI28lFNgDm8Y6s48C5Wjm9Tqbe
	 VNsyL6xcICFIFRKtmW/EdJPM/6lOXGgaJK6F+3rLeRxuCDK84ieBWO8jEC8Fupsy10g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373362;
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
	bh=9lNTwHNBJoGggkiZ5oBQhyAyf+xomv3yB8NHtNnHr0o=;
	b=uAC/QAp5Sq/tY7zHL2nxef7lnk7D1Ivvz2C7aTem6mRgQ614qqSAAZhi1YCFwNLHm5Kr
	 TTljw9Jb6yITWfdZQcLaUrrEgY89mtOD4zsofmGXOzuY0p1Wjl0HsSoFYAui4biUogShd
	 vRbR7Uv5TosYLOItkX819EN0OynV90KaSnZLXolhixzOJyPzt9lsI+vIedIhA/a7YqIrX
	 dkeafqRGcl2jEXm2QCC545zvvFbrZ+xV5ilaUYNFMh4Csgsae/HI+qxTeoNkcXjADRCJw
	 ybpOBYrIVkQh2UH9dXw6s9HuCBdYsH9MzOrwNYmFbbtr0Bi1Uo4lB2Crf3u16qLDoYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QJcKnI2G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.57
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013057.outbound.protection.outlook.com [52.101.72.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB14606A6BC;
	Fri,  4 Dec 2026 08:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB14606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QJcKnI2G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fZs7SXftxjP8P4E9ufehGi9AF0G6u2QoL+JyE11NoyxaN2AJvo+Oo/95KCOMu40vu2HRdby2a5cOslfsAyc4pRx4tRiKMvAJBUbaSpBdyFt2S7KPjeONG/QNbufow6BQZSoMgT4QCpzu7WpG4q/3m+UgHYeV/FtwJDQcBj75hK/wN/o9+3wIyeg4nHI+EiDOnM2VTe0xal1vt3z/qySrwmBU0G/uDShoE4SR12P5RLfFnn2h32MWb05OAhYQbKNg16UlBfF9qlCaXxa2SEXChRIHiQJ5FnRILFJJeeU4WvMRI0mhfm99DH39KNQs1Nb17w0b4E7fH7PnwMSuCayW8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9lNTwHNBJoGggkiZ5oBQhyAyf+xomv3yB8NHtNnHr0o=;
 b=Shg6Vnh+jv4WkDyk8BVFmhFpS4ZSOjQXOzvp/7RvL5QzAEtD00Y2kXxju2cx1INSQE36UabSXh9Qe3KImixwGTYVBRtIYesMKcd/0btwupQIhZGYbpyrJpwyam8hBRNf3djxiNUwMOgP/OqiGJy9yknQVno3nICEy4kBJOXhDqxC0m2gmPT79H/FamNlD16459VnUDQ1n5CNZz96F1FBB/U+MnLBe6DdY7BItF3MFfjDEGPYMEfL0R5Sk7uRHoGpE2e+vzp1XCzo8ofvLTU667tj72bKMLBRmXBQwN14Sydcb531y9r5B3PYsmLQO0A2n0bim5hs9ul68NM+Hab1hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9lNTwHNBJoGggkiZ5oBQhyAyf+xomv3yB8NHtNnHr0o=;
 b=QJcKnI2Ge/6bHTn2Y58mox/UfvauU9KM/NykgiDW55k2R1wVl8norvma15SbzOJcx0hD/mx3sQ6VS8+0fHURw4iY6PQnoS/qJhxzDw+oLIRA0HRGpheWQa66NwHmh+ZkolRsD9gTSGpT0Z2ygDMXSgY3eaBJPvlgLuhXBe2MeadRrNUf5zjc77vtv48M0Q3jYfmE9Fg4lm84K7xFBJy7WWXlNZ3xkO9YN8gEKmwSc0J+P1yScZbZL8XEry5YNFA7Dq9Ct8AUdFfBY4F96YttKyDBQGlUxH1z9Ffmbtr7i772zn4D9UJWoogK/q0b2dNC0D+KDObx0e8ZJeMxLYPBkQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by VI0PR04MB10101.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:35:54 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:54 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:14 +0100
Subject: [PATCH v12 05/14] ufs: core: Add common Hibern8 TX FSM polling
 helper
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-5-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373341; l=9301;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=4qonTc/Um2UG9wkdhK2e+Hz460fp+LEpHAWSOS8XOD4=;
 b=elQEiYUKxBfQpmcW5Gb5aqoHj6FzYhlkW4p+OziWkGSB7z7xjOdWKtyVhNil2xVnfmhBxTquD
 45se/C7uW8tDFpWsncb/7eELupkTePJvYsl/iqcW+T7pzHVIpYXXjTQ
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0034.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::13) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|VI0PR04MB10101:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4ed95ae6-40a6-445a-ac1d-f24bb0e5febd
request-id: 245e367e-09ae-4a89-ea9f-08df51e19c24
X-MS-Office365-Filtering-Correlation-Id: 245e367e-09ae-4a89-ea9f-08df51e19c24
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|7416014|376014|366016|19092799006|23010399003|22082099003|18002099003|6133799003|261009223027099003|261022075727099003|261021123027099003|261022105027099003|261102130727099003|921020|261102123227099003|261028144727099003|261026140227099003|261026121527099003|56012099006|261021121427099003|10067099003|11063799006;
X-Microsoft-Antispam-Message-Info:
 pw4baXq7w3O7msDk/d8Ob4/q9NvzBB9uc0wpTjn7mojKbIMJHfqcWzRVrBX+ncV8fwGM/SQL3xFFCUt/KVsmz4Ce9XsiLXztHmGKjFNWJgo1XZVNrPVpaPcyu65+wIJLpCqAqEmZXm2UOWthlp/JyA/+U5YjxrPYDZ5I2N4f+aVKdQ212w1y2kmnDPdrFBQZ+x5iIcrC5GrHYoB0b5N6K6mPgth/o4A/5+y5ohiu+rm0LzVc8w09ZfQI06/93orFkECIol1j6nlJ4/sjPqEIB4OCGD918rZfq+zgBYaJelhrTHHuOpMYBFv5ZCjtk3skWMH3xqNq3vzd/EDlTsWDkSBJ6aZifJj8GFFqZ3xAIYKvlH7sPmwadSFKGBPfo9ZIyhIWDfbzee7pUHIaQHxBVOtxGZXjp/TvtyHt3XKGCZt9tFSNORKfHqNmM03qMhBlwL1OfNl/esY38vddhAjLzNulsyQYYJKMwZKmN1plIot+j/lUczuxWfYTZXmaPyiCN0EyXXb1s3C0m5549rb1Z/xLus0I0X+Ef1gqb8k3aZKIVuDb1gz/JQzZxp78A4W26BnZtDiAGypwMii2Xz8jmEwVhhuO95JDen/pXG/OaB4B1yLK2lSwE6wKLUlJxU8KUJLS9f2TxbAKIq8meVFf9nPeS5bXThTfYETeUYQlW0DFS+XGdJFgNxbN7i8haFXsM5Oy1c5E3U96eRqUag17BQ==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(19092799006)(23010399003)(22082099003)(18002099003)(6133799003)(261009223027099003)(261022075727099003)(261021123027099003)(261022105027099003)(261102130727099003)(921020)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(261021121427099003)(10067099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?dkhCV1Era3FIZXp3NGJIZXNMZTA3dTgwZ2xpUHpMR1FZMTFyckZNakpDM1I5?=
 =?utf-8?B?Ti9DNWdaNjQyc2pxQU5mem04ZkVXT2h1VVBtUWxabDZKUE11cVBaY0lUTFpG?=
 =?utf-8?B?L0E4Y1FDUXdubEpjQTNJUHRPbEZFYUlYeks5YUFjbWd1UWpZa0FFTWhsUnJn?=
 =?utf-8?B?Uko2SUJTNVZ1UlNHaXdRTUp3eS9CWmoxb01hS2Q2QU9HaUlVV0x0bkhBN1RN?=
 =?utf-8?B?emh1bEt2THpqcit0NDlHVWtaWVJhcVBDM1MvSGlETVRtTzc1ZERLa1BFVkkz?=
 =?utf-8?B?YzV1SGZsTjcxUFlUVjh3ZHkyMTZISEk5b21lSmx0Q2JSWUZOUnpMNEc0cjgy?=
 =?utf-8?B?aEhvMjFPNnBpRUhaRDVPbVI5L2pMNWdEUkgycGpUQ0lDZWFveGp2NmtMRkc3?=
 =?utf-8?B?YTc5SjJGR3N3RUdRRmZzUm5PVEFiVm83MGJRSkxoVS93SzlHc0RCZzhLUlkz?=
 =?utf-8?B?cGtUTE04RXZFbXc5eU9kTFk1eTQvUlptZ3ZSbkU4Z051c0xVNE11RFE0dURR?=
 =?utf-8?B?aHd6T2hkNSt1MHlHWERmWnV6N2JqREFGdndpdWF3ZHNyOXo2NnRNMVN3WVF5?=
 =?utf-8?B?Q25oTVhJbXFRYk5jNTBFL1RpVWgrUURsZ0ZEZjZpdXRHMWdEVk1GcDhxdlEv?=
 =?utf-8?B?TkpYbDdIWVRmNzVYZ3FSQjBVUDNUaTJZQVZjbDNWNEpCYTNoZml5cldzQ3ZJ?=
 =?utf-8?B?TVREZWVlSkRzSWx4a0dwUXpuSmozYVZvOFNJdXVmT0EzTUUzamRBRHZkVG5w?=
 =?utf-8?B?cE1CeWpaam8vbVpuZWdRVzdiZ3IyR0pEMlZHSWlmaFBYRnlQWDJmRUV5TDh1?=
 =?utf-8?B?R0hYL3A2aE1ONGlZSEJEb0RHTFpZRVlZdEM1VDM2UGJUWkxVRlY3eG91MTVw?=
 =?utf-8?B?MnpXZ0xCcmVZUnB6R3I2YUVscjJuczZMK1BzVk50VnpWVnQ5VjZod1hLVGJ4?=
 =?utf-8?B?aVRrTG9SVHIrTm1vNVBNeUV6SVEwZVp6OVBUWUxueE1MMlB0NE4rTFNIWWY5?=
 =?utf-8?B?Yk8rWlMzeTVtS3RXRk1zNFRQaVVMVnkwaDRPNEtvRTR3UTdRb3RHVEhzRWhJ?=
 =?utf-8?B?TGFTUkhVREhmd0Y1QzNaaFFlaW1oakhFc0RvdWJ3SnV2VldncVFjTURlaDNI?=
 =?utf-8?B?elhDMFhLbjU4THhmMWZRc0pERTBMck1ULzRDZzdhZG4wTEo4SFc5WTBtVnV1?=
 =?utf-8?B?cFJJVEN6MkNZNG9jNlVvYytXU1VvN3VMRFM5cWQzSzlNemxiWnk5SVBUS3dR?=
 =?utf-8?B?Q1ptNWxSTUhKczhVVWtrSnE0OEJOZDlOZXNPblZxaE8xVnFGWEl2QytKeXl0?=
 =?utf-8?B?bVZoOVRyR0lIYUdOQUxjb1dUbFpRV2V5VlJnZ3dpeGJOek5GeGYxZkJ3VTBj?=
 =?utf-8?B?cW01VDhzTG5uS1lnSittWmd1d09jOXpNNm9LTkZhc3d5T2xMTjlycU5wR3c4?=
 =?utf-8?B?c1IweUxBVVk2TEpXeFJEcTlwUXdDSDhWdWxhRjVpZ2hnNGE3TnltV3h5eE5L?=
 =?utf-8?B?bGRsb255Sm0zUndUWkhVeTBGMEdVYWVCVWwzWG5lL2dzSFBRbDY3ZWxub2lX?=
 =?utf-8?B?R0VPUE55MDN6bXloS1BrTFJOSU5mT0tBaUlFclo2OHNjamEwVDlZMzZ5MDlS?=
 =?utf-8?B?bEI3bFFjOVVISmQwLzNSL2xzNXRPU3ZJckp5YXdIcGlmRjFIcm8zelRMYnhW?=
 =?utf-8?B?SWJDcXhxbktOV3RhaFJ5aVhiQVFyTVZUQlNtME5DRTc3SUVFa09XdjNRZEUy?=
 =?utf-8?B?SGZ0cUFsM0VJSHFBMGFxNkVVLy9EZlFkSU9FNWFOdmhMQktNZjRPa2hSL3c4?=
 =?utf-8?B?NGZBRjhPQlVoaEg4Tnp6MWRnMHNOOTc5RExyeExmMVp6K1dTaWsyWlYySlNa?=
 =?utf-8?B?Ly9WWmwrRVJ4SHpOd3BZblEybnBkSDV6RGV3U08rRGVOeWFZWVdsSWZjTWlG?=
 =?utf-8?B?VnF1ZFZ3cHptcGZaMEhiS3hZaktGdHpqQmFuVlNGZjBxYkMyK1JtMk83dkpD?=
 =?utf-8?B?OXd0Tll2TnVKSjBWZTVodXNpSTFhRjVxb005aXUzOU9VK05ySmZsbDBiajQy?=
 =?utf-8?B?aXE5cURkUzc2dVY1WjFaNDMwZVd6SG5veWVNQ0tubFpRMzdIRjBIdmpRN3ZH?=
 =?utf-8?B?UTRpaXRMN0VGM3ZHaitGYzM1dk5PNmpRTWhFR3ZlT3pESDBaVjhnM0hYYzR0?=
 =?utf-8?B?akJZNXVnZWtJdE40UGNwdkVDK3Vrc1p3aXh3UjdTZUdjbGVXN3RtMmFHaVEr?=
 =?utf-8?B?RUlmUzF2aDFEOWw2UjkzUDk1aUVxM211cUJnbGhTVjhkQVZwS0VaZlk5YThz?=
 =?utf-8?B?c0RCK3F6TW9CSklXSEorZHFmYm9rbUE4enNpcG9RRkY0bnhGTC9PYW92Zk9G?=
 =?utf-8?Q?0UlWW/U/NoEMENHo=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 245e367e-09ae-4a89-ea9f-08df51e19c24
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:54.0046
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uDf+e5imPILBMNOKRkNIP4eDocitj5WvTFSDPouGE8HbbAf80I99FJINQjsGwwktMS1DxPnlZjP3lO2lgWbwbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10101

Factor out the common logic used to poll TX_FSM_STATE until the TX lanes
enter Hibern8 into ufshcd_dme_check_tx_hibern8().

The HiSilicon and Qualcomm drivers currently implement similar checks
using the M-PHY TX_FSM_STATE attribute after PHY bring-up. Move this logic
to a common helper in ufshcd so it can be shared across host controller
drivers.

Switch the HiSilicon and Qualcomm drivers to use the new helper and drop
their local implementations. While at it, normalize the "TX lane failed to
reach Hibern8" error path to return -ETIMEDOUT instead of the raw
TX_FSM_STATE value (qcom) or -1 (hisi), so all callers get a proper errno.
A failed TX_FSM_STATE read that completes with a positive UIC result code
is reported as -EIO. This is an intentional, harmless change of the
returned error value; the pass/fail behaviour at the call sites is
unchanged.

This also prepares for reusing the same M-PHY specific Hibern8 check in
a subsequent commit.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/core/ufshcd.c   | 97 +++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/host/ufs-hisi.c | 48 +---------------------
 drivers/ufs/host/ufs-qcom.c | 42 +-------------------
 include/ufs/ufshcd.h        |  2 +
 4 files changed, 101 insertions(+), 88 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index a6817e4bd1f8..9b893e4ada19 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -4494,6 +4494,103 @@ int ufshcd_dme_get_attr(struct ufs_hba *hba, u32 attr_sel,
 }
 EXPORT_SYMBOL_GPL(ufshcd_dme_get_attr);
 
+/**
+ * ufshcd_tx_lanes_in_hibern8 - Check TX_FSM_STATE of all TX lanes once
+ * @hba: host controller instance
+ * @num_lanes: number of TX lanes to check
+ *
+ * Read TX_FSM_STATE for every lane and verify it reached Hibern8.
+ *
+ * Return: 0 if all lanes are in Hibern8, -EAGAIN if at least one lane is
+ * not in Hibern8 yet, or a negative errno if reading TX_FSM_STATE failed.
+ */
+static int ufshcd_tx_lanes_in_hibern8(struct ufs_hba *hba,
+				      unsigned int num_lanes)
+{
+	u32 tx_fsm_val = 0;
+	unsigned int i;
+	int err;
+
+	for (i = 0; i < num_lanes; i++) {
+		err = ufshcd_dme_get(hba,
+				     UIC_ARG_MIB_SEL(TX_FSM_STATE,
+						     UIC_ARG_MPHY_TX_GEN_SEL_INDEX(i)),
+				     &tx_fsm_val);
+		if (err) {
+			dev_err(hba->dev,
+				"%s: unable to get TX_FSM_STATE for lane %u, err %d\n",
+				__func__, i, err);
+			/* A positive value is a UIC result code, not an errno. */
+			return err > 0 ? -EIO : err;
+		}
+
+		if (tx_fsm_val != UFS_TX_STATE_HIBERN8)
+			return -EAGAIN;
+	}
+
+	return 0;
+}
+
+/**
+ * ufshcd_dme_check_tx_hibern8 - Check if all TX lanes entered Hibern8 state
+ * @hba: host controller instance
+ * @num_lanes: number of TX lanes to check
+ * @timeout_ms: overall timeout in milliseconds shared by all lanes
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int ufshcd_dme_check_tx_hibern8(struct ufs_hba *hba, unsigned int num_lanes,
+				unsigned int timeout_ms)
+{
+	unsigned int i;
+	int err, ret;
+	u32 state;
+
+	if (!num_lanes)
+		return -EINVAL;
+
+	/*
+	 * Poll every lane until ufshcd_tx_lanes_in_hibern8() stops returning
+	 * -EAGAIN, i.e. all lanes reached HIBERN8 (err == 0) or a real error
+	 * was hit. A read error has already been reported by the helper.
+	 */
+	ret = read_poll_timeout(ufshcd_tx_lanes_in_hibern8, err,
+				err != -EAGAIN, 200,
+				(u64)timeout_ms * USEC_PER_MSEC, false,
+				hba, num_lanes);
+	if (!ret)
+		return err;
+
+	/*
+	 * Timed out. The poll helper stops at the first lane that is not in
+	 * HIBERN8, so read every lane again to report each one that is stuck,
+	 * together with its TX_FSM_STATE.
+	 */
+	ret = 0;
+	for (i = 0; i < num_lanes; i++) {
+		err = ufshcd_dme_get(hba,
+				     UIC_ARG_MIB_SEL(TX_FSM_STATE,
+						     UIC_ARG_MPHY_TX_GEN_SEL_INDEX(i)),
+				     &state);
+		if (err) {
+			dev_err(hba->dev,
+				"%s: unable to get TX_FSM_STATE for lane %u, err %d\n",
+				__func__, i, err);
+			/* A positive value is a UIC result code, not an errno. */
+			return err > 0 ? -EIO : err;
+		}
+		if (state != UFS_TX_STATE_HIBERN8) {
+			dev_err(hba->dev,
+				"%s: TX lane %u stuck in TX_FSM_STATE %u\n",
+				__func__, i, state);
+			ret = -ETIMEDOUT;
+		}
+	}
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(ufshcd_dme_check_tx_hibern8);
+
 /**
  * ufshcd_dme_rmw - get modify set a DME attribute
  * @hba: per adapter instance
diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index 3e3d44ee0c14..5217e2e294f8 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -22,50 +22,6 @@
 #include <ufs/ufshci.h>
 #include <ufs/ufs_quirks.h>
 
-static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
-{
-	int err = 0;
-	u32 tx_fsm_val_0 = 0;
-	u32 tx_fsm_val_1 = 0;
-	unsigned long timeout = jiffies + msecs_to_jiffies(HBRN8_POLL_TOUT_MS);
-
-	do {
-		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(TX_FSM_STATE, 0),
-				      &tx_fsm_val_0);
-		err |= ufshcd_dme_get(hba,
-		    UIC_ARG_MIB_SEL(TX_FSM_STATE, 1), &tx_fsm_val_1);
-		if (err || (tx_fsm_val_0 == UFS_TX_STATE_HIBERN8 &&
-			tx_fsm_val_1 == UFS_TX_STATE_HIBERN8))
-			break;
-
-		/* sleep for max. 200us */
-		usleep_range(100, 200);
-	} while (time_before(jiffies, timeout));
-
-	/*
-	 * we might have scheduled out for long during polling so
-	 * check the state again.
-	 */
-	if (time_after(jiffies, timeout)) {
-		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(TX_FSM_STATE, 0),
-				     &tx_fsm_val_0);
-		err |= ufshcd_dme_get(hba,
-		 UIC_ARG_MIB_SEL(TX_FSM_STATE, 1), &tx_fsm_val_1);
-	}
-
-	if (err) {
-		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
-			__func__, err);
-	} else if (tx_fsm_val_0 != UFS_TX_STATE_HIBERN8 ||
-			 tx_fsm_val_1 != UFS_TX_STATE_HIBERN8) {
-		err = -1;
-		dev_err(hba->dev, "%s: invalid TX_FSM_STATE, lane0 = %d, lane1 = %d\n",
-			__func__, tx_fsm_val_0, tx_fsm_val_1);
-	}
-
-	return err;
-}
-
 static void ufs_hisi_clk_init(struct ufs_hba *hba)
 {
 	struct ufs_hisi_host *host = ufshcd_get_variant(hba);
@@ -224,9 +180,7 @@ static int ufs_hisi_link_startup_pre_change(struct ufs_hba *hba)
 
 	/* Unipro VS_mphy_disable */
 	ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0xD0C1, 0x0), 0x0);
-	err = ufs_hisi_check_hibern8(hba);
-	if (err)
-		dev_err(hba->dev, "ufs_hisi_check_hibern8 error\n");
+	err = ufshcd_dme_check_tx_hibern8(hba, 2, HBRN8_POLL_TOUT_MS);
 
 	if (!(host->caps & UFS_HISI_CAP_PHY10nm))
 		ufshcd_writel(hba, UFS_HCLKDIV_NORMAL_VALUE, UFS_REG_HCLKDIV);
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index a96ac35994de..979d223230a6 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -413,46 +413,6 @@ static int ufs_qcom_init_lane_clks(struct ufs_qcom_host *host)
 	return 0;
 }
 
-static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
-{
-	int err;
-	u32 tx_fsm_val;
-	unsigned long timeout = jiffies + msecs_to_jiffies(HBRN8_POLL_TOUT_MS);
-
-	do {
-		err = ufshcd_dme_get(hba,
-				UIC_ARG_MIB_SEL(TX_FSM_STATE,
-					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
-				&tx_fsm_val);
-		if (err || tx_fsm_val == UFS_TX_STATE_HIBERN8)
-			break;
-
-		/* sleep for max. 200us */
-		usleep_range(100, 200);
-	} while (time_before(jiffies, timeout));
-
-	/*
-	 * we might have scheduled out for long during polling so
-	 * check the state again.
-	 */
-	if (time_after(jiffies, timeout))
-		err = ufshcd_dme_get(hba,
-				UIC_ARG_MIB_SEL(TX_FSM_STATE,
-					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
-				&tx_fsm_val);
-
-	if (err) {
-		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
-				__func__, err);
-	} else if (tx_fsm_val != UFS_TX_STATE_HIBERN8) {
-		err = tx_fsm_val;
-		dev_err(hba->dev, "%s: invalid TX_FSM_STATE = %d\n",
-				__func__, err);
-	}
-
-	return err;
-}
-
 static void ufs_qcom_select_unipro_mode(struct ufs_qcom_host *host)
 {
 	ufshcd_rmwl(host->hba, QUNIPRO_SEL, QUNIPRO_SEL, REG_UFS_CFG1);
@@ -638,7 +598,7 @@ static int ufs_qcom_hce_enable_notify(struct ufs_hba *hba,
 		break;
 	case POST_CHANGE:
 		/* check if UFS PHY moved from DISABLED to HIBERN8 */
-		err = ufs_qcom_check_hibern8(hba);
+		err = ufshcd_dme_check_tx_hibern8(hba, 1, HBRN8_POLL_TOUT_MS);
 		ufs_qcom_enable_hw_clk_gating(hba);
 		ufs_qcom_ice_enable(host);
 		ufs_qcom_config_ice_allocator(host);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index be62165b785e..09ad11f7165f 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -1505,6 +1505,8 @@ int ufshcd_make_hba_operational(struct ufs_hba *hba);
 void ufshcd_remove(struct ufs_hba *);
 int ufshcd_uic_hibern8_enter(struct ufs_hba *hba);
 int ufshcd_uic_hibern8_exit(struct ufs_hba *hba);
+int ufshcd_dme_check_tx_hibern8(struct ufs_hba *hba, unsigned int num_lanes,
+				unsigned int timeout_ms);
 void ufshcd_delay_us(unsigned long us, unsigned long tolerance);
 void ufshcd_parse_dev_ref_clk_freq(struct ufs_hba *hba, struct clk *refclk);
 void ufshcd_update_evt_hist(struct ufs_hba *hba, u32 id, u32 val);

-- 
2.43.0

