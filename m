Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939295;
	b=ej7QwkLQmcAxaKCUctlUp6i4WN2i2JNhZrbgK7iUIDYXFszuBFS1Dv5OoW+wTDTdrsD/
	 CLFVXdNfbygq3Vpvz3ixr6BwqbNe4nRSX10cqgH1PlNzLK8HT7XIn9RRKc2xvGBjCuC2w
	 Yjep6QAUKkQ7KwC79s+1FB8Eqm9y26MEH5O2HIgRjhFxkSnQNrH16S2hgqj61jh0cuNB3
	 GVcBabDU/1lftLbzPbWo8Lak4o57H+GiEkTEgjcpVYlA3xFP6AgPyyS06R25pKm5a/pkZ
	 JX0d9/p7hqxRU4l/aFcVF3IOA6M9nNGOtf6BUvo3SUohvkDmo9bWx0LpLSHBq33sDqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939295;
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
	bh=C5Te3JGG3fnGPpQd/lGjWSbuSs4vGjYok1RuEnMvc08=;
	b=XxkoO7EZjzcHoeg5T7OvlDMulJYWc3xk/S90sRhjttClMxWY36NQkwBISrfLQJVDsM7y
	 11EpmJiOQxmAqGbm2BI/M8VVtLZH/gf6+LrqLZJQSeDYC+IezLBjrArLAqHrWezQYAF4y
	 /LbC2NuBrqft2wVR40YKJclZxJ1gMo6c+rsvaQdTjfjB7lccuqifyN6ruiqFltyOiebLh
	 7vyMd6+JjXejI4PHvZ0i2buu+ZFOex/Zx5ilfVYpQ7E1KpHXfRXZ03aoR6BszpT4hJO/j
	 qA3eEVYQ75epwPvinSGa55N/62RwYXurXhM3yEw7hK2mIrfAjjryxSCivbPl14CDQ1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rNreDS7C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.18
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013018.outbound.protection.outlook.com [40.107.159.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAC2606A31A;
	Tue, 22 Dec 2026 11:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rNreDS7C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ROnl6p0gVldmUJbo2R+aL48rLAesobNi1LofM5Jk5JUeq4SATtkJLOCZdBToqjjkE9qY4deZxWpBbYINlekWst18vXhHfB0+QvBHlMXnRAWL/1hwpFp6J2eMT4UYbR6dJFoarKv1uCUO/8BmUBjOd+EZk+RcxAlNE+o91TfjnJWRnBD5nU14iAtQXVgyw0dJG87zW6znDQBiClSzuQYK0avDhd59ueityo0PVwBeX9jljNcOK6c/inOQ6Eu8yr+DlbPKVbYBCiy9rv+PUE3HgLCnEX77UJOoh2WPBBh9S2dekhXZeM7gUCcq/VnB7xCbWnvonoSjEnpZVk40iFRVqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5Te3JGG3fnGPpQd/lGjWSbuSs4vGjYok1RuEnMvc08=;
 b=OIRS6/Fd8EHhyhzWANxDfvYbiTZy3zWOXT3NYwF+19rlBNsWRRwxLXFDMz5BTyfYXMr/7WD8lQ1mEC0BlJhBsLlLms59i0I0BisEg5V4GauOnrYE6MDbpu1qyuZUtxzyLmga+PpzHyA/Gwv4mynrtCtXT7CLhwxv2OsGQcm7igc4IeyolMOuw9TXyg8EUdcL8liCE60/m+t2l754wh5zFgCRvqxTaeXhDTXesnUfcPHxHEhSa6Nbc9KQd9MV/IzCAtaLA3VKlRT91VdqYDe4JA35RKYvHTSat2OHLd2U5g2N1fGOvytN7bGGCjy+FxvF0trTC66rMQUtnm8f3q/clQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C5Te3JGG3fnGPpQd/lGjWSbuSs4vGjYok1RuEnMvc08=;
 b=rNreDS7CVFFIBq79qnZfGQYpu9NwZtLM6YzALhbfaR8YCyJHyRRy7/pnkeqVhNg72xs5pCTYPDPUGxhZSERPhi0kmg3+VMrkgg3IdyuB5lBJHfCIWo6qyydyBqZhfveatGdPa6fchisygL8F3i5IHewqVEcpkEPs8aQgR96UL+W8T+S/WHUYGmYi+WwQNBLaDavMLzmBV8BUn3dJd+JJ21QkBjlTJgkOoQZSHqQ+8ZQ5vaxYLBoFKGh9UgJhfPUuUDWzWmRSAr3aYKJqZjhImEoAHyYkalqj1gXPwcHelFPy3Oxf3ufakb4tKhUF/ogvoJ+Aj23qRdHM/5AAlCGXpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by GV1PR04MB10702.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:34:48 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:34:48 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:51 +0100
Subject: [PATCH v14 01/15] ufs: core: Return a negative errno from WLUN
 suspend/resume
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-1-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939275; l=1618;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=6Kdrs+6/DLVfRovhyYirZRxAHv2K92XtEVz1mCdzwxw=;
 b=/kkpElKDVrytTWV+Io+l8Y689ZOUsS6QpqNtw2pfwlPgi+z1FYy3eyQkzmnHbd1rvpqeHSKfD
 QV8ot9suhY4D9TDy0HetWJO4eEL840ZJH5Z1gKNs7ZuK0pX8LcLUI0d
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P190CA0034.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d1::10) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|GV1PR04MB10702:EE_
X-MS-PublicTrafficType: Email
client-request-id: 833b99d9-1600-4974-b611-5c298cc3dfab
request-id: 038a0948-35e6-4638-8f4a-08df601f9585
X-MS-Office365-Filtering-Correlation-Id: 038a0948-35e6-4638-8f4a-08df601f9585
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|19092799006|376014|23010399003|366016|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261021121427099003|921020|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 IjnMMRrYzTThjnCXppKWqv5Hvg7X2MD1vUQS6pWBg0RNs6KbB+Qsqg6n9CHA7AYhO/rYJoDxkPaZp3kJ/aTeXaSw1RzihudhbaK1b8QK+TQ00ltQquZWsN2G3b6m46xH5oc49nOKgg02Zp5g8Apy3+xX4/FVjBCOM6DxbQVfSIrE67z8ONKegDL5e+UQFpNmq4a4iHYjjaZ5BY7FIfmzoXuoDgvO8ioKxMneLLMtauqhFBU0YRRdxahV7zL4jP1hGOjmEraTfmap1Bs7iR7h/AFL4y8j/zJOg1TZq1ifV6XeGjDeg6fpJiKCNWn3PtAxjL0QCrWgGkQnH9/ECMwmtNBntk4NShKYkEWxJApTASENnLlORZZr4mi5lp+zI88GW9u8gfrVxcncnfW+ovGtW2dZxu6IkxCEyUZUpa12morky1k/gnI9U8EolGgDVFW8IJrhi5z07v+Kh5MCuRB/BQlcadUvfqa285hWmqYLcTM8HfTd7OQwRIZidlXcvyaR9W30DdilcaCmlLwNQSMEBcascC9/eqSgmv8lh2RJ9V2VJABNc91bxFbFSkEbhGuZM06pIdP+8FQYQA/fMXvocSt05qmvrCJoEcgJsRPExrnQeji9wE6Isl1Tieke4H7XduIBGc7LHrm1j03FuCQLRV1Gagnqc/SUaKVf5uxmQrb4Ium2oWOIeMrEKxuMwsTzVJSDH+IJ41BDGKC5RTMIIw==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(921020)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?YngxU3RoK0VkK29Bc0h3KzRJTzMzVElRZ2d0bUU2L2M2MUNxVTNhcDJSaExq?=
 =?utf-8?B?ZTdUSXpWeVgrVjVUT2tQR0pJdHVjM1V3OEVGZTY2SHBwZG9ZNStmTmZ4dGEz?=
 =?utf-8?B?N0MvM0dTOWl0ZlUyd0lOdlUyVXlOR1QvMXViUVRydEo4VWtPL25vZ25FQzNh?=
 =?utf-8?B?VGRvT2h2SStFYnhlbGFiS3F2QTlKcmxxZXNYUjkzdkJQZ2VlNnU2eVhEU2l4?=
 =?utf-8?B?MDJrQUFyUUUyN0VMTVZzR1NZTHVwN1ZYUlN2dDRZazNCVmhMdXIxU1VickV5?=
 =?utf-8?B?RWVGSGV2K0hGWHdZSDJyK1VWZElFZzU4bzFBL3RBOEJoa3BZb0JrU1RVTmoy?=
 =?utf-8?B?S3lyc3pwUitQWFdvM1NzcWlCQVZqcmlFNzNIRk12S2dxdmxzbUxjZTZ2aCtJ?=
 =?utf-8?B?dCtYUUJMV2lQWXdQUG95VjhoaFl3OC9jRXJLYUlGZWphUTU5LzdraW9jK3hD?=
 =?utf-8?B?TGdnbGtvamVqVXlQT2VGcWtRazBBOFdFZGE0MFEraGVmQTBpbGM1SlJYWGE0?=
 =?utf-8?B?V1VocmorZDVjRVJkMTZhditEY1Q4MVhEZkQrOUh3YnNaZXlEL1haTDZFY0Q5?=
 =?utf-8?B?WXNINFk2WDBZL2EwU1hlS1Z4Rm5YWHcxR05KaE9xYm41Tm9GLzc5VTJkZmUr?=
 =?utf-8?B?cUNwQk0xMC9EOTliUlk0RXQ0SGlSNHg3MkZHQkhTY0pIZ3dsdjgvVlhBRFdZ?=
 =?utf-8?B?SlRGUjZVWmlCYzdxTEVDaGIzNUlVRnMzZlFJbTk2R0NkY0FPZHJmVTlsanZj?=
 =?utf-8?B?aFJTNHJRdmpkbXhWY1dPV1JoRndvUnJIeE9OYW5SU3QvMUk4cDlXUjJROTFT?=
 =?utf-8?B?eEJuREptMnZ6elh3VzBITGJ0N2Voelhtd3NiQ2ZjVDZ1T1FhY3Q1Y2M4UDMv?=
 =?utf-8?B?N3pFT3JySi9UUWZJZ3dEVzU3R3lQVE1OVG5naGVrSjVsTkRxWEZrR1d1RVk3?=
 =?utf-8?B?eDFweXp3dmtrays3N1lHY0szcnlURjY4Vm9HK25Fc2RUUlE5NVMrZW12LzdV?=
 =?utf-8?B?MjRxb0lPZUM2WHgzZWVGZFNKTTM0N21XV282WG1LN04vZ05JTy82aDlXTzFN?=
 =?utf-8?B?ckpKemQrLzdpUEdWQmpLNWt3SDVEaUdQZFJKcGxaSTBQVlVrMTBqR2FrblJP?=
 =?utf-8?B?TmJVUm5TUm1SdG41czFPRm83TEVZSG1rcFBDcXhrLzNyNGJOblZrNHJ5M3pZ?=
 =?utf-8?B?cFMyMmdiUXZzclRKS3JXZUJUcUtlY3RIRmRYb3R4eWx1M0txREFneEJpUjdU?=
 =?utf-8?B?VnNwVk16Q1B5UWdzR1BNNmFUT2xUY2Z6RGFQWnl5d2hjVzBCWEJkUnFyTHhU?=
 =?utf-8?B?K0NHekp5SG16OFlPb1lxRDVxa00weThQOHBQUUxTajRmQmZDRjV3VW01Vi9D?=
 =?utf-8?B?NGREUE8xWFhpeG5obVo5ZnVlaTg0YXlKVlZ0WGRMdDJHdzNhVzBQSFc5MFpH?=
 =?utf-8?B?dWhLdHJYV2FrMVA2MTZhdnE0SVM3QXJXVnYyMHZOVi9zSUVqV215dC94cHlH?=
 =?utf-8?B?bmdaNUM4ZkdDWmVpSDgrd01VMDNkVzdNZE43ZnUwWFVlMzVSWTlIN3Byb0J0?=
 =?utf-8?B?L0l4cnBlWlhaWjVLNXhzT1RFdmdSelMxRWdlcXVISHdxVTN1NWdKdEhmU2lY?=
 =?utf-8?B?Q3BLYWk2VGN4Q3A5MTVqaVhlbmp1R3Voa0xLK2VEbThtaGFUOWluckcxREdX?=
 =?utf-8?B?Q1JtSjhZVXZYMUNsRlVBNkJ4dlVXNEFxdGFYSnA0QWk3ZjFsUEVHakdXV09x?=
 =?utf-8?B?STUwNDkzM01TTkxmWWROZkhhbmN4ejc4ZldDa0pxMmZsMlM3MUlJa3RLTktv?=
 =?utf-8?B?L00xNnlmRXdCTXBJUGM2bjBZZkdKbDhmamtTamxKZW5TRmNSdFNLeWczVXVL?=
 =?utf-8?B?U2kvTUY4OExVSm9wNDEvS2ZYMlRoR0RNS243eGx0QjlQWW9wbXZuSXNhRWth?=
 =?utf-8?B?RnZvWnkzUDhSV29NMC9ud0NlVDVKTTFMQ2RTUXZIUEFZT0xHTjN0Sm00aWhx?=
 =?utf-8?B?VFdZUjJvWC92bHRYaEY4eHBJMGUzeHMreTdaVnJkT0NBbU0zVUtqeXloQjd0?=
 =?utf-8?B?cUZiY2pvYnMzaEVUMkVJR1QrZm0zRUZFemR1TU9SWnhsRFd0NklqNEpwbWpV?=
 =?utf-8?B?ME1COTFZZ2E3ZTNhVkFvaXVPK2R2c3hZRnhtVWN4LzNheEZBNExsWHdnTm8y?=
 =?utf-8?B?R0pGZHpDbm9HeXB3Q3MxUjFNQUhZaUFLb1c1UDhUU2RXOUR0cnQzNzM3bCtL?=
 =?utf-8?B?RmplR1FiYnRDOFdVbWNNMHJab1NRTW9PTlVRL1laQkZ1d3BoY3I0KzJZL2Jm?=
 =?utf-8?B?Ukd6M2RYTldMRUxhNTBXUTlhS0txS2MvODA1ek84OE5rQWpWSGs5Zz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 038a0948-35e6-4638-8f4a-08df601f9585
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:34:47.9791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G4BJXBMAZhtMm7/U4VxYuWyGR7C1vuMy4UbWJ1IfMSk1QBCeJ2oZNAdvasBniuyJ70LMDwOJyL5/Qlw7VrW4Zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10702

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
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
 drivers/ufs/core/ufshcd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 602d01434852..ad9c895a4867 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10561,7 +10561,7 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_release(hba);
 	}
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 #ifdef CONFIG_PM
@@ -10668,7 +10668,7 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_release(hba);
 	}
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 static int ufshcd_wl_runtime_suspend(struct device *dev)

-- 
2.43.0

