Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373369;
	b=eIYifLWowkNPOZBZLq2Di5rmDr+sKBO36o4IY2j8CVG+S97lf1ZdmSA83tlSufmUi6UZ
	 Fe+cT4VTzxK9D9gGc7E02zGg21SxSetmMPFDBQGJeHm0Dni9dLUChkFIprv/yqROlZi/l
	 0CgdUCBpoWM7MhMq7AbFNRSWJ7ZYr7CLMtBLuQncU5FUp1mNmwqX0lcmIKWvo+9SQVgWW
	 AOXYdotq/hsA5bdP33nrj1PTto5yIAcCc3gTqxDPVet7R6ow5QxW8lDTBknBSw7GoA/lp
	 837+0oB3xLlXaGu4NOcm7XHVePBrU2TpHd/e0C+PkUMTxvQNIDK/D66jkMBBBVkRY1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373369;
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
	bh=rI/sbJOIqkkSG5JmatNrFm9Fy6a04rclf0NJpOlzZcc=;
	b=E55Q4yVqAmziGSWz/OfcjryfsZofZlYH7FU5wWwgAgwq7c/056lfXrkfbOmxYxKTLJ1w
	 el36gNI7h00oKqW/lrWcbFnqJpIcHTFyxex5t7c9bsHZQIV2B3ebu6YEcnNauTNwACWhb
	 NmlLSMw20/D9UBnRYgL1kEjkR0c8P0zMuDyVGIrbQmKnjThoPHAClJoEKRXjoQtBdN5rc
	 hHHkydYUAP6t/ItFcrh+lFR7R5uQuU3JDl0mePwWYv/f38lMHMXGWSbfndhGNauY4Fy/+
	 c7xupY+kw19QivnVL+IFUNld3s1m3ghP5RSE6qBvj37+qMi2hZRpycHSeXlHi+WeW1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MCvzm1Vl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.1
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011001.outbound.protection.outlook.com [40.107.130.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44CA60A2615;
	Fri,  4 Dec 2026 08:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44CA60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MCvzm1Vl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8C/m7+gmBxteZnUbDfHieFAp/T+WsC9GWFQkAi1zurpSlI0MR+t533q1MSdJyq1Gn5odL26/sTqZIeJt2Uau2HlOG7fiHSCCHhYb69nADD07QIVpUMacuejiKkwVDVncKSlc66uNkR5ZbDJQzU6EQVtRCrCzCwN6eRGsp+eo2WgWxjeVppjPO3EcH3+PvM4qlQzS9BHKvfBrVab6iQdwWkE1bELMO6glJZaPvcf09BGv3ElVGB39C+U2Yrby3NJT0o6jP5MwHxYaLFCEhMUwzlG9nK53DMb8vJvgEMeIG4LW86DtFFglgSsId2qpq2TLCy9Q1SulGysrdkCZlQYUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rI/sbJOIqkkSG5JmatNrFm9Fy6a04rclf0NJpOlzZcc=;
 b=jNSs/eMzuLNEVira3DLvc5hInQCDUiTw3ZRNA8UK2e7XlyxR7N85XAzeHdCZ6FXApe/IbRqz6FHHD9OYKTzOTas7p3UwEzI/iHWtwnrqJ9htO3VfgeO5llgcHxrm9m6bbJUMSrBxQFmWQnoz/165MU3zDO4KxlgIb7L/opcrRcX3irlVpV2zxtnqUyVXaouXYKJIPXRpnP/APXafO85n9I8kk6mN2uVxW5RZWkZC8J4AVv7BWQ3ipPUn6LyC9ttoIhlicZw9zhfOigBc0n4x11qJPgRrMmBQxV3Gf5bZEL75FGldTri8ATuMvnQ0y0+VMBR2HF6r7giNVRsB7xS2iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rI/sbJOIqkkSG5JmatNrFm9Fy6a04rclf0NJpOlzZcc=;
 b=MCvzm1VlamCybEs4LzHAVT2gPA1iLvKLXo6r+2bmSFPlfKsNKm6r1tN38+Mp6HgpGhKW9bhKann437640/cH9OtSTTHlQ06lDgycMS1TXfUPHNKnqHSvPSya/FkTxBJ6GhvjJAVmOXBqav+BM9S4N1D5UrcPgBH7xUQn5XPm2DEgt4j0oS7OXOjrwyhFFkpR1wFLezFjKKaI0tMGRkk0zhtUeYC8CW6L6gC+WxLHRj1YRw/l21PDJFotQcuIHltVvw0MyKZaSFOb/OmxYIL3c2XkB4gL/8Z4AaKFPZrdCY2dgJsKrThV+x2eE5Q6LlBFwXDkpxoG6WR1OWOwFqH9XQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by AM8PR04MB7859.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:36:02 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:36:02 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:19 +0100
Subject: [PATCH v12 10/14] ufs: pltfrm: Add a flags argument to
 ufshcd_pltfrm_init()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-10-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373342; l=7753;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=uqwIomSzy0PEvlFV96Px59Ss9lbqTn7kBdME7ujSvaY=;
 b=FfUd1XqG/BlvuC2mUvpqWv+B4OoY0hzfLIGtUH9HnZVuQ37rcfH7hu4eQi6jnqERRW1DppRsP
 aTusvHtA/aAB8ektBzD21P7lzzkJAuT3m95IkRTn4rBERhK40vMFaRf
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0069.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::9) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|AM8PR04MB7859:EE_
X-MS-PublicTrafficType: Email
client-request-id: dd8d5b8e-cc0f-4051-9471-29b9ab1ccd2c
request-id: 2f14565a-a455-4ea9-8f21-08df51e1a14e
X-MS-Office365-Filtering-Correlation-Id: 2f14565a-a455-4ea9-8f21-08df51e1a14e
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|7416014|19092799006|1800799024|18002099003|22082099003|921020|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261102123227099003|261102130727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
 4XgD0WSkNAIYCFpzguaFEy1WG3SHZWP/PbU5Rqpi/C6G3okZEV2fhqbQ6R7kiUL9pzVMjcx7+Xeycro//HlJzbAnB9NydIg8frCiqEsgLYtFxM7NuxFGkbe+2GcheuivP62a6nPpK8PUBxlnO8mZxdwTbkJAxmBQBpay1wgtXwf9nzTHXMWrcKXlBHPzrZoA+FJ/W744BEGIoApnad/Vq0UZVWKSt9HDsjb2cEdRm/14WLwoGGdZE8Z04gK+nqTsmqdyfyo8VVzm+HkHEjnLKF0Ac4AyCK5uNaRthPvkmVBJsrQFV3CQFmHoVepzUZpJd4/ckp8uH3fp7DVHizr0MkCqbhwxAuQQ0WC1Qw/mmXavo8Lj3AlSB+UJFRe3sOhJ8p19HJbOf4L1dOpfHdoyMxBsYHsDPXWsHxwLTnFMz6dBc8P/fv+hhEUySQXjUJp4Ois+mWL6HKdQ5phCsNAB1e74ZdFVPv9b2OrFZ2A6gBQi8g/5qhUMInPDSet1yKBwmKXN3TUFieoof1u4s+19sMyTzyZy/Kx3zZ3zH0dKgAHysholqnTjZWBZ1NUeOGROXRYw0DXiY8ZYuV+ZVdG+2qYENDujQ2sP+shDhMZQc6q5GVz+ImhMTMCi+c1OBwZO1BSrvPtTRw4C7dvhfRa41MkNJ1eF9KMXeRPlMSSUQzpZQw7wUfa62ywpudWft9JgmBVNXGqJwfLSR1ixaHVzPw==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(19092799006)(1800799024)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261102123227099003)(261102130727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?U1J3eDVmLzQ3TjBKRkIwem5hQTMvbmJrV0x4aUhFZWE1TFZUTTJMd3Z1THhr?=
 =?utf-8?B?VWI4Q2Z5bTJIN043Z0tkTTVXdTdBOEI1S09aNXphSlZXQUxlZEtPTlBOMWll?=
 =?utf-8?B?SlorcGpOU3VkUFkzZzFQTVVoWDh1VzV3NUV5bVdSRGczOGhNempnWnZpZk5O?=
 =?utf-8?B?VXNIclo4cXFpSWh4YUZHdUdzWXR6U3pveEl6dlhZZnozTVo2UDFGdVY1dEJK?=
 =?utf-8?B?RXRaZUVtbnZKTXhLZXVmRWZueU1vMEQzSXl1Y2h1bFQ3ZWEzdGl3Y3NJcmZN?=
 =?utf-8?B?RUVraWYzemlIWmVHWEVLUkJJRXZ0Ly9DWW5FaVFzdHg2RTk5eDI1aFVkcjh1?=
 =?utf-8?B?QWxQQXd5Y0xrbFc1VUpzMzlpZTBzVGhjY2JURFpLSTlzbzBqdXc3YmpxVzNQ?=
 =?utf-8?B?b1UvcXlsaXdFOTFKRlBFdWIxc1FkQS9GMXRNNE5LMjFBcFBEamg2ckdYbDI0?=
 =?utf-8?B?RDV2aHRnYzJDUDVEd3BoZVNXbTczQ0UrTTZZUXhSRi92V2RFV3NXTDZOc1oz?=
 =?utf-8?B?T1FRZzhGbisrdENyeE9TZTVZQnB4Rjc2Z2luSi9FWkZleFByanV6aDNPYW9n?=
 =?utf-8?B?ODlFRHh1K3U5NkREclB1RENNenp3eUNlZjlmUitndGo1dUtBc1F3bCtrMzlI?=
 =?utf-8?B?WTFZN05lZHFuWHJnd2FhTmx5blpNam9RWWpEaG9oY0ZlQzU2M240R0x1WExG?=
 =?utf-8?B?L1pMT1NxT0RMNXMwMHVpT2h3ZmNRMjVWY1ZhQ3N6OG5EaXV2M1gyYjE5WWo2?=
 =?utf-8?B?UGR3Y0h4bEpucGRJYlJMV1JtOGlwMUNiUFBLRkVCalZWa2ZBemEvS25GUjA1?=
 =?utf-8?B?NXF1SUxTTWluMUhqc3BZOThnaXp5VFBCSHNCc1I5ZFhjZzM0aFNwUXBmVkxz?=
 =?utf-8?B?bFVLRS9UWlZCbmhZTnROMHU2OS9sSzNXbkg5SWlrV3M0dDBYRWtMVEltc1lO?=
 =?utf-8?B?Um5jcWFBR2dRaUJtQUxxQSthaC9ENjc0eFRVRVlqSmtMcDhHcWRRL3hsSlNW?=
 =?utf-8?B?M083SnJaTlIxUHhpWUNibnpkSlRLcndCRlFTYThOMDZoWXN3VnRiTkJvbVlz?=
 =?utf-8?B?dFA3L1NKNTBNTi9ISkxza0tVMzFCVDFBKzlHSFAxYWxiUUNYSkJCYmltVXBY?=
 =?utf-8?B?UEE0UmR3bUh4b1ppTTd2bjRvdlcrb3hRRDYzMnJ3dVY2T3c5eWxyUUdjMzBw?=
 =?utf-8?B?VEtSREpZUmVDTnZaVGtWbGdtQVJpcGFLaVVGK0JRM2tmSzBQaGltRFVOTisw?=
 =?utf-8?B?UWNTd0doWlNuSHZtZ0lOZ3RsenpOK3RUajFQbGNGTGRlVDVNUE9BUFQwSWRh?=
 =?utf-8?B?aHZUZlJqd1RUQzFQU1JhNGk2Y3hEUGxMMHo2cHlTSE5tZFlrY2k3cUdCL0E4?=
 =?utf-8?B?UEVTN2htZ2RIcVdsOGdmSVF5NmFMZHVTWWNVRDdRSjZ1cTYvZlVHdjIwN0VD?=
 =?utf-8?B?emUyQ0NBMUNFVTRDRkNzTnNpYUJrSi94cWJ3ajB1Zm9aMjErSHhNYzI1NDZl?=
 =?utf-8?B?cDFxS2hsdXBHYUhHY2JDbDFBcDZjTm5RTVBNbnZPREpWNUgvdmluWFJmbitx?=
 =?utf-8?B?cjczL25oRzdHdEZGSjRDb0xYSkdpU2tCVlB3Q0dDN3VQRDRsWS9XcDZ4VU9Y?=
 =?utf-8?B?OU5maFRyMmZxWENjcnIzSVVXWCtnNm5xemNYZy9MRmdlMm96RzVDQVZJdmUy?=
 =?utf-8?B?M0VXZ0o0TFY2UlJCWXhhelJtZHJqT3VVRmtPYWxYTkdSTDdqckRySVVEelZN?=
 =?utf-8?B?RnlMQ3lLU2lKcHNBRDFXVkoyOUhDZWNLMFlnRHI1UWJ6M1BWeUttNEhVb21Y?=
 =?utf-8?B?b2V0REEzamd0Z3hkNFhoaW5uQzhFV3Bsa1pYemEvTnlxQW1OZ244bHZOcVdF?=
 =?utf-8?B?TnU3WHpRKzljdjBWUnhKTE1HSVVIUTNXRzdlb1hxclJnbkpWaWh0aVdia0sw?=
 =?utf-8?B?UDZVV2NiQStjblV5T1VFTnIyZEV4TmxFSlY5QXRyc0RXRUFSWDc4Ulk5RTZa?=
 =?utf-8?B?ZkNGTE9FSTNHNGlScW1NdFlHWFNUWXBSR1FnWlMxdW5ZUGd2c3h3anZaL25x?=
 =?utf-8?B?V1doVTR6SjZqS2NtZHRhV2FWT3c1TkE0VE1WOVRDbkpJcS96ZFcwMkFEVUVi?=
 =?utf-8?B?ckZhRHcrdnN1a2tKaG1oR2JEdDFsOUdNdTFYc01jb1p2MHVuQURWWkRjdlBK?=
 =?utf-8?B?dUdyalBGdjRUR2VZOHpIZWp3b2pIZ293Q20zVUlTeWVaZE5DMzJmQ1dJd0Vm?=
 =?utf-8?B?UnNVaGZxUzF0U3gwMFl4WkRzR0ZKYlQ1ejVzdWpVeDdTUlJFS2lIWmNubVB5?=
 =?utf-8?B?UGFXRjZPb3NJQzRpRnNlTTRWM3p2MWpqSWo0dXczRWJUWi9pZVhwVS9qcVhh?=
 =?utf-8?Q?POiOBSRgX9sbkcNI=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f14565a-a455-4ea9-8f21-08df51e1a14e
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:36:02.6660
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ua+Gc2gnK6DRrxAypGPFY65sK/htcQqox7IvyzcWvB3T+hpEl6gXfX4MbqiP8gk5ob7tI94a84mJO/1pRzj9rg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7859

Add a flags argument to ufshcd_pltfrm_init() so that glue drivers can
request optional behavior from the common platform code without
affecting the other users of the helper.

No flags are defined yet, so all callers pass 0. No functional change.

Assisted-by: LLM
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/cdns-pltfrm.c        | 2 +-
 drivers/ufs/host/tc-dwc-g210-pltfrm.c | 2 +-
 drivers/ufs/host/ufs-amd-versal2.c    | 2 +-
 drivers/ufs/host/ufs-exynos.c         | 2 +-
 drivers/ufs/host/ufs-hisi.c           | 2 +-
 drivers/ufs/host/ufs-mediatek.c       | 2 +-
 drivers/ufs/host/ufs-qcom.c           | 2 +-
 drivers/ufs/host/ufs-renesas.c        | 2 +-
 drivers/ufs/host/ufs-rockchip.c       | 2 +-
 drivers/ufs/host/ufs-sprd.c           | 2 +-
 drivers/ufs/host/ufshcd-pltfrm.c      | 4 +++-
 drivers/ufs/host/ufshcd-pltfrm.h      | 3 ++-
 12 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/ufs/host/cdns-pltfrm.c b/drivers/ufs/host/cdns-pltfrm.c
index 3ef62acb04fa..f6a19a5d7f14 100644
--- a/drivers/ufs/host/cdns-pltfrm.c
+++ b/drivers/ufs/host/cdns-pltfrm.c
@@ -292,7 +292,7 @@ static int cdns_ufs_pltfrm_probe(struct platform_device *pdev)
 	vops = (struct ufs_hba_variant_ops *)of_id->data;
 
 	/* Perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
index 454ac88c357d..5ac1bc8ee7ce 100644
--- a/drivers/ufs/host/tc-dwc-g210-pltfrm.c
+++ b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
@@ -62,7 +62,7 @@ static int tc_dwc_g210_pltfm_probe(struct platform_device *pdev)
 	vops = (struct ufs_hba_variant_ops *)of_id->data;
 
 	/* Perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index dcca6be5dad0..061666125fa3 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -444,7 +444,7 @@ static int ufs_versal2_probe(struct platform_device *pdev)
 	int ret;
 
 	/* Perform generic probe */
-	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops);
+	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops, 0);
 	if (ret)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", ret);
 
diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 265e01467a9b..c96ebf12c218 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -2137,7 +2137,7 @@ static int exynos_ufs_probe(struct platform_device *pdev)
 	if (drv_data && drv_data->vops)
 		vops = drv_data->vops;
 
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index 5217e2e294f8..8537602a594a 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -528,7 +528,7 @@ static int ufs_hisi_probe(struct platform_device *pdev)
 
 	of_id = of_match_node(ufs_hisi_of_match, pdev->dev.of_node);
 
-	return ufshcd_pltfrm_init(pdev, of_id->data);
+	return ufshcd_pltfrm_init(pdev, of_id->data, 0);
 }
 
 static void ufs_hisi_remove(struct platform_device *pdev)
diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index 7691349c502a..2e1992e0125a 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -2438,7 +2438,7 @@ static int ufs_mtk_probe(struct platform_device *pdev)
 
 skip_phy:
 	/* perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops);
+	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops, 0);
 	if (err) {
 		dev_err(dev, "probe failed %d\n", err);
 		goto out;
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 979d223230a6..301dbf4f5d88 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -2974,7 +2974,7 @@ static int ufs_qcom_probe(struct platform_device *pdev)
 		vops = &ufs_hba_qcom_vops;
 
 	/* Perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		return dev_err_probe(dev, err, "ufshcd_pltfrm_init() failed\n");
 
diff --git a/drivers/ufs/host/ufs-renesas.c b/drivers/ufs/host/ufs-renesas.c
index e418c5878038..4267202185d8 100644
--- a/drivers/ufs/host/ufs-renesas.c
+++ b/drivers/ufs/host/ufs-renesas.c
@@ -535,7 +535,7 @@ MODULE_DEVICE_TABLE(of, ufs_renesas_of_match);
 
 static int ufs_renesas_probe(struct platform_device *pdev)
 {
-	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops);
+	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops, 0);
 }
 
 static void ufs_renesas_remove(struct platform_device *pdev)
diff --git a/drivers/ufs/host/ufs-rockchip.c b/drivers/ufs/host/ufs-rockchip.c
index 8ce6534a73de..600460aa118f 100644
--- a/drivers/ufs/host/ufs-rockchip.c
+++ b/drivers/ufs/host/ufs-rockchip.c
@@ -253,7 +253,7 @@ static int ufs_rockchip_probe(struct platform_device *pdev)
 	if (!vops)
 		return dev_err_probe(dev, -ENODATA, "ufs_hba_variant_ops not defined.\n");
 
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		return dev_err_probe(dev, err, "ufshcd_pltfrm_init failed\n");
 
diff --git a/drivers/ufs/host/ufs-sprd.c b/drivers/ufs/host/ufs-sprd.c
index 8c0a13e95556..fbd53cc4d3c8 100644
--- a/drivers/ufs/host/ufs-sprd.c
+++ b/drivers/ufs/host/ufs-sprd.c
@@ -415,7 +415,7 @@ static int ufs_sprd_probe(struct platform_device *pdev)
 	const struct of_device_id *of_id;
 
 	of_id = of_match_node(ufs_sprd_of_match, dev->of_node);
-	err = ufshcd_pltfrm_init(pdev, of_id->data);
+	err = ufshcd_pltfrm_init(pdev, of_id->data, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/ufshcd-pltfrm.c b/drivers/ufs/host/ufshcd-pltfrm.c
index c238f6073ad0..f8b2d64b6b4b 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.c
+++ b/drivers/ufs/host/ufshcd-pltfrm.c
@@ -641,11 +641,13 @@ EXPORT_SYMBOL_GPL(ufshcd_init_host_params);
  * ufshcd_pltfrm_init - probe routine of the driver
  * @pdev: pointer to Platform device handle
  * @vops: pointer to variant ops
+ * @flags: bitmask of UFSHCD_PLTFRM_* flags
  *
  * Return: 0 on success, non-zero value on failure.
  */
 int ufshcd_pltfrm_init(struct platform_device *pdev,
-		       const struct ufs_hba_variant_ops *vops)
+		       const struct ufs_hba_variant_ops *vops,
+		       unsigned int flags)
 {
 	struct ufs_hba *hba;
 	void __iomem *mmio_base;
diff --git a/drivers/ufs/host/ufshcd-pltfrm.h b/drivers/ufs/host/ufshcd-pltfrm.h
index 0a18a8aed94d..0dc48c8d89d5 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.h
+++ b/drivers/ufs/host/ufshcd-pltfrm.h
@@ -31,7 +31,8 @@ int ufshcd_negotiate_pwr_params(const struct ufs_host_params *host_params,
 void ufshcd_init_host_params(struct ufs_host_params *host_params);
 void ufshcd_parse_gear_limits(struct ufs_hba *hba, struct ufs_host_params *host_params);
 int ufshcd_pltfrm_init(struct platform_device *pdev,
-		       const struct ufs_hba_variant_ops *vops);
+		       const struct ufs_hba_variant_ops *vops,
+		       unsigned int flags);
 void ufshcd_pltfrm_remove(struct platform_device *pdev);
 int ufshcd_populate_vreg(struct device *dev, const char *name,
 			 struct ufs_vreg **out_vreg, bool skip_current);

-- 
2.43.0

