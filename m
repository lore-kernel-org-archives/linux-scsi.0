Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982104;
	b=KMIEM80tTceimFu6zEsAvVzk1JOl0rsZ1RAYmq92Wg/f9lx9ZL22LI6+uXrDqDLcEXxy
	 4LdLoO5zs02LU2JcD1Vc9TzFHQiPJjd2rv1Y+5aW+4oWH4a8cMqJxe+P5tgzM3crQFLC+
	 ruPqE5guNmNefG2G/QiN8TE17fSmf3jAHsh7ldaFSbjfuzD85Pjdd6dG578g1j0sQHjKa
	 6zKOdH6c77ggGj4YPo5r3QxhPIsGywZpMCo/TNUnokpJTi6i4+EhwmcTu2uNL8Qsn9LZS
	 bH/po5NqBfGzouPXWSmj4ocyIoCRyqHcelYkeuAFfTw0KXs9nywGgyV/TGWKTukMvRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982104;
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
	bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=;
	b=vqz14i7qjKrI9edqrUYkd5lrhZaB+Act5n3dDyy9NxhgJPub14LSiG/DRU+Ijn10NYXe
	 SlvmU7IEiJ7BPZHk5/3rPKKi2tXdv1h5iF7B6T/wfxrG0Eml1UoQnZ+Tw1/6OAWZWkElB
	 4QDLaySKG4/TJ7d8Q+3tNv/hzi2iKAtFgVbrBVZkwhH54RZC/jVjRFJa4Km65beyFrQOd
	 JU8s0KjBU02h++6HZsf5FKPvyoAZvTWh5mQJ4kCPMYTYeKc2jQ3g2SSPfJngAy7i5Khtn
	 8oC8fdxdMeng44lE82wWuhWkS+eaDvkpxS3GKzmb17DyQGu71y2jLf3eoqIHYKXjuTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mZiNI5La;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.33
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012033.outbound.protection.outlook.com [52.101.66.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5999D606A68D;
	Fri, 11 Dec 2026 09:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5999D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mZiNI5La
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GJn8JQlt6f7zV853u29/q29sTec4sx56ElYnqdHwJBnLd4Royt/Q+VuCGvmJgp6CynlyBIEC3rbpb0e9Orz6gR8lJpWeK5934x6RaGz20WzwITIr1epqSUN4kWilZDUEiFy5pJ2KSzJ/v5sCrydHZ3DWhDQPI7EdrcMxmCdOp5t8wvC45whjDbUsj/1Pu4hpw+lhJGgS4rGYwp5Qn0etKWF55QcOn/cA9PjDAgKtU/hu91qxjy9pGKkmmZF3fhTRbEvESjSS+sB+uWr8KnZS5tHhKB7xYbRIC9Vw3MH5tHghogX4DpClFbQh5do8QRIRM2Cbnq+oXjh7OmkYhhi5NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=;
 b=BkCtXjRQUn1PP2iatKabqxtK1k9EwaZsyzuUp4Yfl09ikcrFnhhg+ySma+IebeZau5nG4wZir8L3ta5jzAM9VnfRvvUwqolHC9GzZ1HH6rLxkHSxBfLRG3W8z4uDeQwIdUqY5ec+CDsMITcrQ0Mi8mGWFUbQPnxfauC9DtlcNBg4pgvMcNKMYxt9hXqa9AGqBfSWcU+TvZ96Pdar7UY29nbkekI+JGbFZyKGZF2952gsYWTNYALqm5FzWFmyYmm1XxE8nLoWmvJj7E263Zw538mcXzzdBHuDFoFf1zUQIPHmR5seN1mHbXkAWW7mOEIuOR0VTg5UimKcL/2V5/M9rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7mh3jLatI7xCob0wYQXB4RVX423ZaWPGy70YZPGq390=;
 b=mZiNI5LasnyknOh/sFwnk9OhNBPNiZav+briQGM/Fsy+YJiOo2ZtKr1Y/S1j7njdm+IC3m4mMET1ZpyB4P6TYD63eE7llBGetC+KtlPSH6brw6I+cwI0V2iwVp8oqwM+LkQUTDCopW2q3dp+vqRnKlL4MPDqmtBP2dVBnoba+dG+xC5mRljHPEolBqBJ2P5VUbDabTNLUvuyPEbBT940ItIlPuRRr8I93rtGA2tiOaISWGnaW4pfC1EgZ3k5t+ggghTpQy8EwxFn2Plyga7suar6v7X6bQmRj9mfiARLCXsOgHqc7N9xBG3PCpA2qVJhXc3sunJpg93z2cgYlBh/7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by DB9PR04MB11696.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:40 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:39 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:17 +0100
Subject: [PATCH v13 07/15] ufs: dwc: Export common clock divider and link
 status helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-7-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=2312;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=57mRVCXFULbF9J3ojzld6XFjdowHTR8TNJWfaDdXHrE=;
 b=yulgTFD7bGCqrWs9LRr9gW7d7AqDr/2ZekWDagSWRMiWLOvVIiM4g2DdRjmAZn2E/l2HPT9gf
 OT6GcO7PFhxAQwLoFjZPbGVk0HE/WS16RXt4wo6qSXBuTV4akD6hQiu
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P189CA0038.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::10) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|DB9PR04MB11696:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1695ccdf-81cf-424c-bb7a-35de3411e5ad
request-id: db5a05c7-dacc-41a9-22b1-08df576af4eb
X-MS-Office365-Filtering-Correlation-Id: db5a05c7-dacc-41a9-22b1-08df576af4eb
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|19092799006|366016|23010399003|376014|921020|10067099003|261102130727099003|261102123227099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|22082099003|11063799006|18002099003|6133799003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	vnx8uBMEipwPqqjO9BXxIg7WeVc75ZFf9dHJACCGMFxUE12RFVXMt8S8hyHy2ZrqXQwCNgX3Tr9U6b1HYnLD+M2Ci9fMXKG4ju1koNcSsXMkXMdu9gjRQxW/58WUMPh7bkJ+SNcE7WOuQ1LETnln1+ub9mBTPhjSh7uJM+YhyMzI2Df2SE6WufR+vdfQWZ85z3YA/j0HL6O/HK4sG2bMIIpw6VoYAJe/zDccC+dkJVg1KaTsoYVsru+cR1v6W2iAUraL/G1pWJxpbqQ77TpbOM1sRdgEExOP+D0VWvgb+6PawIcym4oeQTc6uUm+BeMPSJ4+GmOfBqR1yQF0y3hrSny6MsnrGag0M6bQxy4ibi5lhwrf/lbLLEDTIlcfoE4MwU3VgcR5mbNuat8MVItLSPuIppfWmK/wovh/3tHXLGqUkeTX4X4VNLRImF74sN/jk7WuTtX7JOR7zX75wy0mZzxEljkvF085kVEgrMw4vO1lzI9UB7km4v5KP+cnxi6tD9e2bIJO644UXELlwrZB7I2D+vFc/EpSZvAhz9pSfCqBwUr3TkAM0C8E9iGChlXCXE6zQU95oFAK65FG2wFdK92aGvDkQLf945Vb2DFtgViLyDcM92auZrDB21zjRRQhBmwjZhje6qFlkQqJar0PUww3WWu0xe7NE+JXdiuWYvlfyItRElpO/+ejxwRSD5ta8/2iKdRxsNuScGxEdA9I1w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(19092799006)(366016)(23010399003)(376014)(921020)(10067099003)(261102130727099003)(261102123227099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(22082099003)(11063799006)(18002099003)(6133799003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NFAzeWlDc1daelRFa3Y2UTRkeEsrZjcva3BQR2gveUdqN3BqUHFSVHpCdk55?=
 =?utf-8?B?RTZVUnlLNWFXTzBEM0g4TEUvMVlmWGRKd2xMcXkzUi9ZRE5GN0NZZjBQdVlB?=
 =?utf-8?B?SGhCME9PVDRKUlVlejZzK0MyMUZMSkQyRXZ6M2lJSUVZZXlkcEVRQm4vblp5?=
 =?utf-8?B?ZUtBSzVjSlFIZmV1V014UHFieGlWa0hsOWR1cm14VkRBN25RenJsY0Q0K0p5?=
 =?utf-8?B?Z1FKM2N1ckxYcy8wdUkvTWI0WFg3Uk45V045YWhJb3hkSjVOSEJHU0gwWDRM?=
 =?utf-8?B?WjF5aTFoWFJrcjUwbUtEYk9OK2RKaVJiOEZOdFVkQ21XdDVDZTFGcHo2U3Iy?=
 =?utf-8?B?Y3Y5QzV3NVVOTGxGQk9kNlZQc1Q0a1R2VnYvMHIzQ0FNV0xuRURSRmFPanVo?=
 =?utf-8?B?QzJVcjlrR01pSkhGQmNPYUFwc0tXRXZtd0d6cXpCalpFdGhRK1YrSkhvWDJQ?=
 =?utf-8?B?M0pGUXFCVmtOSHozMmM3cWk2K2ZVWVliYzFXbkxKakxRdEtaNEQwUXFTL2Nm?=
 =?utf-8?B?bnVLOGpDU2dCVmpyZElYRnhlMmZPM2pVV1JRa3NIUUtOcGdNNCtkV3NuQisy?=
 =?utf-8?B?dXVLK3h6RGJYckxicW1OaDFkK2oxMzF4YUw2UlIzd3Zmd1AzUmdCQW9BRmdT?=
 =?utf-8?B?TUVVeEdScGRGL05OdVNkZ0xxMG9meEJaMVh4WDBjT0Rrb3ExK05reGJkcURQ?=
 =?utf-8?B?bitWUzdpYlVIN05iZVQyRFBzSGdOS3FydGJ5YkJhREtCdG54TytWd0J1dUt6?=
 =?utf-8?B?TDFpRHpiRFlQRTd3N3hwMHJTWllPNGZhd05HODAvWmU5aVRBbDdVbVZIUENH?=
 =?utf-8?B?ZVRVUHJDREFCbzZacFRzamVOSW9hL1RtRWRaVjlTT0NLUVdSdmdPOVZCWGE3?=
 =?utf-8?B?UFdJSEZUS25YbkkwTzlCWXRqY3ROa3JUN2lneG1LbjljVGRSUFpXa2tTdmg5?=
 =?utf-8?B?dHNuWjRtM2Fnb2pOdWp1MUxNY0puKzM0S1dFUnkzKzkrY1VvT0RNTG1CYThJ?=
 =?utf-8?B?bUlRanE2TXAzSlFyR1BET2JuZVlMaUU1anQ1RUhrZ3p6TFhSdHVETjY1cUR0?=
 =?utf-8?B?L3VLVTNyaG9hcWtqTmZMcUJMM3dRVmZVZTBMM3ZUMGN5b1I4YTdCWkhOWDdB?=
 =?utf-8?B?Q0k3OXB0TE1hVVJSeXdSS1dhWTh4UkdhK2xVVG9tcWE3NnlpbVJBVEVtK1J4?=
 =?utf-8?B?Y3N4MHZvUFVPVUJzTFBvbStFbkdRZlpva0Vna1kyVTJRRDFNdkpGUHNqeXBp?=
 =?utf-8?B?UklyTnNGMEdOcXZNbnFQbXRNMURKdFQ4K0Z6a1FyRUtOanh4RWE0Z2REejRI?=
 =?utf-8?B?ME4ySm9NRHF4RlNmbjdSNGZnbC81cU9Dak1mQ2VtNG5PWVJSK3FQU1JMT21N?=
 =?utf-8?B?dCtYRnZ5SDRZSnQ5b3AvcCtKamZrVE1iRzRsWkloQngxeEw3dFJ1NHJrSjRC?=
 =?utf-8?B?UXZLdXBTZUlrc2hxWkFQVW5yWFJ2aTBsM0xSNDFKaVF4eUJkblNseGNQaktH?=
 =?utf-8?B?blhBd3dMcHVDZFRrY3lSb0R0UFVrSjNzdHh1cE5aR1htVDZ0STA1bEpCaHpj?=
 =?utf-8?B?eFVhZk9kUHdQKzJXUUV1M0xyaDlIdWZUWHRkUlJKcjJHN203aUdjYi92ZVYz?=
 =?utf-8?B?dmE1SWYyWlVpNitFOTZFeVduYm9LVHFvQ0dsKzdhRnRmaDJQRnMvbmY0L2hY?=
 =?utf-8?B?U2NRdlN3RHlkSFB6MlE4NUZ3WUluTDRYeU9lWmNicnZCT1d4SnltYkxHdVVL?=
 =?utf-8?B?amRQbGxrNVNlbjVCd3RLWTFrSlVtS0ZsbmF6UVY1RGEzMWo2L25SOE0wWjM0?=
 =?utf-8?B?Z1Y4cWF1dG82UDgzWkVUaEtXalBzMWsyd3FyRWZ5Mzc1aG9aZ0NpaTFVZlFP?=
 =?utf-8?B?UkRMV1liVkNjV2ZQODJmdzMySEhDZ0ZkSjEyamRjKzFJT2JkMWZjNVM1NGNs?=
 =?utf-8?B?ZU1GZ1hsbEJNTGNlZjN3eXQ1M00yMHdNanRNRUhLZW50dDJzcTFZMXVRdFR4?=
 =?utf-8?B?bDZlRHdMNU84dlExT01mWmlncHA5ZTNFYW1uSFB2enYxSzFjaGwzMzRPb2tM?=
 =?utf-8?B?M1AzcUtvWWxIbFd6ZkxKeEw3T0kraW9SZkxWSlBoek1pQ1p4cDRRaHNNRE1W?=
 =?utf-8?B?V0szSDljcEpFOC9mUmU5MUdJbW5Hbi9Oc2FSWDUrcWlUYmNuRytnM2VNMUhT?=
 =?utf-8?B?aSt1aFQwUVJ6aExzTGdEOTczeVRLZGxTelVSUE1RQUVYYi9RVGNRSFZoOHFz?=
 =?utf-8?B?cWZEZkVTUkM3dzJUR3p6QjJrVHVTTGpubmdKNzUxdENaeVFLVVJieEVNVWFo?=
 =?utf-8?B?QmQrQkZhenpQbjFHVy81R3JIOUlFRThOb2Q0NWlJMWExMkROWGJVT0xGKzBq?=
 =?utf-8?Q?VJUgTDbbIanlGJiU=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db5a05c7-dacc-41a9-22b1-08df576af4eb
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:39.7745
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v0GdNEx16siO67eNbkEX2cQUCYUewOZP009heeJtjq6naWok2GckcCeacrWv1MrWmf33E98PoJF6PQdRakOFuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB11696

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

