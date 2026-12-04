Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373351;
	b=J0/jKF5V2YqgU3SwZln2EpPhI05Zc/iFbSY9Ho1mWQ/cRbJO4kzsi5Kvt+waQnmGMZ6F
	 K+3UsMIDBt0G0BDKSlZDunMbFia4aqPQ+N+JZwYww+y/FMH5YIxD7vwIdX861Jenuge/i
	 9rnZ5xIJfkSQn1dllMWciC7GszJwlQr+iDJUT1GzPxZiw7YTApzCwfQVne8dAltTww7Ih
	 z/V6taYWQ8uupL+xmumIFSTMZa1EI6ZSrArKgMMAPX2h4+wGa+v8JtwUwC2x4hL4CV1H+
	 LjnW9kFROWmH+UBHfYYfuwXrZUeAzS94ue9wpvbbHVU3c+jYl11txyxxhLv/SmNH9Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373351;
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
	bh=Z02KDDwd12LB7N3DdeCll57zs7fGeHNaXmq9eyl3SBY=;
	b=X+63SAYtKG+Od90XdmTQ89yhiONV6FLt9v2/S5fgYPlVwSf4lTeuptN9Q+nGUFrgh6B0
	 oQ2ttBQg48JgWmlHj9HuLQJjN3Cq/p0erhBjRy4WEf6m2BEx8whUqNSkJ8X4+kF4HNMnK
	 L8CEpV+2rLL7HDPa5BzHpRAeTkE8RoR8cxJj90yBwp4aEpbBelAH9LY1N7tGBadDe7HJQ
	 wEhws4d0H/k70lsf4WuW255bhr5SfbfWQgGONzrmSOxx8rjL1G+GOG13qNZKbBNpsB29h
	 3hpxGiasMoCgUenQLb9xvWZi/pZWM7tdn/wZR/rLJ9ttRR0p5YADGGIddFDCV75HiSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bik1U+HD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013064.outbound.protection.outlook.com [40.107.159.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3978E606A332;
	Fri,  4 Dec 2026 08:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3978E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bik1U+HD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oFuK/B1XQp8jJ3SG/bZLvrtAiTLm8baHVhcZQ0xdEvq1YxxHnGJnPmC010Ie0FimHStlj2WdC3JaZZNLK2rBUslr9ngO2Lz4b0Q5F8f8hyo4qm14YCQb3m7EBZCKkIqagr66hAEwBlx7adrm7TL+12o7WFljIGA9NQ4T9LMjmjlxRswINK6x8zOKI425TojQ1iIh8hEshdD+3etp1j3dyk/GDLoz3uEiZKhsXzEGcpGS/NLAq1uFTN7rdQ9RvTd3k66JobG4U5KwrwqefRBEfx94DSU53zlU+bVwfdoPZJm5+TuIqAYNuOnY8sE0noaZb6szcUSOibgEh6NOfo4sEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z02KDDwd12LB7N3DdeCll57zs7fGeHNaXmq9eyl3SBY=;
 b=ZQcsH0SCji7sB688/1tn8t55x6wVOJZZHPzvhEkh4pumeXwuFFC47z/lRid6t9ySunTr0M4wl91jH22HPBeYGkX+2173yuwsqDvVNTneBQWmhUYzA8paBMs6ew4sSQLnOdqSF6rWmdkgGg5RZ1vXHslf0kX50NNw/o9twNYjwHKY6oWiNryiw7bhBvK3lpnID3YIeXzmKtawt/rZSY4fP1ZyVwgYVy69/0aJjyBiquu93GY1ObzIh8a/hA6Ogt8k8U/i/kzwr0JGdPQaB9W1HEXi3Q7LrBRTVWwQP6eH5R4UTk2QySZQHSgfMMlJFj0yE2oyH7pkOu/uO3i7xNDHpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z02KDDwd12LB7N3DdeCll57zs7fGeHNaXmq9eyl3SBY=;
 b=bik1U+HDISHYKtVZtYj/41GwcVxztOxkqR2WPwVrPnJ0MJku6U396mKHKri5ZkZ3zHsuDm5EeTGx6lQqyBilCu4iiI94nGhlVZHcSjxQ5tAQdVUWIxalGUT3nfC7o7rTFvGcrr4qVM/5TY8Hg17abmUdyYP44i4MewkitsUf6/EmAk1jrgWXacAzTtxHOTp9ST4wPHTzVAakRHPl6tRgVlMo/VFXaETqgBk2RHsx4aIvHdx8CCRQqYY6YI8/ARWqc7NNfU2m4NjicIjMNBh+CTyc5Ui730LKYvOGjpAjDn1Zg+9fTbSI6PkIRQZURMg0Q80dwy9kH5wJpeMatz41KA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by DU0PR04MB9670.eurprd04.prod.outlook.com
 (2603:10a6:10:31e::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:35:47 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:47 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:10 +0100
Subject: [PATCH v12 01/14] ufs: core: Return a negative errno from WLUN
 suspend/resume
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-1-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373340; l=1602;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=gmKvJS5ja+qFfQcSHziMGUUrnqG+N63YieA9XdI0orI=;
 b=WFCjqszZmHaO8CWFxpvKrVTOz9LAcR9LKbSZptFS39L4A9djsX4nHFhyLWMtU5A3TpRjXohkO
 mswrw21nq1uCnZBqnAVF1jFCTwoRoQgswFdDOwCRlwbskpDicjk8KE8
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0035.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::19) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0042a9b2-e07a-4435-3819-08df51e197f2
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|7416014|18002099003|22082099003|921020|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
 dPUH2DGcpJhCO+g8+NUfpr8CzcbJmu90rt216g6hZiyNzNbjJdIUvL1Y3F06mborFPHqeKcuoGjbSWS9AFXN/ElCNo4hYsARq/pZX/8S6phVZFkyvADJDDl+jg88h+DByZA6OLaZp+R6ldCekXA2b4EeA4Wuep5eP2ZYa/oSBOBT+qOuNBc0ILWf/MVjIveEsoQfvgYfACsiZYZT74TlBJEJ4I2tJGKJoWDryPIC2kyBbpjPW/3+DXkqIq/15V+6KLud/nzuNYKVltf7xk2o+5XuP2TwG3Tkxf13VOY9A/5UozzwgA3ODmoP1Lk2D3nY1fyEZpYYOmycHOH8ge+YvB/L8h01FYdOPkgT3yE/Oggf/MLKDBADufCKHn52blt2aB6iOHkI4R8W/40F8oI4UbWU1HNXC1Wp9g7wRWSEV+ZP7s1g6A25Z09Qb5DEf1/JMK6eRy+F0qFt630gluILkGq6l8oZjG/siH0/1sL1e4wrdZIpI4lntHZcYgMmD/2SJZFn1mkJkqfCwGJ8uIRdtMPKFV6EkU2fLI3646625w7ggXpFM/Umy/LcV1ppqzCVeRV7RCqm7cfzYlqWZrxZMpMsc+HvjWIPARP3EvsLcCvSXZF5fU0rWjmTnLv9OKKdsyR8nfT9dHLXOoa+DcuSZp8KaObFtqCJIpgvr+wXD4N5Z8fHYJvMCPA9PlKzSuHW4ImnI4eOZKFxwJ4aCOxmLQ==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2PR04MB12558.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?VnBJL05PQmVqYStVT0hUMXlhZW1wR3hwdGZPRjZUbUZnT3R4cTZEQnlhWDdl?=
 =?utf-8?B?eHhobjZlTVpLYndPdmxvb0llaEVOK3hBdHBGd29hUmRVN1c1Q3YzNER5VGFp?=
 =?utf-8?B?eks1SWdIQjR4dlF5bzVjb0J0TDJKbUtFYjlWT1BqT3NUS1JRUkJIVERHQkZQ?=
 =?utf-8?B?bFJ3S0UxSnY1ak5lZDRuM2c0Z0Q1Q3pMdU5NeWRvZWQ0QkpUSW83KytmSU93?=
 =?utf-8?B?L3VlVm1zaGdqdlRIR1lSWklZa3BvWENDVWVmbHk4WDV4KzkyZjMrWXJNaHJH?=
 =?utf-8?B?UW1pd1d1RHliNzdkcDhRaUo0YXpwUDVWL3NlTFM4TEYrcWlnTTluelYzMkRB?=
 =?utf-8?B?T0ZpTUg4aERrRGZPelcxRWsvbkkva2JVL0JuTWNBUVhzZ216T1ZPMlVJYmRa?=
 =?utf-8?B?cE0vYTNrVVRWVDV1ZnEycGFrdHRFR3Z6ZDIrMDBwV2hDWDZCdERQMmxISmt1?=
 =?utf-8?B?ZmRpazJUb2EycDAzdXNPYXRmRVk3MXZ5c2pQV09nRDdDNEpMcFErUzgxSmpG?=
 =?utf-8?B?ZSt1Ynp4b2U5YWpRNEZmYnNFUW0xWHNVaysyZmhDRSt3TGROak10WklTZWFP?=
 =?utf-8?B?azdNTytEVG5kMGlOeXhKcWxvdThoQldvRWhrcmpPWC9kN1ByYkRpTzh0bTEz?=
 =?utf-8?B?TlZ2OERuczZGK0lmUi91MGg3Ui82TXFCeFNDeHJnSWlzdC91ZkNVbXJydDd1?=
 =?utf-8?B?VitBSHNRZTFyZG1jMlVEbVYzc1Q5N0ZjT3l3L01jdVdBNU95OWVTWDN6cXYy?=
 =?utf-8?B?WkJpdlB2YVVnZnkrNlIxdFoxQkVpRDIvVjRIZzVNSktkMDA4bkZ3dVJ2bEl4?=
 =?utf-8?B?MHRyTy9GR2Z1VGpTdy8vVnNBMU8zNVhiQmhYRUZSNUl0Mzc5Y1JCMGFuZ3Ba?=
 =?utf-8?B?U1o0RFB3ZmlsY3R3WjdBYmp2N1BpZldUVU52ZVlyU3F1em5pS05hOVgybFRG?=
 =?utf-8?B?REE0WlBiVk8xZGdFdUJWa3RiUGNPTzdtWVJBTTdoSmtGa0hBS0U1M3hacGtB?=
 =?utf-8?B?YzJQZng3dVo5TUFNdGlVcjNTaUU3VzhkamZhK2oreHRsYlFSSjdCeEFjU2hy?=
 =?utf-8?B?V0d2WjdCdFhnQUFiMERKM3EybXA1bUpDRlgrL1VTdncwVCtpN2swdDlJMVpn?=
 =?utf-8?B?aUUzVlZzMWdNRk1EdGpoY24rb1ptQU5WQlhsQi9Ha0Q0a2NzV1JXU1N5ajNH?=
 =?utf-8?B?cmhldGp2SWFCMEFxcDBpcFdPczJzcUltTEN4NWhxeHBvdm41SEwyb1FGcG9u?=
 =?utf-8?B?SmZkS203R2NQZkRwL3NwNUh1cGhZWWJaUUJEYjBtTkFRcHRKRkdpWm5XT200?=
 =?utf-8?B?S0MxdlA1OUJuZWFPUFJINnRzVkxXZlcvRG50Tk1GMmY1dlNxRzUvQ2xabThG?=
 =?utf-8?B?Rkl2WE1Bd09wTjd1UWlwcVVjbDdxdWhlZFhlVUhtekJhaUt3UTA0V2toMVdp?=
 =?utf-8?B?OTQ4UzE2aXZ2Zjh0QnpaTkdYN2swVnNtcmswMzViMUlwS2I0UGNYbWZ2VnRV?=
 =?utf-8?B?M0lFUk9iZ0FWQlNTRUd6RWJFUlZWRWQyNkY3NUhVUWg4V3FsZlVxejE0M2tI?=
 =?utf-8?B?UStmRU0rV2JEa05CU3FEL1k5VkcvUHZjL1JtMksyU2dZSVdwZjBPV2xLODY0?=
 =?utf-8?B?UVNyODQ2ODNwcFpRZEc2bjZ3anNOZkV0QVA4UHNSZGVzQXI1L0ZJeDd4VDBO?=
 =?utf-8?B?eGpJT0JyYitMUmlNVSsrTmJHa3VoZm5ManBlTmdZZCs1TkR6dzBoaDlDTFh6?=
 =?utf-8?B?eDEvK3czR0lTV0VNVVJTRGtlejlSQTJicnRXeWU5Vm5RTHEzWGIzdGNMcFUz?=
 =?utf-8?B?R0R2S04xTy9rYWtocXF4UXNkSExiWUV1d2FlUE9rWFFWRzA3YkJSd21GMU5R?=
 =?utf-8?B?M2Nkam9sdDdaTzQ0YVJkRklYZUhURzRYNnNUbjFySStpMVBqNzV4bTdsMjBo?=
 =?utf-8?B?Y0g4RjV5ZUE3L3F1dG5PVjh1MzNhNG12a05PVEVhYjVBQ2hKbmYxK1paMi85?=
 =?utf-8?B?UjlWOFp6RmNFQ09tVE8ybzM4WDlTdTgybXhQc05TREV2NlBkWW9XVlppUGgx?=
 =?utf-8?B?TFFHelluaUVKejhtbmdCNzVha0k1cCtOaGdwTkRsc0N5S2tsZnU2dWhBMXFz?=
 =?utf-8?B?YTczMCs2Z1NGSTdXamw3T3pHVHFjS21ic2VMQUlhNlFKV2tUSEJYMldsNjls?=
 =?utf-8?B?VGpxU2ZTR0dhM01IbUcrMzhITldnUEw0Q2pPREhRaVN5MVhudnp6K0Zpd1FR?=
 =?utf-8?B?ZjdhaXpPVStXVlBvNTVqOHBNMktraGFRMEJhOGpqNEJUZGJrdGNxVGZtZnN1?=
 =?utf-8?B?dUZwMklEako2RFRXWFJ0WDVLR1BVS3RUNThCeHdGU1FrMnhHaklGaWEwQUZ2?=
 =?utf-8?Q?GLfSvzqUnGOLwgcQ=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0042a9b2-e07a-4435-3819-08df51e197f2
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:46.9724
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FwcGqeo9LcmGdYMDkAWanviuW4IIDBSTLsq8pN6o8cwxXiRb1ft8+RkjoIn+Fxvhcy1fyfV/KKM1tvdP1Xfshw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9670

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
index 3c28bc67c65f..a6817e4bd1f8 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10553,7 +10553,7 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_release(hba);
 	}
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 #ifdef CONFIG_PM
@@ -10654,7 +10654,7 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	hba->clk_gating.is_suspended = false;
 	ufshcd_release(hba);
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 static int ufshcd_wl_runtime_suspend(struct device *dev)

-- 
2.43.0

