Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373367;
	b=0gku+BmdgDh3Llk0EZuOa9wdkbxOea4gU+iAYi2CJnPNpVNxFOnVJCZkkhYyyvJfw6vU
	 02V9yAqI2DkOZ2jSpbXIkif5D4v77BaL6BLEbfU0HcYxLzA3SD2ql+VCqgUdTmWisCAKs
	 qxzMUUC3KtjoZaCOXJeH3pglyQIkHe3siTUOeHVhH62iJjfcAHoWwNG82TMnYLjUrEoNz
	 q3BHBMiuVz43JGaC0xyq0G1MfjuhdnBNyNVr7W4dDLkijzkVrDEL9+9wjq+JvjvBG3DFj
	 SxmB2HD33yiby7PiF41VNBbJwV4ppLQ68peRcl0ArRx+B6CHry8jL1+A29gaKCLUquA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373367;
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
	bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=;
	b=imNmJsZgJZ7MtI/T+QvFKpMSR4mFY8ZGFy3PvQku1pi7egTbUZg0RmZWaffbgFBn2BRw
	 6xBVsxMAIca4inDibdACaPi+D1WgEss+EVT6VQ+kuMkI8eC9bOJ3dJsaZOL2V0wLIN2hz
	 D10FRaDLlC+RDXqQVYqduEjJ9T4HhbgJ9dJ5qs5AyAnyiGx1gmHUIb15tqQfDC+AV/fBn
	 c9a2QE7c8mbIHHaQcrBB1XgJFHuQT8v4X1xaDu5EJ7PVBsApvQQVz0Tw7Nn5gFh9Gp7KT
	 72H27y0owCLumYV4GVejm+nxJQDGK51yTBRW+EsCuoQzXd0BC3O7Bq42LcMeQY21Zig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="xxwroHO/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.27
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011027.outbound.protection.outlook.com [52.101.65.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3373606A68A;
	Fri,  4 Dec 2026 08:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3373606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xxwroHO/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L41m7nbQWMRqNpT88WXCS6VOZ9+nTujRdDSNXZWih4G58aurtjxiR0ZaeeQ914J3V5clLhkzrs3YIr4HrEZ1svn+/8aJeHmC6c3FigxumSId/KZ2O33Vtbhg2RsKukFgngwZiuUHcFh9o6kQ+VdazfzGGGpd8nMk7yS9NZs35mx5Z8dLYVlGJE/pyCOl11Vo3AgXOiWciNrST9j3mDXgs+I4Rj7RDlcdVO03FFs7WdcCAJ9M76Cir1o7yxUabONtlUGZ8cqDHPBx1nimv3owgXhn6KynrxlW2wXLVU4V33/28BlKCBZ7Ula86nov9qiNqdlycuprkyaUW5Z+bcg01g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=;
 b=eqBkWz2VRsZ3uaFab6lZCBwGYk4eAcUYxD35thzoQ2JcGULIwGRyIDnPBA6r/9XPoyGvlMhxSH7p4YcOECA3U1zl0c7QTMdOsvEQGXuP9C1lhP6m9KBvBF+XaRcMpiR0k5DqbXbFF33nO88xu6cpElNqdveczxwJaJllrzCyzhtM5pfjw6rVyn/3t90JUHga2gTfd3BSL5qzrTnC1yK6N/hgsYv0b87tx3xQEqZ0U+qjtnkxysSbiXqz7ptor/aMdeR5g0jrPTcPEqnCqQhCLyL8hCZVp+aW8PCuGvnU8QNEk6jsmlo8kjUuI2Vr6FGAqX78b2BJ5799d2nBvp10CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=;
 b=xxwroHO/yWWtmxqAfbw1Du5a4cmvDVLoJaiQuT5GApMXddCYf2Oo8Tvw298npdh1kV+SCODfa6afSs66Rh5uvXUWOS4n62N+p/RbXK83yuWjtCPJeM4EInNXlH4IISv2ogIsUNjydZFcLMcE2HY7/aZmdK2MMbELs04YJKhMnsdG+tUqVqody/W5mTFGpal6RL2SdkAhxoFemSUfnMvpk0aur6vfFl8A5CZze/1mZ7m/gtPULXWDGn8y4qBJb3ZvHYM5bxm8i+bejSyTUvj1Hh5B24mtfJSlsvih5/DRA4GgXLVCBSbtqf/RLrTorWKvxgjdOnWlCQ6Ntfk+j4NxdQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by AMBPR04MB12229.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:35:57 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:57 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:16 +0100
Subject: [PATCH v12 07/14] ufs: dwc: Export common clock divider and link
 status helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-7-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373341; l=2312;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=57mRVCXFULbF9J3ojzld6XFjdowHTR8TNJWfaDdXHrE=;
 b=IWAmRZSxZdi3Lh9RRkbpIrWco3+XE4rQ7WtmlmZdZTXS2MmI8XZFO06Z649Nv3aPv9Yik+MIO
 HYvhygKnM5jCJ3eFCmzUFihX8lRtBL8WIyEbJuCUWyICi+udG14/ZeD
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0045.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::14) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|AMBPR04MB12229:EE_
X-MS-PublicTrafficType: Email
client-request-id: ac7fed94-ae07-4997-8840-3b191c281885
request-id: a47935c6-c4b0-4e14-39d7-08df51e19e33
X-MS-Office365-Filtering-Correlation-Id: a47935c6-c4b0-4e14-39d7-08df51e19e33
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|19092799006|18002099003|22082099003|921020|10067099003|56012099006|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|261102123227099003|261102130727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 uzjPVx8mtqu//I9JZUEiqHpoDj1N6arxw2LL7eO7SXPVss4lBH/JP9KUCMhsaxHtD/ZB96NpNWuE5p6h4UJZI8xCljoSNCA+yonyvY0YWEpkeLsnw/eu9Q3W4ZU0wgDRtUUccupEUHV035XLdeiQY6Mv1iXc0GBik6Yf6HNf6CGCHqDMXZj92XrtpuBqM97HB/B4+dskOCetrZplYx6WCT1m1Z58cN1YVSGza5YQ+LlQtm+cfwoqJilkvu1gK8ysHhWYYobX8eStOm0Xi6xRNpxHUy3rBeRcTiS5M80OV/5UR4LwhN1s/KajqBVLK8xeFehPrqsj4RvqTRIihfAEDbp3ePFvGTmZkiC2YSL+5gGEFyKT+VAbYaUtgyS4ZnC665HHXaMR9SjvtYAJSuXX03N+ReOVsQJRp35tkjlgGPrn67Y+DiQOeq2CPWrovhswTFZZmvUy8eb6o/+98z9/tEIhJKC7iQtnb+26+FUTr5N4PVL3oSSbc1fjdWoYgz0iGClVTE6tNq9oIa13yGNxd3IzsCaG2dugocdxW/lEv1tVK3EW0mLjDlYMwST8ALwe8sNbBMTRbo5ZLfyXsK+yMYeKGF7S9PAWENIS2IruNkV05InKbzQzFUEuIW10VU6ka8/nMuZw0N19LVsyOuYMvpd9u7YrcJb1bicwvQfOerP2m4aqmTI7U8VzBYR6YhqYe37+WGNh0c5xkEUM0lSabQ==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261102123227099003)(261102130727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?djZOMENUMXFPOWd0N3ZmU3pRSEJESWJha3ZyT0RDemtaa3E4ZkNhVzlIQ0tU?=
 =?utf-8?B?UjJjS2o0bXpLS0pUSmE1NXdtaVRQTzRGdXd6NzZPOHEzZWtQMFp5KzVxSHZx?=
 =?utf-8?B?ajNibzU0K1puTm1ac3hsa2xCM01rYjEwL0JkcXRJZmIrbjBNYnB0K2daZjVp?=
 =?utf-8?B?YWJsZlZjcUM4NDZPK0pKaExuRDJadWlHSHo5RzdIWW42NEErZjFqcjZwRmVV?=
 =?utf-8?B?L1lZM2xhOXhQOE1ZZWVrUU1XUVhvK1lZdW1zcHRHQjcvbTQ1SjYwR3psZU5X?=
 =?utf-8?B?YjR1V0YzTEhzRS8rbmUwZkk4NVl2TDg0NGhXSitMeWdMeThCM3p3ek16bGtL?=
 =?utf-8?B?MTVjQmMyb29aeGFOT0RGSklJa29wYjJpaER1cFFxOERGY3N4N09nM3RDek9V?=
 =?utf-8?B?enFmLy9aS0RYYVRKYmpkeXU4aU45UGp3bFl3eGZXMXhzVE4yZUJubnppZmxY?=
 =?utf-8?B?OStkSE5hTGJXZjI3aTVoZmxIVlA5WGRlVFlBcG5FNHNCbGpCZkdnZW10NEVV?=
 =?utf-8?B?RjE0T0VtaDJORnlXNE45TWN5MHBWQlRmdmJOSjFsU1Y3d29FY0xKN3VNckRT?=
 =?utf-8?B?dFpVandwc3FMVG81SVNmdUFVMWVKNWpZKzMrNGFxcUhBb3RXb0tFL2VHMEsx?=
 =?utf-8?B?ZW5tV2lEWTRzeU9CL01QYTh6cWZRYkZEeitSOHBYMm53cTFvTkNidmFPMm52?=
 =?utf-8?B?SGRaZ1B3OW1sYUF1N0NiWmkrbmcrSTE3T3JDK0JIakRCZ0x1MkJFbjBOY3NF?=
 =?utf-8?B?czJDanFjS3l2c09GTWlXVFA3NGo5R0hxbjZhVEkyUlJQUzJUeERyUXQza2xv?=
 =?utf-8?B?U1VCaGUzUGFwbkNKbDJZaUtsRUR0T0JBQmdQUkZSMDVXYk1UTDBhMHA5RzI5?=
 =?utf-8?B?dzNBTGJra0FTbTNSclZCY2FEdUhvMDBYUXJWWHpBZkpZOGpFcG1TMERmUk8v?=
 =?utf-8?B?VDlhRG0yR3RCMmJUekpDWVFVOGNoZlRpTmQrcE10bGxMOGZMZk94TTc5R1FW?=
 =?utf-8?B?K0VsUmhXMVd5MmxEVVlVOTV1Q2tNTWRaQ0wzWGNCV1VvS2RhbDBMdWxVUjVQ?=
 =?utf-8?B?N1RycndHRmk5UTVmUE1SN29yenltK0xOS1BZMzlhdUtkSmJZdGN0Z2g2ZXdo?=
 =?utf-8?B?cUhuV3RMTVZEK2xTb0U2NUJnbnN6d1pmb3Z3dGo0TGc5RzZiVWdYRU85aDVj?=
 =?utf-8?B?ejUzQjB4RHNtdkxOdGZjVXpRWWtXSTA5SDdmczF6T2M4ZU11Qm1oTFFxSXJD?=
 =?utf-8?B?QUhGMmM1UjRvYnRTTFNDeDZLZy81MkRCUGF0aFhycHFoTTQ5UzBTZjBkWEt0?=
 =?utf-8?B?VWRGODFhaFZXTlBCL2p2V1dUVTgxeFhJSUJtRm1nS2t6OEl4NzN1T3NlbzJn?=
 =?utf-8?B?K215WCtoNElKOG1vU3dSczBHWmRpQVRMbFJpRjVjT013SFNNMDdrWUdJaUR5?=
 =?utf-8?B?SXZ5U3c4OTYrNmxqL1hyWUc2eEU5YmhiLzJRU1c2U3RVcFJwY01mVERiSitP?=
 =?utf-8?B?dWh2YWF6VThRWTFYd2UvekdkeEJCNmluRzJnN2t4YUlEcVJmL2xGTEwvSTVv?=
 =?utf-8?B?WHJlcWVXL0l0VS9oV1dxNVVxR2JYUlRjd1N1VUNkeU5zZ0hRQW0yRFRocTlJ?=
 =?utf-8?B?TUN3bnA1aVZKTW9Fc3VWRTViL1ZVRFBRcGFOLy84N0RkbVFjOVZQSjdTN1JZ?=
 =?utf-8?B?cS9OSERZM3ZyajErUGozdVBaT0JvV0trdzRDNVE4OHpZc0dQUndDVFJBOTNK?=
 =?utf-8?B?bTlycFNvUlJ1Z0RyK01yd2NLMU9UdGFSNHpNTmN3R0RuNXN1UlRvSHhKV1lB?=
 =?utf-8?B?RTU4MDJnaXdudmdCNXNXYnltdHBTTVpMYUxpekp2RVFYRTM3NUM5MXJ5TTlC?=
 =?utf-8?B?ZkFYa0Z6Q0JEWTFnVjJLZTFyVHE0YW83Y2tvY1F2MlQvSno0TDBINWppZGsy?=
 =?utf-8?B?NTJTekh6SDlxQ1QvYWcxaUZ6UjJNNmxtQ09Jak9qSHBIZnM5bGVMUDBYL1dJ?=
 =?utf-8?B?RW9kYlVGL01uVzdsZFg3SHVwdlZSN2gwYU0xY08vTVZ1bXRndVcwRXhpbVhF?=
 =?utf-8?B?cFlPMnZJNXdKYUkxK0Jxc1QzemJhcjlJUGR4WkRwMWNTaFhPT1ZqRzl5Mkx0?=
 =?utf-8?B?WWl2aHFyUHpuSVpvTjNObXFVQitna0tubUpGazN4WTcyR0o2K1A3ODMraHpW?=
 =?utf-8?B?RnZQWUFnS0tLak5rMkQ4N0FNUktXOEUybkJ2UHZxTGJJbElyTnZRWHR0cEgv?=
 =?utf-8?B?cytFTlpPR1Jvek1aUS9CVmx5TGhWZEk5M0M3VXRLWDJ6ZE1BdlRXOXFlVVpv?=
 =?utf-8?B?aEw1YjI5cjVBZlR1RDNKMTJ1RDlMblducmVBOWwxZ1VEaDU3T2xockx1MUp4?=
 =?utf-8?Q?XNWSNE0LmcMj25XM=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a47935c6-c4b0-4e14-39d7-08df51e19e33
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:57.4413
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kUf7eAhQyUaUjTc7Xx/7Cr/1Tt+cYnUb7c0d8HF2ldhS/LFTDTZFZLxNhE2ABlM1S4mCDgzGkMMqgL7xm3bp7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12229

Make ufshcd_dwc_program_clk_div() and ufshcd_dwc_link_is_up() available to
DWC-based platform glue drivers. These helpers are needed by platform
drivers that must program the controller HCLK divider and verify link state
during their vendor-specific initialization flows.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/ufs/host/ufshcd-dwc.c | 6 ++++--
 drivers/ufs/host/ufshcd-dwc.h | 2 ++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index 37876e863672..a8c3d9b47de8 100644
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

