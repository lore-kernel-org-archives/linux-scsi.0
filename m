Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939307;
	b=s9W7541BWHl6C0ZzGOjOq9ZvrZziGss5ccWlYQdxanSfE2575ImlOVd4eMhATWDmrmLp
	 CAgxaEjUywRzbcHgydms2NV2zIsgqyMwo4wKgPMEs0nNXXnqPgCypg7cEDvDh8OEvmBNF
	 h7mg6lMq/OT1COtzgFxvHPf5deKxkuAmHyQxprQpP4b5ApDIymUGCxbEb2z4l5N9Dz33x
	 MQb1LCIo5TrK7puxJAA1/ARHCt86xFWwFKlYYEZTSTfeHVW6K2VLznNAHSgecYxuqKId3
	 zb/9kL5x7jAYsKkNh6sZa4IDfZmir3sWtrhHgoqXJ8tuW7Ia7jSyQeApH1eFkD/PiHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939307;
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
	bh=VVwm7IXeA9VpCHBBnirEqZ7K3xWnqm+/d6Ux1ZjmZ04=;
	b=lsyFZXGbmWavSK8uCeV4pdG8QxDGYFpS8MC6G0o/aM/auDw6K7NEeWtWrL1QJM4OPRtZ
	 YRSoE+M1XLpUhVJCRnmqro5nva44C3l0OUp/aPHInNy+iodRhS/L294xqI8SCRt1/ilqi
	 CN+HZ07RPIOFZX3Qs+UbZ83htAVz+6917Bw30BfFbU6/VuIXzWyu+ar7+Le9Zfak1Vw62
	 lV5xQWOtgbtzJq6+AYfWv71iN5IwREwW9Oad3kW2JnU0jaVEBtVco+/UpDrRlpkWwnYJ2
	 CsE5MW2CeINEFxtS2sYPXK6aNsacFruAnPEW5yhCUJyeiz3wuV23yk47JX6R9GkmLpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=adb7c2RU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.43
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011043.outbound.protection.outlook.com [40.107.130.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977FB606A693;
	Tue, 22 Dec 2026 11:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 977FB606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=adb7c2RU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yrLaR4TCvK4pRHKZCEDhhRf31Esx0n+YZZ71AcdHC9w+wmRzZDTiWITtJnC2tFPeI80UujFAvWxPxuWROOlt1yIT5yzvWYDDVcVJ9rfgiJMcPsFzbU+UkGNE2I89L/HoL0eBrV2YiYqdf06LGqe9YBW2bsELjzpuLhiw3XDGn6BB7drYEda8XrdK+2J7mA4H0fddIjYqknjtIm2CUEPdO5X0smajGqCVO9w+uYWWIoTusNHdW7r49O2kG2NPOzlFe2aEHPWM3kwKp9MYho3gh6fWiz0z4XNCOC/Nw5NJI6mqK8p61ttfzBnP7ZzDqlrnaHRPQXSaY26dkLmotTKKCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VVwm7IXeA9VpCHBBnirEqZ7K3xWnqm+/d6Ux1ZjmZ04=;
 b=XGELiTMI8t1l3XAL5ww9iyZvfV6yoMnbdC7OLX8AR7T89bXhNU7pi6a5yGBvXog/25g6NRf5HXBZ5wPXObVkg4br9hn+8OGE2Ev7LaJCg+bkFT4dl8h33Y02wFyXoWWMp3y5wCRmR+RYPBta6rhJxK0jfjAirOt8nfscb87HnLVqkRCKavZ3Up6WHUlCLKzxPiTDMOOt8YoELATYZQIxQoL3ynTMtK5R1dGUjZTzoS+pAMirnCTTVIU5YO4aappXDmfRNgdKj8YpK0t7MlTFro2wlBocwy8M2US/LPY9CXVnrlo/JxitAWMTjiq0YwkLiXXy5c0EF0Q87eRndIjqPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VVwm7IXeA9VpCHBBnirEqZ7K3xWnqm+/d6Ux1ZjmZ04=;
 b=adb7c2RUzXNeQ9wWs5CfWO/oOP/8hrK6Sx+GZ24fHy1/0dqsu+jBzfigbvgtU2XCOsd4OsiLcfU1HP9D2x2U+/ohG8hhxNSSieGRe5iIJkx6yQgGb4tyQlShYAeSqychnPd9qH070mAnfrwPtdMowH/tuEMUivzym0E5Ki7uhS+sfjbzWOhTlSHkDLkq9thaAKAsmFEMgHZN2ErOSv224mRXOoSyXN3xkrwj/3bxlF14GSu8hCNutHZ5LxLXUO9zzoQH7D+KbFqMGu1E0s2VLWRWtN0jicqCWAGLSLzryvIRU3JO41paVBzBO1pD0h5QGvH0a5IYi+k94omhLefzLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by MI3PR04MB12438.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:02 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:02 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:56 +0100
Subject: [PATCH v14 06/15] ufs: dwc: Move Versal2 M-PHY CREG access helpers
 into ufshcd-dwc
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-6-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939276; l=10944;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=mQiW4G6rXpTDMWmX95fBnM8k08sosBqEFyJlOjVNC9I=;
 b=LoQ0cUGTatDx5EVhPmTiovYyjvmA+RwMgkZgURC+csyX489XqT8hYFBYSh2M6tGCRTyhKjdQl
 Sdf2ksnnsy9BO+A8VpdANWSnLQa31SlMn5AYTcXpzBWI/fUYkDEvVXG
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P191CA0031.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:657::13) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|MI3PR04MB12438:EE_
X-MS-PublicTrafficType: Email
client-request-id: a00610ba-8a50-4f80-8d48-b377caea4084
request-id: 234c7770-531e-427d-fc16-08df601f9dff
X-MS-Office365-Filtering-Correlation-Id: 234c7770-531e-427d-fc16-08df601f9dff
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|366016|376014|23010399003|19092799006|1800799024|10067099003|3023799007|6133799003|261102130727099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|921020|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
 2oJyUq/9g20EKmIUwfkf/gpGkIvveNIZ1t1REpeuknMKTJeb0Hj1R5W+5ofc4bhpwFEUA+YLLU4GNugVK3LXFY0PBFW8tUBvPcgZScrLYk3PVRFNUQSasvBZoPAyFLqGMwqUtU12DhTm5/38oqBPImiELEaIfw4j7BMmap7hGSxegNJAg/ZqSEKMaqvkfAQFviIofBcEcHr1/jRBIHquZHT8Gcz9Yj1Mi1TJT6Sd2CCI0Ew6jUNCHzCe5bxPtif6a6VXAN6bgBnPnd1G059w3vtHRx30vJlFo7IhCRpu/EkytkCBcQJVbcced2QVJYS6RzHcSSZq3tPsuGKsGnidp7a2nbyDSJl+nWRMYffZg7RN2wzlLxUZ8v8UcP5SrkFO0bLCL79Y4SVasMbN7Hl1PwEMwYv1R+VjiABrFpGjG1x9G11R8Y4e1csiDuKanTlhUSbmAfEjhZszRjvMO3kLK6+U30AfN71z5q5YY+lp7WTE5Q4K5cxKcn2uUiN9Fxp2HP9wu/0w8fJYf//aRjrtiOZ5wmqTrEI1HIj4BCbWby562XxdJX5b0P0XRMnbeLOQSojZhDcZKAk268ic4jLGS2sW0FBNV4EDhfF73TNjt8KV9neo9GlQ9cDu/F0klC/r1Z7NQG3d2gFRWWOu7DD5OPq7X2FXF+eV4ZX1xTYG9hjmJtA+HYQO9UUeHhMp6w/BOCjXKi7M0tCfx0x8LKD0oQ==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(376014)(23010399003)(19092799006)(1800799024)(10067099003)(3023799007)(6133799003)(261102130727099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(921020)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?UXVxM1NjQTA1dkVRQWlWMFVKR1lPcXN0UDlDRVZGNFdYOWprOWhqTDExR2xF?=
 =?utf-8?B?eFhpaHNiekxFRk1JVmZJZWNQak9QTnEyVkNJZHA1ZHVsd250TkJuL0FqUXkz?=
 =?utf-8?B?SmtFa1Fsd3gvTkFmc2xvSTBBU1FCNU16S0swWndBVW9RMERDV1lFeFZkazd5?=
 =?utf-8?B?OC9JNnZOd2FxdHMwQzB6cnBOb3JSMG93U1pQWFlxS1hzTmFTN0hOV0prWEFr?=
 =?utf-8?B?QXAyRmZsanNXVnJUc3NpU0NJcHU2enVRVG5VbS9iaTVSVTlMbGlyK0ZmWG5O?=
 =?utf-8?B?a2VnWHdSeVg2cU5oeUJGazZiSGgvajlDRlNrN21RN01GcDJDL3Z3dTZrRWRY?=
 =?utf-8?B?aVVuRnhoVTQ0WGxmeGZpUDFzeUIyTXRBTURmaUlWTVpFSW11NlhPaXVkckt0?=
 =?utf-8?B?dGpjc2R2b3Z2eng3MlhkeDU1VU9iZGtrWVdlSWsrMXdrVlFEZlgrVW9VbXBV?=
 =?utf-8?B?ZWp3TmRZR2FEUmIwaHBOa3huenZ3b1F0Z0ZSRTBwZmFhakUxbld3eEpYS200?=
 =?utf-8?B?dVJEQnpwODlVRlIrM08rWDRFWkNyY29LV05xWklLVlQ0cjh6Q0hCd0JTeE5a?=
 =?utf-8?B?WWtQcStJQytjMHRaK09CWmxlQnVvWUU0cFFxMWhFalhiVk5RY1h5QmQ3MkY1?=
 =?utf-8?B?V1V5VGhDSzg2VGJ4QVBBSzRtc0Vja0F1dFpiczdROGg4QTQycDJoU0tFdEdl?=
 =?utf-8?B?czFlWGpBR25vb0VjZkRnK3QvVG04TXBWRk5HV2Q0WHNzZlkxR0hySnhxbnRV?=
 =?utf-8?B?WWZNbFdOejZQanh2NFEveG5jUzRQNU56dnRhMklPMzZhRGVXU0lIekdTcU9I?=
 =?utf-8?B?ZVdnYkM5bGxTYmRXRjZSQzVmUkdTZy9YVituS2RmbGN3ZTZLTk9MWENySVdF?=
 =?utf-8?B?L1Jzd0EydzV4bkdvL1pOTjlXYkRLcnVlQkVxbHBRU21qRHhXa0p1QXliREMy?=
 =?utf-8?B?UFlSNk9qZTl1SWZvMHFBM3Azb282ZjNwNkxtR0FLcHZaZGlkbGJEV3NWaXV0?=
 =?utf-8?B?ZlBlQTFwenYvSk5Na2hnRUdYZGxtM2N1aWdQTWRiQzhSVnVTQStUMmV0Zi8z?=
 =?utf-8?B?bE1VWEJlVkVuckZHMEhmMjFEVHh0K1ZXOVRzTHd5RFVkd2wzSXBmV1ozYWEz?=
 =?utf-8?B?RENGSGlnWWY1UVpENGhhTWZvSjh5NnY5ZjNaUCtUYU1FZ3hiTDYrYWsrZlBG?=
 =?utf-8?B?akJ0T0tnY0ZpaUVSTG8rZFhMY2taVWMyOFhsOXVnSlpzeUdxcU1WSE52eUxI?=
 =?utf-8?B?R1J6ZW40V0ZDNjYyTDI1VWJ5VUliQ1p1c3BpMk5BYmU1WDlzWVZiazJOeGh5?=
 =?utf-8?B?MkN4U2Q4SmRsRmYzdlZCalRpekNxc1NXQXhxZ2xzeU1RQnNqTHJ3c29jVWZ3?=
 =?utf-8?B?QXpqMXNMSndiNDB4RWZQN0xYK1Jma3ROSmRwZXhRYkJGZlA2WjZLVStxMDdn?=
 =?utf-8?B?UVZ5T3kwVFF1SW9zS2lha1M0L1UwN1ptcDhUdGRDc2RRK3JGd2MzMVNMdFRL?=
 =?utf-8?B?a1lleFF4WHdjbFphRXZ4WndWczlFVGlaYlJqMHF2T3BOVEhnRjBoUEEyNTlN?=
 =?utf-8?B?TGZ3YzZOMUlWTFlDTm9ONDFzY1lPOHlXUGZEUnkwSVJOYjNmUUk0WXdGeEJX?=
 =?utf-8?B?VTIvT1FGc2RzanQrWk1ubkpoeWxhVWlDSHBuVVNQekw5YXl2emdTcWZzYnhl?=
 =?utf-8?B?c2ZtMC9Yc3p2TzZDTFUrNVg1VHNQejZFQ2hSbEd1eEYyVE5SclJEWVBqSktT?=
 =?utf-8?B?NWxVejlEWUR0OXJqU0tpZkF5TW9xNVJlbGRvbmJsMkdab045UHNPM0UvYTl4?=
 =?utf-8?B?S3cyWDVRanZTL0dROEpuZXRwL1RLTWRPUmlpdTYrUmVPOE9uZGpQYzB4bkVB?=
 =?utf-8?B?ckN3TzNKYzFCM0xhT1hZWGdFTjM4U0w5SndOTDJ1Z3pKTnVQVkZWeFZQclJU?=
 =?utf-8?B?VUZxWi8wNFhjcDc4anZQa3llSlQyMnBRbDZaQ1JDaTJYZUczOGkzd202R2xH?=
 =?utf-8?B?bWNoWTNsWGZDVnVEdjlyTFQ4am5yeTdVYjMxd3k1cnFwMDZUTDlFeXo3T0Y2?=
 =?utf-8?B?NkY1b05DYlRqNCtqQVQ2VVlaYW42dm5jSUNZSlplM0VYem53dEwyUk1HSkFH?=
 =?utf-8?B?dTJPaXZRc2RaY3lmbnpEVzhxRzZoZFRQUjZlT3lDenlzUnMzbkFqcnlrQzVY?=
 =?utf-8?B?SEpZVTRxOUNraVRORUNGVWQyeDcvS0liY1NpVy8xdDVidEF5emNqT2JPN1Iw?=
 =?utf-8?B?ZE9aUG82VVowbjRDWE40eitXTngvQTJLSWh1ZThJZkdjQnBaRTV3YjVvOU4z?=
 =?utf-8?B?dWRJRVVkYU43dnNidFUrWDlGdEtRUk8zMUhPOVpFU3owM3lTcW5PZz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 234c7770-531e-427d-fc16-08df601f9dff
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:02.1848
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f96Ek3mP4935SYwgkOGQpyBNR+4BMd2+dRmaCahl22cgcjc0e4ChmWr8+b8Yk9JUaSwyKwde0M0wolMzrOHnaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR04MB12438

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

ufshcd_dwc_dme_set_attrs() and ufshcd_dme_get() return a positive UIC
result code when a DME command fails. Since these helpers are now
exported for use by other glue drivers, report such a failure as -EIO,
so that they always return a negative errno. The Versal2 callers only
propagate the error, so only the reported error value changes.

Update the AMD Versal2 glue driver to use the new ufshcd-dwc helpers.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/ufs-amd-versal2.c | 85 ++++++++------------------------------
 drivers/ufs/host/ufshcd-dwc.c      | 75 +++++++++++++++++++++++++++++++++
 drivers/ufs/host/ufshcd-dwc.h      |  2 +
 3 files changed, 94 insertions(+), 68 deletions(-)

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
index 71433b4d04aa..75b224862e8f 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -144,6 +144,81 @@ int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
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
+ * Return: 0 on success, a negative errno value on failure.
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
+	int ret;
+
+	ret = ufshcd_dwc_dme_set_attrs(hba, phy_write_attrs,
+				       ARRAY_SIZE(phy_write_attrs));
+
+	/* A positive value is a UIC result code, not an errno. */
+	return ret > 0 ? -EIO : ret;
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
+ * Return: 0 on success, a negative errno value on failure.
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
+		goto out;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(CBCREGRDLSB), &mib_val);
+	if (ret)
+		goto out;
+
+	*val = mib_val;
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(CBCREGRDMSB), &mib_val);
+	if (ret)
+		goto out;
+
+	*val |= (mib_val << 8);
+
+out:
+	/* A positive value is a UIC result code, not an errno. */
+	return ret > 0 ? -EIO : ret;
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

