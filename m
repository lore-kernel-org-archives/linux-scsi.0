Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939316;
	b=KJ4C93aTJ/RiibE60TXQLOV/HBT5XTgpQKSNPHxSOKuk2ADB6nVFsnLJAKyGi50xibZb
	 J/hFyWLz2OXEhlXNkDwcHhcWblbBKrEUDNc2OjrFrBVLYCZbZnUGHbSZES/6c5PLJap9V
	 A+cw6S11P9XEyWw6tsco9hUYepv4PJJ0q3GGaDIv+S6BohhGZzeritInDJ5/f9ZKfGDLa
	 20VBgBua92kHv5QHu9FKATJEeF6KWa8xdKjnrFXqt6oqlhGdt9kd5gmvLY/JuRTdMswVv
	 kV29PQV258xc14wBocErcwwD4kNApcO1IqfVmN7zlq9YV1DYxSRF89vF/ukCBxbMC8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939316;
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
	bh=MIm1Hs6vzls+WlKoIUf9OL+jaUcZToDH3WC7O7bkbq0=;
	b=4EHn7HsDwuXlsJ0xiQDXJlFONHKUnJ/gjH1m1TnY7NqUODRejFCkXu5JntKX7b6jWYzB
	 1F/Th1P5jmJ70IQBEb+pAOCpOgI3lZScNNGSk1D1JFaVyMMres9YZLLJMw8u0EmB2Opve
	 ngymdp/FxEjF1pRM5IrjZGLWkZ8Nl0LZvpnzQgC5FkvX/j8JxqUWWy4/rVod5JUnLK28L
	 4XYxcxuaItDeuM6Vgb6mCJ4lXJN9xl7+80PEeB+SojJOd/wiCzRZ3lWbzwGQ4pMV4KttQ
	 AHJWo2OR4lj6Li4HnY7YRDAAQO7nVlT8DZfOtjoQnD6N3poyjLugTl2x05Bz4aF9mtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tZCfUhn9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.39
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013039.outbound.protection.outlook.com [52.101.72.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB491606A693;
	Tue, 22 Dec 2026 11:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB491606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tZCfUhn9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sZD6t//zB5lDtog5o8Gr8orsINmCxJwvS9ccrApqycuuzfDbbqloLX5M8D/DT24SReXZzW7F0rVZ2YISblP1SiVU7yejOgAjGM3CqjbfVwV4icpdpQhzMuJPI+EO4g9CQaHbOT+9dDJVCUswT15vl1BDJrazmB2a1ObIQdLkT91dOAg4eZnnPQTx/vFKohjMzP1tbwXwC00p+sO3uK7wdIZdlaZ2lrkzCn9mWH1m66FnuKCZFgHSmJjFVFdwcHwM7cFEP9WI2lQctP/cTeCik48+l2KLljHNPnpLijRLI9MLZgPq3geVkOrqO+8Fyb8Ew3e0iX1//Nou8kxDgcyMkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MIm1Hs6vzls+WlKoIUf9OL+jaUcZToDH3WC7O7bkbq0=;
 b=YvYRCOSCJXIg4XCz9G4dBYUF3rk+rKjwfyOTba8C5DgSGOzQ9nA9FvwsHgz7j+ifydMNtdBm4tDbnGZP/Igf1+KkrCtUFM/7ASyvBq8ABTmexEKR+6geotUb7xWV62H1130577WaAD9uJRj4f8V2M+PM5CYUWQR3C90bHwzBH/ZJqdKnIl/3/1i+pBIfdRJpgGLtMtdpHOnyk4a8rL9cU6Q8QwqAc4Y92lFWipg5czzOx8h8yFZqColFqMclGEnNPtEmxIS6xf+8INFz4yqCOKfxssbDjNXjaYrKbeJ+u+dmHQkcInkxGUtYFVOKwTq3IGP4ySrBjeyctF9aY6J+Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MIm1Hs6vzls+WlKoIUf9OL+jaUcZToDH3WC7O7bkbq0=;
 b=tZCfUhn99p0FWnTEnzVsrxT282PNJCnBgC44+jlH/O9HmduHTC9nz9OuNi6Qk5zCb1UiGeMSDMvARjANvNGCUkuaO8bMsjRz2DLDfgil8l9pA1UkI9g8Hpp/GzkYAzMI7fzeUYvfv6CrZp7cGPMFuGRqzq0AQOUdqtTo7YDZ2DbUQy4HXLVkyL73mRQOpOqiUGQ1JanboMX1EoFJHSompcuM8wLaYa3B6kfmaQ//8V050cvSPeEOpIj5CIFNVJCBHsYnibh5Msclu0Lcr6uSzprpM8xZCSYP5lYJWgVvgIf8kXGc1N945GDAVw+LTRLhIdmq1UrnXWSpFbfmr674fw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by MA9PR04MB864896.eurprd04.prod.outlook.com with
 HTTP via P2P; Tue, 22 Dec 2026 11:35:11 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:11 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:34:01 +0100
Subject: [PATCH v14 11/15] ufs: pltfrm: Add a flags argument to
 ufshcd_pltfrm_init()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-11-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939277; l=7735;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=HC1zPUIxqLKldmRLQkJZjB2rd+RGp7pYoMHWKaz48s8=;
 b=GwiUDhJ81gFbjzYw7CYV4/QNw4lC7sqnLEfDndgcNs2iDkDHa3aMUVOBAlg5j/pW/KJ+oyuza
 4AFjMHM8WtqAO0ZADrnQaY7lL3bbsk0u0WXhK06gpFrGiKXz4Do/tKR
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|MA9PR04MB864896:EE_
X-MS-PublicTrafficType: Email
client-request-id: dec2ed82-4217-4ce8-8241-460171852b29
request-id: c984cf78-9884-4a76-ec28-08df601fa379
X-MS-Office365-Filtering-Correlation-Id: c984cf78-9884-4a76-ec28-08df601fa379
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|19092799006|22082099003|18002099003|921020|261102123227099003|261022105027099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261022075727099003|261102130727099003|261009223027099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
 +iUOECx16SaqCCOI3q2ZP+aOXj6dTd7jA0LX61QBLo4pxwB+oQZGaR1xNpsJF2nUkaaw9q6Gz/ZHg4eG+p302+NYkJyozrKxNWG6ahgL6bikpe5Z/flXaDAmUBokTyVR1opJnjw2muK4PKlrNPLM1JVuBNiVJ5nr9VmY4dWqgmpGAuMMWcvC8znlqyu73DSL97cHANXInkw2lzgIAxbSa+e/ljjPGkmhDzuFXAXBUMDsuACn5bMUKpUhSpN6R1q6LN7NFvZ1tHYA+Oa8AyGWa2UpLQVs3ZcAFflfbmjrydB4nxVQb9LJyG24RdWBhmIt8negLPbL1R0r9vSn2zmvFfb4rCHwU8LeoGYfNt+f81p7qlQ/IaCXyqdGS2I7/XAqdLJr0Xe+gCqA7XKJXrvjAZNl53HB5wCMKZx3C7dRqExIMxXjhHRlIgHfxkjHYmZrrDT59yBQ8jd2wsuMPM81mHX6Af7WvRX/XazzHOokjQYTLxpM4ddfGwTI20wAr3OnXgSN0nc254vGcXpyf1XjvEmkN0Wvcnrv8P32URAataPFGGNVWqDRV7GyCO7+e1cqli3jEfJSH3pfulhGLjOR5+U2FIJLQISimqEeQw4rzaRyhYor4miegWqE7D5h9xSOdk4FVl4Mg+k+oxotcqmwddeJdgDPeeyUZZSImAwClU8PPFXgZlnkd/7srVtnDognoVHL5APhGpOdfUnNMufQfg==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(19092799006)(22082099003)(18002099003)(921020)(261102123227099003)(261022105027099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022075727099003)(261102130727099003)(261009223027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?cVpJVHVHMXNwdXF1UlkyNGQ1aVhaYzlBbGxqaDBuUDRGM1R2RHNScmJLUVZo?=
 =?utf-8?B?OG9CdzY0a21POEZiSmYvRDhRUkNpQ2NpUDVFeU5hbVRPLzdWYk03OUlnUis5?=
 =?utf-8?B?ZDRKSGJlWElHcDVVbDg4LzR0TTNWaW9zZzBzRy9pRllYZWVYUVpISUhSZ3hM?=
 =?utf-8?B?Y0FleXhnbFd0R2Z6aGtZVXVRSnVRMCtLcTYxVk1Eck4yV0tEUmFPN2ZjbHE5?=
 =?utf-8?B?ZFF6Zkw1R2lrSzdkMlhlV3hzalRaNU5Nd3B6QVdLMVJBcDFZWnpxSUIzbGk3?=
 =?utf-8?B?RjU1Ulcvano3YjJ5RzFIRno4UlhaaGpNTHJ3aVFDOTRjSHFpVzE2N3ovNzBB?=
 =?utf-8?B?WXFYbHVaS3BBZ1NXSG05NTVxdzZWZCs0YWtEcjFZSTZQOS9RcDhMU0M1QUdZ?=
 =?utf-8?B?azZyRE0vSnJYK1h1ZnB2YWdRVTdxMzlQRWF2MUNqNy9WOUExaTJLdVhSVDE2?=
 =?utf-8?B?akt1SXZnVkR0WVdHNjhYZjNPN0krdndKTTU1d0VZYU1ISldNbDdsM1NCSFJr?=
 =?utf-8?B?SnBsVjg0OUJOaTc0NnczNGdNcVdoNEgwUDRJRkNsUnhWblRyQ2N1YUJaaGJw?=
 =?utf-8?B?K1VQaUN1UDVPcmUxMzFHNm5DQ05ZbURuVnUyQXdwMTRqdFJWTk1ncVM2M3hN?=
 =?utf-8?B?YmVvTTdKaEJxYVd5R2lmTjdvVGFnVUVEUHdGY0szeTFDYXpmM2w2ci9VN1BO?=
 =?utf-8?B?a1BTaVQ0RCt5K2dxbXVKeEJZYVVBS0xpcHkrcXBweVVXTEJYT3orU0NpWDdG?=
 =?utf-8?B?ZTlKallwWklGdHJHdjRlRUM4cjFDd2dIakd4N0IvQ083ZjFLTkpDc080UGtI?=
 =?utf-8?B?aHZTMTgydmY4ZWZpZ0dyL2JveG9XT1RFU3IyTTZobTNKWFJTL2NaWERuVWNs?=
 =?utf-8?B?WVJYNUNRazF4ZHhha3Z2ZXBzRzNKRDBpMEVkM08vN0xTNC9KSDZGZWxvMFhz?=
 =?utf-8?B?THQzdHlHTmJRcEkxZm04Rm1paUVhYzA4ZHdqNjk4Tk1EL0lNdU5DYjZtQzFu?=
 =?utf-8?B?emVGc2V2dkNEbEFNcTFIa1VNSVZTUHd5ZWJRRHhGbDJseEl2NTk3Tm1sV2hI?=
 =?utf-8?B?Q3JwR01ZUnRNVFRzejNBSUVURy9tdkxJVU1FTjlGWllTYmVPYndxY05KRnJL?=
 =?utf-8?B?TEJ1TkVtSDRKZEN6b21IVFdaWkxrRlhGbFNiVE04MDhVL1NkaHNFWndkalg5?=
 =?utf-8?B?ZWl2TWNhelgvSm5EUVFtUjR1RUpiUTJPUGxzb3ZPR3NieTdhWmc0eE95dURi?=
 =?utf-8?B?QVlOSXpaclVGUzZkaWNJd3JkRHhOSmVHZno1QjN0NHY0K09GQmR0TkIxck5Y?=
 =?utf-8?B?ZTJqWm5vc0NRS3NFSTMzWUN2Z0tqRjFOek9ZSGw2dmtIb0pwREF1a1pNNGxN?=
 =?utf-8?B?bHd6aGVTbEUvbks3WU0xNGJuQkYyVS91N21yMTUrS1FTVmxUM01HOEdYVXg5?=
 =?utf-8?B?cmVacjJaT3ZDQ2hqY25IblRvRjJQblZGYTd4WWZyU1EvVVNNS3hEVno2eFdB?=
 =?utf-8?B?K1dyR3o0N3RNMFBwY2xRd1NPTlJySDY1cTdJb0hFUDdCbmM3cDV4TlVhSk5z?=
 =?utf-8?B?NlNUVHptYXMydWRVcEpRclNxZ0hzSU5Rcit1TXhxeXVJdXdRS0c3UTVHdlNp?=
 =?utf-8?B?Ull3WGxWQlEzb3h4NHhESktDRWs3bGpuY1BkWE9ZR25YQVJxV0hyKzhlSFN6?=
 =?utf-8?B?UVVRajEyZC81cFZMQzZZUWdnSndyWFRGUGZRSnphcmhwNUM2MWFFdmRPV3Jp?=
 =?utf-8?B?a01uNUdiZ3FJVTFhVWlLNTNWZXcrUlVFTUxmcFFzTXVNTmJjZGQ2ZmxyOGFs?=
 =?utf-8?B?WHhKeGZWUFlEK0tZK1Q2cUJsK09ZenR5cEZrRUVSQzBYU1MxUzViVFBCSnFs?=
 =?utf-8?B?aGxxNFpoV3d3Y0NHRGg5anFuRlFBK1ZXMGswYzFDc2E0aHE4RWpFUGJ0c290?=
 =?utf-8?B?VFpkMG5yUm93eFFQRUF3Z2ErSXMxNllGTWRyczFqS3dvYU4rYmVnS3ZST1Ux?=
 =?utf-8?B?M3pXK1F4c3BLZ0oxZlFERG9SRzdSb0NDcDBaVDNLcXQyVWpLVytUbVdMOHNL?=
 =?utf-8?B?empYT1FwVmJMbzlDa3RUWjNTelp4RHVZVE53c3d5UXJ2R2hsYjQvcHlBUWRF?=
 =?utf-8?B?c3pCUExpby9XOFB0M0txTytwNDFFU3RYb3d2bVJ1Z3Q2Mi92NHhJSWF3eFh3?=
 =?utf-8?B?bGFycmIwdjJsMjZaTk9uOVVRODV2ZFBkbWVwVXF0cUVKRE1ibm16SUlnRHk2?=
 =?utf-8?B?OGJNc0NLTDlEMUJDaFpuYlRtWEI3RytYbVcwRWUzanBsVDZLZWZCazl4UW96?=
 =?utf-8?B?S0E2L1JXd1BxY3pnckpWQ0ZKZFl6K0pBVVBZSmVXUzc4SmYxSGs3Zz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c984cf78-9884-4a76-ec28-08df601fa379
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:11.3733
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ACjTJIVhNRLpoYsDLhBBB9gKBcNGZI34CCdY6CiGzZrX8k9D6TGQHoNPfCGdPrOsEIOhpxi5jYNh9woiujsUSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB864896

Add a flags argument to ufshcd_pltfrm_init() so that glue drivers can
request optional behavior from the common platform code without
affecting the other users of the helper.

No flags are defined yet, so all callers pass 0. No functional change.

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
index d9dc6716257d..03f5ded60d3e 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -385,7 +385,7 @@ static int ufs_versal2_probe(struct platform_device *pdev)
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
index 1a25fa0814d1..af3d61ae858d 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -2457,7 +2457,7 @@ static int ufs_mtk_probe(struct platform_device *pdev)
 
 skip_phy:
 	/* perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops);
+	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops, 0);
 	if (err) {
 		dev_err(dev, "probe failed %d\n", err);
 		goto out;
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 059be29f32c6..9e7785cffb76 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -2980,7 +2980,7 @@ static int ufs_qcom_probe(struct platform_device *pdev)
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
index a97d1523f016..20336d9a8d1f 100644
--- a/drivers/ufs/host/ufs-rockchip.c
+++ b/drivers/ufs/host/ufs-rockchip.c
@@ -254,7 +254,7 @@ static int ufs_rockchip_probe(struct platform_device *pdev)
 	if (!vops)
 		return dev_err_probe(dev, -ENODATA, "ufs_hba_variant_ops not defined.\n");
 
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		return dev_err_probe(dev, err, "ufshcd_pltfrm_init failed\n");
 
diff --git a/drivers/ufs/host/ufs-sprd.c b/drivers/ufs/host/ufs-sprd.c
index c812eb3e6b11..4ccba216fb03 100644
--- a/drivers/ufs/host/ufs-sprd.c
+++ b/drivers/ufs/host/ufs-sprd.c
@@ -423,7 +423,7 @@ static int ufs_sprd_probe(struct platform_device *pdev)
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

