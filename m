Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939315;
	b=ae+zcLgSWatHKcdvGpk0h1gX1P7Xuu4w+z763Rmugs7x1+CvPEotwYKyShj/izUohumj
	 sSAENB21qVVTTYSv3IPbGeNeZTGNKXHJL6TUzugoInxS8KJUOHCjbxQczJHKwvVB2OS8u
	 ZRZM02vTf9rxG1H+EBzvKzsSdDa45kWTomuaLV0GwVr8erKzjb557UQq9PMSq2MxzY4jW
	 VjDMCl98TIYnRTY9C3ksO8vZMrAss+E2JGo1GxPuswN/qQxu6P19ysZr8LIC1qGpM964Q
	 tI5XYhCXLVH7xvorwSPtdzt7W8gyG3c/H8Exjhk4TAxeSWCAOpeO0nTiUOcoVcsHMlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939315;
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
	bh=Jz1OXM9qpYZ3IoOhfIwpyNYcN/jjZrNOzPVdB8c4LvY=;
	b=08Su+D5eUKNlcs65Q577xdb4tv1ZqHiSEIdJF/K/xu0BsDLRCZoRa6YFX/lDDE0DQDV2
	 lqI00AdI1IgrGJhy6/1C72fFUKntVJZ50mAYsODC4vC+9gpAdt1HIs+mXxplWsk1cZ+Y8
	 rsyJwAE3atXfGWhnpHXUXUM3ZsiLdwzmETZyStn2C/mXf4u23hUXh45hUd53Lc3NRYv1c
	 BZ5E2PDwZa8LKjzNFU6v9dIWJuK+ql3CCyPNW3Q4prkl9xUFa5hhknhooaZo26qEB9NAw
	 LeNCDlv59Eu2YU46jnfJvU/5E7cjDA/t8zG8Q0QJCoS+FV0uvEYHLxGOHKnMJDxf95w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Fa99Suwh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.62
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013062.outbound.protection.outlook.com [52.101.72.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA25606A68C;
	Tue, 22 Dec 2026 11:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA25606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Fa99Suwh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=agWsrFTu0KprlDh972N0L9sXg8aIIQ5tZTyQf5WvvihUxUhhqV+ShKKiCvCcMBH6QTDcePMiS6MfINhs9U4J0DdhBzf0pGtSP1kd2cjivsW4eWD3ljGpKGyl8d4x2yvOYr7hYCa2lLC9QGxYjjFwpkxJdkuWOfWAwQuf0JF+hkpCHDPer8lAGfGoCN8QOrLL02oDCvxbeh8EE+RPEsLkj5tzhp5oDs7lO0DCs83vR/ur0CFwpA1lVuPP/Evqws3sQNBZlIdH+seXFJYx8Q0nbXLTJmp/muqRW1Z70tpbF52aS+1FsTb7k2V/xBMgrPFvCRSaUwHVXwO1oOWnzABf/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jz1OXM9qpYZ3IoOhfIwpyNYcN/jjZrNOzPVdB8c4LvY=;
 b=TEvql7+yYcoK3cZgIiZS+Y7byA3wnpYvpllWYJIhv03n0t3s5ZzYFcv4997Ot7wrfcHvzHCC3DXJz+ToMdGZFZC+Bu58LjBF0bVTFMVXHYNRTHh4D/zZz+J6Nmu7hQ5i4+v7qlgsZYkV81LRfY+iycPoCP/rUqVf7lQ9K6naInyTlwf9jYa/YB3kp0A64GDgVF4gPD00Rrju/SNwNgAUNC9LpaW7Ny3v/gksEN3INJlDEQ1BcYPcqwTaQxzkyPmGpS/LXTpmGy8eoLfOYmez/O6zjhOp4GExfiRo0mMr89YDRC3egnhY5R/nuJUdM8oDuSHDsZnd3o2N7PnGRlcTJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jz1OXM9qpYZ3IoOhfIwpyNYcN/jjZrNOzPVdB8c4LvY=;
 b=Fa99SuwheWwj7V1sU7yEb/+Nx1AkYmccYWBFvrIv5VOovVi+wR0sJAgCl3gLcMAWG4NYwnrMfJvwLnhB/MRznxu2M9tRiJRB3essxxMJwb9IpH/lqSzP5yqLqW57UCJYy/yGr2qqiXZgbb5hbqHIsKXH6jF3n7s6UzpXOHJOVjV49x5r24YmXWD4OwwmEVfNmcNvxB1DDQiEJtVDvK0QaBRyfchb2AB5RP8z+Nty3gRKRdUoz4K34UbPx4WGUVBdkT5vCf3uOWA+ftfWLwGMxvuxPnZv1rpEpG4u977ehuh1PKflKLHFvoEgJbYzUwUu7qRb7HoYr4ZCIOckRhTD6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by DBAPR04MB7462.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:09 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:09 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:34:00 +0100
Subject: [PATCH v14 10/15] ufs: dwc: Move Versal2 RX rate-select handshake
 into ufshcd-dwc
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-10-3de35659645a@oss.nxp.com>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
In-Reply-To: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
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
 imx@lists.linux.dev, devicetree@vger.kernel.org, clizzi@redhat.com, 
 aruizrui@redhat.com, eballetb@redhat.com, echanude@redhat.com, 
 Larisa Grigore <larisa.grigore@oss.nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939277; l=8040;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=qOXdhedN56To/KXvdEict4FGwYswUDN83sT180g50WI=;
 b=19k3wzCsutD6hCCRKwtXFIA35aioyC33xFzXeLy6uOErkRYQRfJXVfJrd845vQ4BOoB7sumj0
 r13080dawhyDhkZ4LFeP3ExXaIlrkldtRUuWG9YCXOFvjz4E2b/sl+V
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P191CA0053.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:657::29) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|DBAPR04MB7462:EE_
X-MS-PublicTrafficType: Email
client-request-id: 942ff938-2d93-40de-ad36-81d019a92f24
request-id: 7f1e6e05-6f2f-4928-074c-08df601fa262
X-MS-Office365-Filtering-Correlation-Id: 7f1e6e05-6f2f-4928-074c-08df601fa262
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|19092799006|22082099003|18002099003|921020|261021121427099003|10067099003|261021123027099003|261009223027099003|261022105027099003|261102130727099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|261102123227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
 6qYBgTQFcdz2+HiRLMf/RjtU7UflX8iiO8gCWYq9ZULQAScpPVjiyh4cajWErYBul0fQn5sAG5agutqMTRLCCtDVUN3g4P+k5yyz/6HSXS7Vy2U4oag9/CEejaYlOgVMDINyjW4TctYgkpLVrNPK4gHpBrZhtuN+IE9Gq6+NM0DmKCDcWERV0Y+uiAOePJlPZ7kR0WOtt25p6UChuL5ivl39U5eAJcKmTvQRbWu0Ts9uyAR33aURQA662dS4ThoVd30wgYs0/2HQ0Fj8/9CVSjNGywPVxZyAF4a+VGdHDUjMf9p2UqEiXQq+s6D+d5I575u0tfDZK3Jq+IW/vsRkCaSaULtisyO/984cHmnfoo4Bu8LhVfwoTBe2TzIuaNRx1ghTg4YgoGaci4R1n+m/e1GQLV6HX4g4/Z2JNyABuSSRYh/sZBg8372d8r7kJsNsHCUzDBkvoBGmEtk024GvVoz4Z/hhnTO6/HKm0AuZSLZQ+smolqXTaR4v5Nba/EgJAJSxlBUGzFjSoaF+b7JwaLv0vCJQJWE7d9oXUWergcCYPgtB2dZYhxhKQMydJNQMP4ObUCeYttVsLPOwbdJECEqz+Fs5dCUhlG1QNPuemSwxWqad9/LfPOnLG/VgjHDszY8LseCZJ4HPIUb63RxLwkwgaIWSSs0/yT7MTomskC9MQh22Fns//T3MTMSiV0hKJum8dAw92CNcQQ0XnZJTFA==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(19092799006)(22082099003)(18002099003)(921020)(261021121427099003)(10067099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102130727099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?OGtub3F0M0w2MFd2TzB3cXN4VWpiOHh0ODZHUGdBVVV2c0hORjB6V0l0TlRR?=
 =?utf-8?B?Z2F6Uno4MVBGcmJlK2tkQnd4U0gvU1VxYmVaVWl6Ync2RCtudE93N1lRQ0t0?=
 =?utf-8?B?UFI1VmJaQmlzNGd5WHB3YzN6dnpnRzNMZVA2YktPc20xNElraEx5UnRrOVky?=
 =?utf-8?B?OUx0NkU4THkxbG5NOENrQXB4TEdTdFZWSXNZOWJKVUFlN28vTFVlcUFCM2Y2?=
 =?utf-8?B?S3E0MUxkMHVrVWJSMjlkNjhCTGFZQURkM0I1OERrTk12ZEVPNldMY2Vwaksy?=
 =?utf-8?B?MGppNDBsTUNONnR4NWhUZ0lGYXVMQ1AvQTNTN2RRcnN0MXJNSGZrYlB3Qloz?=
 =?utf-8?B?VWU4SnJxNFFnWFhjdTY1dmtzbmtIbHFIVnFCNS9PdGlyRC9IZDdiRW9nVDZN?=
 =?utf-8?B?c2t0S08rNi9JSFZHdFpaaTd5MFpDQnprNTR2bXBJM290WDFuMGRFdXA1ZVpT?=
 =?utf-8?B?bUxuUnJWU2lLTkUwQ1NGejBhUHNaRUVvZzBLc0lnMWwvWXRrVWRPMkxUZEpV?=
 =?utf-8?B?cFJTZWFkekJHTStLUEh3RVJwSE1UaGROV1JTN1ZtQ0trc3Jhb0VGcDNuWkcw?=
 =?utf-8?B?VkhrS1hNSVNmN1lYL29YSDkvbDdjL3ZjWXJlWUU0eFIyMk9kVmZaWmcxVEFv?=
 =?utf-8?B?djVRWlA0QmRVTllMUnBQZUtMaDhYMVcvWjMzM1dDbzNFc1RxYmFhZ0xxa0Zj?=
 =?utf-8?B?WEpJRVhaTTk4RU5ocWY4bHY2QmVmZDBnRWorTUE5eVEweGR6QjRWdGFJdFc4?=
 =?utf-8?B?OHE2MmM4ZkY4TEpXQTl0bWVwRGZTaTczMFFhUitEZzlTV0d4Q1I5T3BSOFBj?=
 =?utf-8?B?TTBFeW9RcTFNU2pHQ094UGhRU3poTWZXQkdCTDJja2ZuUmJvejFBNkFuZ0di?=
 =?utf-8?B?MGRoSzRWNHhwSktkL2NzSW1ieDV6TDl2VWZOa0dyUFY1Q0c1K0ZOR0RSbXQx?=
 =?utf-8?B?NGcyMFZBZk0wdmJJWVZHekdVTUVRcUZZQXQxMzdqMTdBNlAxakZPdWYwNVN2?=
 =?utf-8?B?YlF6ams2RDNFQVc3M2wzejJLby92U0lhakxIVGFrOVBhaEF5YnNtcHM1WE1S?=
 =?utf-8?B?RFkxV3I0YytqUEVTeEJuK3NvWDhSUVM3QkRLNlgvbWZIRGdBV21kUkpib1dj?=
 =?utf-8?B?RTBxK0I2eWhUd1NHOWo3QTNrZUJsZzhSY09JVXIxQW9uVlAyU09DOU4yVVBz?=
 =?utf-8?B?amorTURiYklZZU5KSlBEa2lmMVpnL3BCUXlJWGU3YnMzaThodHRTMDB3dlRL?=
 =?utf-8?B?Vm1URWc0Lyt4aFFnb1dOVjJZRHE4WURRaG5JSVVuS29pdlFnTm82Z0M3bm5H?=
 =?utf-8?B?Y2NEU0duMi9BMzBLM0ZrOW9HZC9SK1VoMWxaanFLZzdPdDJJanZGL2l6WlpK?=
 =?utf-8?B?REZQYUtONnFuV2tBVFdKNHlaYlFsam05c3dhd0t1Z3orOTEwbnlFUHdUMndr?=
 =?utf-8?B?cFdKaE9OMzNoRmVidWh5TkRDR1p1Ulp5WVliMnRSdHdiTXllWEsydEVLbmNO?=
 =?utf-8?B?SWo0Yk02aEdBK1lrZmJJQkhzMEYrM0xObTBTWTEra3FEbzhaaU1Sa0ZHZWYr?=
 =?utf-8?B?SGEyM05LRzBHUVFWeFZ0VDlPcE93WUxGVzMyd05iU0htak5PM3o3ajl2T2xY?=
 =?utf-8?B?QUpwTkNyZDI2ZFRzZDhycTRpR3J0SW5TOTNNaU85WFFpVWlnY2dtaysyNENw?=
 =?utf-8?B?K2dXdFNzWFMwemd6TDdqWFhWRUdXUkY2RFJ1dnBxSjQzbmpjM1phbXN0dS8r?=
 =?utf-8?B?TVNBTEFsMzVyRmN4dVJncDZ1MC9RczVtUkFFWXQ4OEgzdFlMZFNSTytqU3lI?=
 =?utf-8?B?WTlxdG44ZzFnLzlTdXhnN3FTZkYyanUwK2xacCthaXhNejZ3MnFEeklXekty?=
 =?utf-8?B?MDl6TTBwcVJBWE9UdGNsbGZKRmd1N3VFMjdlbDEvVUVrZW55QnFOSUdtNzJh?=
 =?utf-8?B?RFcrNFNXbHYvay83RmRjVnhTRFNLZUlFYmdrc2dQUWY4Zm5TcG91ZWlrMi9M?=
 =?utf-8?B?WWhaVGowc0dnbHJaSkNiNG9oTDFwRzkvRWp6aUlGaGdweGJTR1hmTEw0N0ZG?=
 =?utf-8?B?S2thbCtUSVVjd1ZoWTVMTTVxZVNHSXJqOXdvcGh4c3hiYkV2QXc1Vk5JeTRO?=
 =?utf-8?B?ZFVvbW5FZFoyNEZEVlFCTktTUno1V08vclR6cDlReFdjdFNOQUc3MmtBZjRN?=
 =?utf-8?B?R20zTGh4QmVuczcvT0hCZ0dGRTdaby8wMW96L2tZWldVbEw5b2RzUGZ0WGVC?=
 =?utf-8?B?dEZSUTd1bGYvVTk0Z2NFVSt2Z1lEUnl5MXdTa0pwM05VMVZIckxhWHVOYmc1?=
 =?utf-8?B?SHZIM2ZQaUw1MmExaDJuZDJuUVhyYkdEeGtYUkNySXV1TU9jRUZ2Zz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f1e6e05-6f2f-4928-074c-08df601fa262
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:09.5373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z0B3AynexzdtHt/FGyPjC5c4mOADcDCuDIyRB53RhcZvBcX+giLi3axGn6CyJ48Mu48QPj8quBFyrQK+BZr4ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7462

The AMD Versal Gen 2 UFS platform driver carries a local implementation
of the M-PHY RX rate-select handshake: assert rx_req through
RX_OVRD_IN_1 and wait for rx_ack in RX_PCS_OUT, deassert rx_req and wait
for rx_ack to drop, then release the rx_req override on every lane.

Move it into the common Synopsys DWC layer as
ufshcd_dwc_phy_rx_ratesel() so it can be shared with other DWC-based glue
drivers. The NXP S32N7 driver will use it in a following patch.

While moving it, convert the rx_ack wait to read_poll_timeout(). The
original loop counted 1000000 iterations of an M-PHY CREG read (six UIC
commands) plus usleep_range(1, 5), so its TIMEOUT_MICROSEC bound was in
fact a retry count and the worst case wait was far longer than one
second. The wait is now bounded by a real 1 s timeout, polling every
10 us. The CREG accessors return a negative errno on failure, which is
propagated as is. The timeout message now names the lane and the
expected rx_ack level.

The register sequence is unchanged.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/ufs-amd-versal2.c |  63 +---------------------
 drivers/ufs/host/ufshcd-dwc.c      | 108 +++++++++++++++++++++++++++++++++++++
 drivers/ufs/host/ufshcd-dwc.h      |   1 +
 3 files changed, 111 insertions(+), 61 deletions(-)

diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index dcca6be5dad0..d9dc6716257d 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -319,54 +319,11 @@ static int ufs_versal2_link_startup_notify(struct ufs_hba *hba,
 	return ret;
 }
 
-static int ufs_versal2_phy_ratesel(struct ufs_hba *hba, u32 activelanes, u32 rx_req)
-{
-	u32 time_left, reg, lane;
-	int ret;
-
-	for (lane = 0; lane < activelanes; lane++) {
-		time_left = TIMEOUT_MICROSEC;
-		ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
-		if (ret)
-			return ret;
-
-		reg |= MPHY_RX_OVRD_EN;
-		if (rx_req)
-			reg |= MPHY_RX_OVRD_VAL;
-		else
-			reg &= ~MPHY_RX_OVRD_VAL;
-
-		ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
-		if (ret)
-			return ret;
-
-		do {
-			ret = ufshcd_dwc_phy_reg_read(hba, RX_PCS_OUT(lane), &reg);
-			if (ret)
-				return ret;
-
-			reg &= MPHY_RX_ACK_MASK;
-			if (reg == rx_req)
-				break;
-
-			time_left--;
-			usleep_range(1, 5);
-		} while (time_left);
-
-		if (!time_left) {
-			dev_err(hba->dev, "Invalid Rx Ack value.\n");
-			return -ETIMEDOUT;
-		}
-	}
-
-	return 0;
-}
-
 static int ufs_versal2_pwr_change_notify(struct ufs_hba *hba, enum ufs_notify_change_status status,
 					 struct ufs_pa_layer_attr *dev_req_params)
 {
 	struct ufs_versal2_host *host = ufshcd_get_variant(hba);
-	u32 lane, reg, rate = 0;
+	u32 rate = 0;
 	int ret = 0;
 
 	if (status == PRE_CHANGE) {
@@ -393,26 +350,10 @@ static int ufs_versal2_pwr_change_notify(struct ufs_hba *hba, enum ufs_notify_ch
 		if (ret)
 			return ret;
 
-		ret = ufs_versal2_phy_ratesel(hba, dev_req_params->lane_tx, 1);
+		ret = ufshcd_dwc_phy_rx_ratesel(hba, dev_req_params->lane_tx);
 		if (ret)
 			return ret;
 
-		ret = ufs_versal2_phy_ratesel(hba, dev_req_params->lane_tx, 0);
-		if (ret)
-			return ret;
-
-		/* Remove rx_req override */
-		for (lane = 0; lane < dev_req_params->lane_tx; lane++) {
-			ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
-			if (ret)
-				return ret;
-
-			reg &= ~MPHY_RX_OVRD_EN;
-			ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
-			if (ret)
-				return ret;
-		}
-
 		if (dev_req_params->lane_tx == UFS_LANE_2 && dev_req_params->lane_rx == UFS_LANE_2)
 			ret = ufshcd_dme_configure_adapt(hba, dev_req_params->gear_tx,
 							 PA_INITIAL_ADAPT);
diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index 4a77a7ebfb5b..dc9df269656f 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -7,6 +7,7 @@
  * Authors: Joao Pinto <jpinto@synopsys.com>
  */
 
+#include <linux/iopoll.h>
 #include <linux/module.h>
 
 #include <ufs/ufshcd.h>
@@ -15,6 +16,9 @@
 #include "ufshcd-dwc.h"
 #include "ufshci-dwc.h"
 
+#define DWC_PHY_RX_ACK_POLL_US		10
+#define DWC_PHY_RX_ACK_TIMEOUT_US	USEC_PER_SEC
+
 int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,
 				const struct ufshcd_dme_attr_val *v, int n)
 {
@@ -221,6 +225,110 @@ int ufshcd_dwc_phy_reg_read(struct ufs_hba *hba, u32 addr, u32 *val)
 }
 EXPORT_SYMBOL(ufshcd_dwc_phy_reg_read);
 
+/**
+ * ufshcd_dwc_phy_rx_ack() - Read the rx_ack level of an M-PHY RX lane
+ * @hba: private structure pointer
+ * @lane: RX lane index
+ *
+ * Return: the rx_ack level (0 or 1) on success, a negative errno on failure.
+ */
+static int ufshcd_dwc_phy_rx_ack(struct ufs_hba *hba, u32 lane)
+{
+	u32 reg;
+	int ret;
+
+	ret = ufshcd_dwc_phy_reg_read(hba, RX_PCS_OUT(lane), &reg);
+	if (ret)
+		return ret;
+
+	return reg & MPHY_RX_ACK_MASK;
+}
+
+/**
+ * ufshcd_dwc_phy_rx_req() - Drive rx_req on the active lanes and wait for rx_ack
+ * @hba: private structure pointer
+ * @lanes: number of M-PHY lanes to handle
+ * @rx_req: rx_req level to drive, 1 to assert and 0 to deassert
+ *
+ * Return: 0 on success, a negative errno value on failure.
+ */
+static int ufshcd_dwc_phy_rx_req(struct ufs_hba *hba, u32 lanes, u32 rx_req)
+{
+	u32 reg, lane;
+	int ret, ack;
+
+	for (lane = 0; lane < lanes; lane++) {
+		ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
+		if (ret)
+			return ret;
+
+		reg |= MPHY_RX_OVRD_EN;
+		if (rx_req)
+			reg |= MPHY_RX_OVRD_VAL;
+		else
+			reg &= ~MPHY_RX_OVRD_VAL;
+
+		ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
+		if (ret)
+			return ret;
+
+		ret = read_poll_timeout(ufshcd_dwc_phy_rx_ack, ack,
+					ack < 0 || ack == rx_req,
+					DWC_PHY_RX_ACK_POLL_US,
+					DWC_PHY_RX_ACK_TIMEOUT_US, false,
+					hba, lane);
+		if (ack < 0)
+			return ack;
+
+		if (ret) {
+			dev_err(hba->dev, "lane %u: rx_ack did not reach %u\n",
+				lane, rx_req);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+/**
+ * ufshcd_dwc_phy_rx_ratesel() - Run the M-PHY RX rate-select handshake
+ * @hba: private structure pointer
+ * @lanes: number of M-PHY lanes to handle
+ *
+ * Assert rx_req and wait for rx_ack, deassert rx_req and wait for rx_ack
+ * to drop, then release the rx_req override on every lane.
+ *
+ * Return: 0 on success, a negative errno value on failure.
+ */
+int ufshcd_dwc_phy_rx_ratesel(struct ufs_hba *hba, u32 lanes)
+{
+	u32 lane, reg;
+	int ret;
+
+	ret = ufshcd_dwc_phy_rx_req(hba, lanes, 1);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dwc_phy_rx_req(hba, lanes, 0);
+	if (ret)
+		return ret;
+
+	/* Remove rx_req override */
+	for (lane = 0; lane < lanes; lane++) {
+		ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
+		if (ret)
+			return ret;
+
+		reg &= ~MPHY_RX_OVRD_EN;
+		ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL(ufshcd_dwc_phy_rx_ratesel);
+
 MODULE_AUTHOR("Joao Pinto <Joao.Pinto@synopsys.com>");
 MODULE_DESCRIPTION("UFS Host driver for Synopsys Designware Core");
 MODULE_LICENSE("Dual BSD/GPL");
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index a76009b42088..47783625d283 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -60,6 +60,7 @@ int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,
 				const struct ufshcd_dme_attr_val *v, int n);
 int ufshcd_dwc_phy_reg_write(struct ufs_hba *hba, u32 addr, u32 val);
 int ufshcd_dwc_phy_reg_read(struct ufs_hba *hba, u32 addr, u32 *val);
+int ufshcd_dwc_phy_rx_ratesel(struct ufs_hba *hba, u32 lanes);
 int ufshcd_dwc_link_is_up(struct ufs_hba *hba);
 void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val);
 #endif /* End of Header */

-- 
2.43.0

