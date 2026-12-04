Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373350;
	b=r1w7TN+9/It3nkDSKDZvT6hpYuTNkozaruweMdtw6pz3qfWGSJhQp8ytKrRCj7sZe3xu
	 94rFGQ+QhyyvIhDJVJnaz7ucwE6AlrTzg8kmYtavytGeD0cL0h7RxvtTdrsYbOkDP7Xkv
	 BBTR8tFCMYlVkOgsVj5A6lGgtUjqIJgg3PLmwmgS2PVBcJxOofs8egTOIhr2vTESpM2uP
	 gi2Ax+BrGy+yAyF18yFKm5IbS6aTassxHsILvJneZ1piYFSY5C0Ii55aiyHjZPm1BelWE
	 TU3vH38PofUJGu0B3BHWSoSMBOeGew62mdqvWM11xUtoo99DmUDDqRss7AgFRbYVHVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373350;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=+urL8oTZKHxbkpC1A/AaSSsyOhKj1o9grqXsVr4mgaw=;
	b=I0GQu5NhQdqxr5tyv5dBe+nmOHYfuBbwJ9TFKg/hn5Zbd47W0f2xif2taEynmcRvTooF
	 jigu998iA1vFp3sKdPLtowZbRW1LTxUYFczq6257PPidlhs2drd+mQJBkhIci2Lpbsyfm
	 937/T3CqC1JovWAeRVxmYzghHB+3vTiIRpseD5zv1vEAW641vLr4CThydainu3J4TTml8
	 f5yuLPT7FJ7vXZjcIM/LC8v8lqPnPJMv2dzGTyQPk5v2nTcjsurDrGKa/Mcm4nHoMjihm
	 KXIHBuUxjWyaWTkz9lRGwLCvABYZZgNlKbw43fwEri9JjR2dHpBQDV9Mt87CV4RXeZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jTDHxt6g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013064.outbound.protection.outlook.com [40.107.159.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01942606A322;
	Fri,  4 Dec 2026 08:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01942606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jTDHxt6g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U9DUpxp8VLPx0G8cC19MsTFJhOoBUDf5K7gbisRh4gsUe+51h9Ppp8IAJueWYPsL3IhHYYaGXmk2T7E8TIpvbkLbNCxndNlVsgc/t52NsUm0m9DNnqubwjExjoxiXMHCrwgnCWyafjoUS0zQj8D9h8gEjb3vzKLYeB18zrYTiiLsOpeZbAy9gfrQy9gyHRZu79hFiQJb+Y/VeuADqppI8pReUv5tUMjKipj8nxUutsNj/uNa8uN10rG1IrIX4InaedKUN5Zc203uuuOwhhJIRHJqPTE6fPme7MO/ifbrsbFBcvH9redaTPd/FYyb9aLBTCI/Ll7ctV1YXkwpyKs9Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+urL8oTZKHxbkpC1A/AaSSsyOhKj1o9grqXsVr4mgaw=;
 b=erYKsepy+Vz2muXiLIFfm8V2j84HSgwpArq0gJuWGU2o3A5p6uN2togE4osZIBTaV/Jw1ekGveFySC4pDSC6qXd58erIAtgYffFzI1qHYk6AunHjPWWEtIyqeyHKpyFJxSjlhAoztPBR0xLGO91knJlBgPv44kfqFzReZHZp5LoUtvqEwDQ6SmwVLewggW7Yud3i7JkSAF6zH4xWfG3gzxnr3M7/ZInwXHsr3CcF8/HURwLa7JwsRi6rUw0WJJqK9SQDStmL2p4wqdJlJYmrbldwU79dr/27tBXaQxQZLDmtYsEE3Q6z9g8AOdqCsVmC7wSvopwyRNcdjUJat5yFeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+urL8oTZKHxbkpC1A/AaSSsyOhKj1o9grqXsVr4mgaw=;
 b=jTDHxt6gX5c3soFsSG0d9CWNIG6FzmS1Ontf8RY7wbhcABv07awspXVkTV4fjoVgUK3H2jd0Mcm2kceKbSIW/kXw/C+K08ZNitZ4CQZftBSvDHar2CzSpfQHKO5MyNSdSBMjd2gFkmaFWAIYJEdLnGat2XATufrzFXeUcpCLGdsNzjI5sR3eeGAcq+xH8RgmhJ2g00x2xa2cGT6d/02fSzG2bejXiDHO+B5ATRryAwDY1QvX1BYkDgJhelm82KoFBM1zE2oBRFS7yYKIG/5JDirSEJIt1l/Nb6mJiUULXDz4y7aJ+dGkG8Nu9IaSgMNXkQE9+iVWQRAVzTZhjiGhew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by DU0PR04MB9670.eurprd04.prod.outlook.com
 (2603:10a6:10:31e::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:35:45 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:44 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Subject: [PATCH v12 00/14] Add S32N79RDB UFS support
Date: Fri, 04 Dec 2026 09:35:09 +0100
Message-Id: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEF7EmsC/3WNTQ6CMBCFr0K6dgjTQhFX3sOwgDJITWxJBwiGc
 HcLrl2+v+9tgilYYnFLNhFosWy9iwLlJRFmaNyTwHbREDKTGhFzaHOYewZW0pXQXkutZKGpaUo
 RJ2Og3q4n71H/NM/ti8x0MI7GYHny4XMeLohH8Q87ppBBZ5QmxAqrrrh75tStY2r8W9T7vn8Bk
 M7YFb8AAAA=
X-Change-ID: 20261114-b4-ufs-s32n7-b8763256eaa7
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373340; l=16961;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=WCs9ZesApICViP3Ixeqrxi2TKglP0Yd0pltqjb9+jSE=;
 b=uOmhCn8Nrd0o5j0dquKXpwvV6Qede+Z/UbTkU7e2nOLHZLwY73vpetduXDgdVvr5byFmgmsx3
 C4k8aCPViq8CMljSFNssB/oqb/xETvE7Ov4RnlgCWhWPTDCsZpfLoz8
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0039.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::18) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d74e3d44-77a0-464a-21da-08df51e196a0
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|7416014|18002099003|921020|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
 5X9YoPBV8neEOYo7rxzeFzJ+bFmkygXb7DGl4RMUYPXqVX/ZoZ4Ky6iX2XyYtgGocDKr3fB7IlHc3eZZdQ6RL29iqDSqAxy/23wc8Odwf/zrPvnwk1CTZGLC6mwbrLdKm8gvQxj1FEXVDx3uTUfLJn8QKjathOpptT1P89EiUXyKTmkFp+Yu9v3qebm0SrbZkP1kAt6eUoNcDOgRdGn7wKXbBqL96z1c8Qt70YJhgJxoJKcCvRyanswAhzDtGZYuPhA01hCvyRugukGzXe4AQCc6LxMRtI4FdkRr3ptdtx6tfcoRmW0MR4MAiqiULPyaIjokK7MQdEL5NcW1EVwaitVDQWYyIvz+uUrKOOj4I8ej+lDR8e/hx9JYeK4jptXgOWc1AcdDSMixsXHx5pENidq/acLTcixjiVyd5UO7ZmAhpEHhkthOG7R+JkeJh6qFYQC+mA//IAvIW00/WHGPMSASB0KAPmHE1tkMAz9/xaWI5nTDVTYdyLGNk3+j4Z6F3iiDRsP/r42Tkxrum0PgEKxm+llCC7f4muGDtzwwrv4LcPm8UIyVFMooGo1Qp+WQAjSFPHQPGG+sEtM+/bo7Hl55kKoAPh0itZEDGrLCdi4EXzFfGa+h8kOOAa2TzKki6eenQgPnXtFbpRE1YBy6GFJFkdw1U4yZvm8Fkh3Bp4I=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2PR04MB12558.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(7416014)(18002099003)(921020)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?MFVBY3hidDV2ZkFkR3hUcWVmYzZ2WDZweHZ6OHpiZUpVUk9xc29KRkE0RXYw?=
 =?utf-8?B?MHhhQWlqeXc0ekhOekE4MmRpMm1YVzZCK2JjZlpEcitXaE9CN3JtRktodERx?=
 =?utf-8?B?RUZkQzFVeE4xdWxoMVUvcXFJMkhWcGNGVmk3TlZnVzkxZXlETjhhM3AySC85?=
 =?utf-8?B?ZnNqWU9ablpUV0RwdHlUbWRJOFUycGs1MFFmaXlGMUtISmVIalB3RjhjSHcx?=
 =?utf-8?B?cFpTa3Z6TDR4MDl3VWZyOEVJOE1CcU9IaUpYMEJ2UjI4UG9uUGtaVVhyTkVh?=
 =?utf-8?B?QUZ3M3Q4ZDhIQVd4WW83L0NxRFNicVNCNGpJbStWOVE3NnprY3ZHZkVCc2py?=
 =?utf-8?B?UUt4N1JPb01CYmJwRFZMMFR2NjRrTG9maDFoNDZjY1dNNDFGU0REVHdmZUo3?=
 =?utf-8?B?VGlZWWhpZkhKNDNUN083OWtlTnc0NlFqaFZKU0Z3ZlBCd0tsMHkrRU1kbWJX?=
 =?utf-8?B?UHZlN3pzTm44UmRNV1l6eDl0ZU5HQ3luejJLeDlaaW9xWW4yeGRxakZialAr?=
 =?utf-8?B?aWJaMXZqeXI0ck5TZDVIdDVwVDlPay9xc1o4ei9tL0loUUt5MGlZeVZ5Qklm?=
 =?utf-8?B?TnJvSkRQYWhxa0JjTEpFa0YrekpnaEF3MzZwL202ak1wSHZBdFMzdVltQ3FU?=
 =?utf-8?B?RkFWMTNRK29Namw0ei9oQ0FSV0YrSW1SVUIyYmpIa21BVUgyeTdMV0tQYU91?=
 =?utf-8?B?YjQvaVdZQXVIT1NDNjlEaHVTS2hZQkNhLzlIcTAydUMxQmw5dExhcWs3NjVz?=
 =?utf-8?B?UXNrV1VjbGZJOFN5dk0yWWVVMzZxVkhQeTNINCtnYW1vM0ROUWsvUjdIU2h6?=
 =?utf-8?B?dUxvK3RXTGE2clM3Z0ZONUJWS0hoY0hyOTV4c3ViN25id3ZDdEQxcU5KVjdN?=
 =?utf-8?B?QitmVzZMbVNnRzIxNDBzdENIQXFzVHRPTEJLV0NCQnM0NU5FZzFlWXNGVTlK?=
 =?utf-8?B?eHdvNEhId2lNY1RuZzFFYys5a2Vaa1lrMDg5U2NTWTBLU1hqV0l1dDZ6VDUr?=
 =?utf-8?B?ZmI5Z3pJanh0TjhVdTdacVJ6U3NCWVBmaTBXeTdmSWM2UzdQSllhZ2lJN2hk?=
 =?utf-8?B?TDFCRXJScTA1U0VQY2tQQW9tZm5uOTExQ1YrTzlQeUQwc2h5VU9Xaks1YTNh?=
 =?utf-8?B?ZEt6MEJQWGlQQmt4eFBUcFU2SFcxYzI4TkVqbi9nem1rbTR6RzNrSW16dHI0?=
 =?utf-8?B?a0V3eXBMZ245WHpSaUdsVzZPQ1RQVDRMa3JPQXAwVE43NVgwQjZKN2w4QXRM?=
 =?utf-8?B?ZnErSktCMXVZWEd2RzlRWlBzdDBPK2g4bHR1OXZ3WmZhZUJXMjVkYktUQ0lh?=
 =?utf-8?B?OXo5Q1JGV2xLTCtvcGJmOWZoa2RtR2dxcCs4VkQwRlFGL3IzUndVRUpXRXpv?=
 =?utf-8?B?NnNKU3F1Mzg2QzRIS01mbGRnQ016Tm9HN2JqZWxXSElJSkRRdDdqWWkvR21y?=
 =?utf-8?B?U1g5ODU1T3J2bDl0UkFYaFZpNTVQZUQxYlNsL3dOYzN4aVcydlo2S0lCdmYr?=
 =?utf-8?B?YVJBbVdMYTNUL29FUEg1MHpnSDFrVzNvS013ZjUwRkRQSDRUY0lWa1RROXhj?=
 =?utf-8?B?SjJVWjlDRWxNWFA2eVhOZS9YZU5URXJPZzQ3UjJQa1huQi9ZYkQ4akg3QXpr?=
 =?utf-8?B?OXc0T0NQYUdTbXF0VmR0ZWl2cy80aGtraTlpYVpudkZ6RHFGeEM0S1JxUGdI?=
 =?utf-8?B?TUFxWEtjSlp0YWVLWnp6bHREVDNHZld0T0hDdk5Ra2d3Z1VTQ25DeFNHSkFM?=
 =?utf-8?B?azg3TWxuTnhxWW1VSytpdkhaYWlRZCtrazF0R3Z3UCtUOU1sK1plRCtta3p6?=
 =?utf-8?B?USsreFF5bDl6RU1DM2EzUElONTV5dml2ZEk0cVI4aWkwY0V6NUcwU201byty?=
 =?utf-8?B?UGRtbDNHelErVFlGRTB0eGJIUE1haThjTjhPeHJWTnpKYjNMc0tIYWkwb1dz?=
 =?utf-8?B?ZUdzb0hTRUM5ZGpjNms2ZUdYK0ZOTnV3dGh5c2NiaEZ4Sm5HaW01b2ZuWEpH?=
 =?utf-8?B?d1NPKzZPWlJmeDZTdXpMRi9rWkNkdFQ2WVBBS056Zm1NN2ZmVzJ1akdJM1NI?=
 =?utf-8?B?aVF2NzNLdmZDL2hhOCsvdU50UlJuczNkTEJqcWpia240MkFDR29TOGlNeUdt?=
 =?utf-8?B?akJhbjF3NUpPN1RBcWdCK1YzK3cvcTRGVnI0RTc0RGtHSUtNcHRtVDlnSTNN?=
 =?utf-8?B?dHFxZVRPeVJ6QmlQN01yRFRsMjFLVXdJVncwSmY2SFBnU2JLeW1TSzlSNk8r?=
 =?utf-8?B?NFlkaGRjV2ZNeHBiSWp4UVJBQXBHaThEZkdyUnh3SFJhVlZ5bW1icnNrN0p0?=
 =?utf-8?B?OFozelpyeWl0YXYyZHZ2bjl1UHh2QXprY1czcVZRVnBGTlVZZG9OMFhqQTU4?=
 =?utf-8?Q?T/HvweCFbwbgsQME=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d74e3d44-77a0-464a-21da-08df51e196a0
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:44.8008
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 01NJSME0zPEYo+1xC+Fh8gVGC7mzzUG81AUZeA4FFRgSXdK1IwTSufLv7lIXCC8Cr3vkbWPlTfrd4PjaN7nKJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9670

This series adds support for the UFS host controller found on the NXP S32N79
platform. The controller is based on the Synopsys DesignWare (DWC) UFS host
architecture and requires S32N79-specific M-PHY initialization/calibration
sequence. It is compliant with JESD-223D "Universal Flash Storage Host
Controller Interface" v3.0, and supports up to HS-Gear 4 speed grade. It is
compatible with UFS 2.1, 3.0 and 3.1 devices. The MIPI UniPro is compliant with
"MIPI Alliance Specification for Unified Protocol", v1.8. The MIPI M-PHY is
compliant to version 4.1.

In order to keep the S32N79 platform driver small and avoid duplicating common
DWC code across platform glue drivers, the series also refactors and exports a
few reusable DWC helpers. In particular, M-PHY CREG (CBCREG*) register access
helpers and the shared M-PHY CR bitfield definitions are moved from the
existing AMD Versal2 glue driver into the common ufshcd-dwc layer, and are then
used by the platform drivers. The series also introduces a generic Hibern8
TX-FSM polling helper so that multiple platforms can reuse the same pre-link
checks.

Device tree binding documentation for the S32N79 UFS controller is included.
The SoC and board DTS updates that instantiate and enable the controller are
no longer part of this series and will be posted separately.

Changes in v12:

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Dropped lanes-per-direction, it is implied by the compatible.
- Dropped the related paragraph from the commit message.

- Link to v11: https://patch.msgid.link/20261114-b4-ufs-s32n7-v11-0-dc36e11919d5@oss.nxp.com

Changes in v11:

ufs: dwc: Move shared M-PHY CR bitfield macros to ufshcd-dwc.h:
- New patch. Move the FAST_FLAGS, FW_CALIB_CCFG, RX_OVRD_IN_1 and RX_PCS_OUT
  bitfield macros from the AMD Versal2 driver to ufshcd-dwc.h, so the S32N7
  driver can use them instead of raw values.

ufs: pltfrm: Add a flags argument to ufshcd_pltfrm_init():
- New patch. Let glue drivers request optional behavior from the common
  platform code. All existing callers pass 0, no functional change.

ufs: pltfrm: Add a flag to manage fixed rate clocks:
- New patch. Add UFSHCD_PLTFRM_FIXED_RATE_CLKS. When it is set and neither
  freq-table-hz nor operating-points-v2 is present, register the clocks
  listed in clock-names with a 0 Hz min/max rate, so the UFS core enables
  and gates them without scaling. This replaces the dummy single 0 Hz
  operating-points-v2 table used in v10.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Dropped operating-points-v2 from the required properties and the OPP
  table from the example, the fixed rate core clock is now handled by
  UFSHCD_PLTFRM_FIXED_RATE_CLKS.
- Reworded the commit message accordingly.

ufs: s32n7: Add NXP S32N79 UFS host controller driver:
- Pass UFSHCD_PLTFRM_FIXED_RATE_CLKS to ufshcd_pltfrm_init() so the UFS
  core manages the fixed rate "core" clock without an OPP table.
- Also clear the DWC BUSTHRTL clock gating enable (CGE) after each HCE
  enable, as clock gating is not supported on this platform. Added the
  DWC_UFS_BUSTHRTL_CGE definition to ufshci-dwc.h.
- Moved the local N_DeviceID programming from the link startup POST_CHANGE
  to the PRE_CHANGE hook, before DME_LINKSTARTUP, as in the recommended
  sequence. Kept the local-only CPort 0 setup instead of
  ufshcd_dwc_connection_setup(), which programs different settings (it
  clears the host N_DeviceID_valid and sets the device T_PeerDeviceID
  to 1). This additional context is provided here rather than in the commit
  message, as it explains why the suggested alternative was not used rather
  than the change itself.
- Defined the CBREFCLKCTRL2 ref_clk_en_unipro and ref_clk_en_app override
  enable bits in ufshcd-dwc.h, next to the existing ref_clk_gating_support
  one.
- Embedded the variant ops in struct s32n7_soc_data and recovered the SoC data
  in init() with container_of_const(), so device_get_match_data() is only
  called once, in probe().
- Documented why SCM_STATUS is first written back to its reset value: each
  M-PHY start-up sequence must start with the PHY in reset, and the PHY may
  still be running on the host reset / error recovery paths.
- Replaced the raw M-PHY values with the shared bitfield macros, including
  the CBREFCLKCTRL2 override enable bits.
- Updated the commit message for the CGE and fixed rate clock changes.
- Dropped the Reviewed-by tag of Frank Li.

- Link to v10: https://lore.kernel.org/all/20261103133215.1385823-1-larisa.grigore@oss.nxp.com/

Changes in v10:

All patches:
- Dropped the "scsi:" subject prefix.

ufs: core: Return a negative errno from WLUN suspend/resume:
- New patch. __ufshcd_wl_suspend() and __ufshcd_wl_resume() may return a
  positive result code, e.g. from ufshcd_link_startup(). The runtime PM core
  treats it as a failure, but rpm_get_suppliers() only checks for a negative
  value, so the LUs consuming the WLUN are reported as resumed while the host
  is in the error state. Convert positive values to -EIO at the WLUN PM
  callback boundary, as ufshcd_init() already does. This replaces the
  Fixes: rationale previously carried by the dwc link_is_up() patch and
  covers every source of positive values, not only the DWC glue.

ufs: dwc: Return a negative error if the link is down:
- Dropped the Fixes: tag. The PM-boundary issue is now fixed in the core;
  this patch is a cleanup so the helper returns an errno before it is
  exported.

ufs: unipro: Add TX/RX FSM state attributes:
- Fixed the commit message: AMD Versal2 has no header with these
  definitions, only users in the .c file.

ufs: core: Add common Hibern8 TX FSM polling helper:
- Changed the subject prefix from "ufs: host:" to "ufs: core:".
- Fixed the helper name in the commit message.
- Renamed the internal per-lane poller from ufshcd_poll_tx_hibern8_lanes()
  to ufshcd_tx_lanes_in_hibern8().
- Log the TX_FSM_STATE of each lane that did not reach Hibern8 on timeout.
- Moved the prototype to the non-extern declarations and dropped "extern".
- Report a positive UIC result from DME_GET as -EIO, so the helper really
  returns a negative errno as documented.
- Fixed checkpatch --strict alignment checks.
- Dropped the Reviewed-by tags of Frank Li and Stanley Jhu, as the patch
  changed significantly.

ufs: dwc: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Reworded the commit message and explained the static array race.
- Use the "name() - description" kernel-doc style like the rest of the
  file.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Restricted lanes-per-direction to 2, matching the driver.
- Explained in the commit message why clock-names and the single 0 Hz
  operating-points-v2 entry are required.

ufs: s32n7: Add NXP S32N79 UFS host controller driver:
- Changed the subject prefix to "ufs: s32n7:".
- Added <linux/bitfield.h> and <linux/bits.h>.
- Reject lanes-per-direction other than 2.
- Dropped redundant error messages and the remove() wrapper.
- Used u32 for the ufshcd_dme_get() result, aligned register offset style,
  clarified the SCM_STATUS comments.
- Documented the PERFORM_LINK_STARTUP_ONCE quirk and spm_lvl in the commit
  message, and updated the HS rate-select bullet.
- Documented in the commit message that the DWC BUSTHRTL power gating is
  disabled because it is not supported on this platform.

Changes in v9:

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h:
- Prefixed the RX_STATE_* and TX_STATE_* enum constants with UFS_ to avoid
  polluting the global namespace, and updated the existing users
  (AMD Versal2, HiSilicon, Qualcomm).

ufs: host: Add common Hibern8 TX FSM polling helper:
- Use the renamed UFS_TX_STATE_HIBERN8 constant.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Added Reviewed-by: Frank Li.

MAINTAINERS: Add NXP S32N7 UFS host controller entry:
- Added the imx@lists.linux.dev mailing list.

arm64: dts: freescale: s32n79: Add UFS host controller:
arm64: dts: freescale: s32n79-rdb: Enable UFS:
- Dropped from this series, as requested; they will be sent separately.

Changes in v8:

ufs: host: Add common Hibern8 TX FSM polling helper:
- Added Reviewed-by: Stanley Jhu.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Let the UFS core manage the core reference clock: declare it in DT via
  clock-names/operating-points-v2 so the core adds it to hba->clk_list_head
  and gates it across system suspend and runtime idle. Dropped the manual
  devm_clk_get_enabled() and the struct s32n7_ufs core_clk member, and now
  read the clock rate from the core clock list.
- Dropped the ufs_s32n7_calculate_us_tick() wrapper and inlined the division.
- Dropped the unused struct s32n7_ufs hba member.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Added the required clock-names and operating-points-v2 properties.
- Dropped the Reviewed-by and Acked-by tags.

arm64: dts: freescale: s32n79: Add UFS host controller:
- Added clock-names = "core" and an operating-points-v2 table with
  opp-hz = <0> (fixed-rate clock) so the UFS core manages (and gates) the
  core reference clock.

Changes in v7:

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Wrapped .prepare/.complete in pm_sleep_ptr() instead of pm_ptr().
- Fixed code alignment issues.

Changes in v6:

scsi: ufs: dwc: Return a negative error if the link is down:
- Translate a positive UIC command result from ufshcd_dme_get() into -EIO.
- Declare dme_result as u32 to match the ufshcd_dme_get() parameter type.

scsi: ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset:
- Added Reviewed-by: Frank Li.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Added Reviewed-by: Frank Li.

Changes in v5:

scsi: ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset:
- New patch. Split the macro reorder into its own cleanup.

ufs: host: Add common Hibern8 TX FSM polling helper:
- Return the real poller error on timeout, not a forced -ETIMEDOUT.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Dropped the jedec,ufs-2.0 fallback.
- Removed the select: block and the clocks description.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Documented the timeout values as driver-defined bounds.
- Wrapped .prepare/.complete in pm_ptr().

arm64: dts: freescale: s32n79: Add UFS host controller:
- Dropped the jedec,ufs-2.0 fallback.

Changes in v4:

scsi: ufs: dwc: Return a negative error if the link is down:
- New patch. ufshcd_dwc_link_is_up() now returns a negative errno on failure
  instead of a positive value.

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h
- Added Reviewed-by: Frank Li.

ufs: host: Add common Hibern8 TX FSM polling helper:
- Refactored ufshcd_dme_check_tx_hibern8() to use read_poll_timeout().

scsi: ufs: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Added Reviewed-by: Frank Li.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Added Reviewed-by: Frank Li.

Changes in v3:

ufs: host: Add common Hibern8 TX FSM polling helper:
- Use -EAGAIN while polling and only normalize to -ETIMEDOUT on timeout, so
  real attribute-read errors are returned instead of masked.
- Drop the stray delay.h include in ufshcd-pltfrm.c; the helper lives in
  ufshcd.c.
- Drop the now-redundant dev_err() after the check in the HiSilicon driver.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Use devm_clk_get_enabled() to enable the core reference clock.
- Rename the family-level identifiers from the s32n_ prefix to s32n7_
  (structs and functions), keeping the s32n79_ prefix only for the
  chip-specific data.

Changes in v2:

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h:
- Improved the enum comments. They now cite the MIPI M-PHY v6.0 tables.

ufs: unipro: Add TX/RX FSM state attributes:
- Added Reviewed-by: Frank Li.

ufs: host: Add common Hibern8 TX FSM polling helper:
- Moved the helper into the UFS core (ufshcd.c).
- Split out an inner per-lane poller, ufshcd_poll_tx_hibern8_lanes().
- Expanded the commit message to document the -ETIMEDOUT normalization done
  when converting the qcom/hisi checks to the helper. No code behaviour change.

scsi: ufs: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Made the DME attribute arrays const. They are now initialized inline instead
  of by later field assignments.

scsi: ufs: dwc: Export common clock divider and link status helpers:
- Added Reviewed-by: Frank Li.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Renamed the patch subject and simplified the commit message.
- Renamed the binding file to nxp,s32n79-ufshc.yaml so it matches the
  nxp,s32n79-ufshc compatible string.
- Removed the nxp,mphy-boot-mode property.
- Made reg-names and clocks required.
- Removed the conditional if/then/else schema.
- Removed clock-names.
- Changed the compatible from jedec,ufs-3.0 to jedec,ufs-2.0.
- Updated the example clocks to <&clks 0x92>.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Removed the nxp,mphy-boot-mode handling and the mphy_boot_mode enum. The
  M-PHY firmware always runs from ROM now.
- Added a struct s32n_soc_data for SoC match data.
- Moved the calibration writes out to static const tables.
- Renamed struct phy_reg_cfg to s32n_phy_reg.
- Moved the rate-select sequence out of link_startup_post_change() into a new
  pwr_change_notify() pre-change path.
- Used devm_clk_get(dev, NULL) and dropped the redundant core_clk NULL check.
- Switched to *_PM_OPS() macros and pm_ptr() for the PM ops.
- Clarified the Hibern8 poll timeout comment.
- Enabled Auto-Hibern8 instead of setting UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8.
- Reworked and improved the M-PHY initialization sequence.

arm64: dts: freescale: s32n79: Add UFS host controller:
- Changed the compatible from jedec,ufs-3.0 to jedec,ufs-2.0.
- Removed clock-names.

arm64: dts: freescale: s32n79-rdb: Enable UFS:
- Removed the nxp,mphy-boot-mode property.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
Larisa Grigore (14):
      ufs: core: Return a negative errno from WLUN suspend/resume
      ufs: dwc: Return a negative error if the link is down
      ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h
      ufs: unipro: Add TX/RX FSM state attributes
      ufs: core: Add common Hibern8 TX FSM polling helper
      ufs: dwc: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc
      ufs: dwc: Export common clock divider and link status helpers
      ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset
      ufs: dwc: Move shared M-PHY CR bitfield macros to ufshcd-dwc.h
      ufs: pltfrm: Add a flags argument to ufshcd_pltfrm_init()
      ufs: pltfrm: Add a flag to manage fixed rate clocks
      dt-bindings: ufs: Add NXP S32N79 UFS host controller
      ufs: s32n7: Add NXP S32N79 UFS host controller driver
      MAINTAINERS: Add NXP S32N7 UFS host controller entry

 .../devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml  |  55 +++
 MAINTAINERS                                        |   9 +
 drivers/ufs/core/ufshcd.c                          | 101 +++-
 drivers/ufs/host/Kconfig                           |  12 +
 drivers/ufs/host/Makefile                          |   1 +
 drivers/ufs/host/cdns-pltfrm.c                     |   2 +-
 drivers/ufs/host/tc-dwc-g210-pltfrm.c              |   2 +-
 drivers/ufs/host/ufs-amd-versal2.c                 | 106 +---
 drivers/ufs/host/ufs-exynos.c                      |   2 +-
 drivers/ufs/host/ufs-hisi.c                        |  50 +-
 drivers/ufs/host/ufs-hisi.h                        |   6 -
 drivers/ufs/host/ufs-mediatek.c                    |   2 +-
 drivers/ufs/host/ufs-nxp-s32n7.c                   | 546 +++++++++++++++++++++
 drivers/ufs/host/ufs-qcom.c                        |  44 +-
 drivers/ufs/host/ufs-qcom.h                        |   2 -
 drivers/ufs/host/ufs-renesas.c                     |   2 +-
 drivers/ufs/host/ufs-rockchip.c                    |   2 +-
 drivers/ufs/host/ufs-sprd.c                        |   2 +-
 drivers/ufs/host/ufshcd-dwc.c                      |  86 +++-
 drivers/ufs/host/ufshcd-dwc.h                      |  50 +-
 drivers/ufs/host/ufshcd-pltfrm.c                   |  61 ++-
 drivers/ufs/host/ufshcd-pltfrm.h                   |  12 +-
 drivers/ufs/host/ufshci-dwc.h                      |   8 +
 include/ufs/ufshcd.h                               |   2 +
 include/ufs/unipro.h                               |  22 +
 25 files changed, 946 insertions(+), 241 deletions(-)
---
base-commit: 7e1392a42ea288d70a266f6553fe06f57f8647ea
change-id: 20261114-b4-ufs-s32n7-b8763256eaa7

Best regards,
--  
Larisa Grigore <larisa.grigore@oss.nxp.com>

