Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373369;
	b=LdS+cpTpgrSz4bGK5NDvLcXlgogcN1fgoLOfcmQ/E6XS1x04qvVIAKJqeHCylgCCC8zQ
	 hSLKvQIhc6oVLLjSc/pVR8iqsP4A+zC99bt0Lhp8n7QutRHqP+u+lbZsN2TcfDArTmz4D
	 j9hiHmuze+DWxNJvdBgaKLHFS9bfgVGMcaaVJUhgNt8TuwmT/hxr0cUlvJbnZ24E4/rJS
	 U1KOFwL0Mdm54RSfT3G2/jn63b9ZSFbDS0GX+Edb+nBRwSkJ7bgpyKFTKogUJ4hfyWW7M
	 ofGKKwE1HHEyjnnqU50qaJ+mdogZezBZGb8Xaaqj5+LMw5gGkdoYFLp4240qojKvZdA==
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
	bh=50qksfWVEaNqwGgO1WQTh1capoCEdOR6UTcmyGdq3nU=;
	b=Vphl0W4Gbd320hG5x3QaUMEZpNWl2m8D9Q4JPNP0vTFjy+/LKkl6fuab+KIVM3HpPr18
	 iDkht2I6L2O6CC8lndZECWjihUO61kn1bLra2pc/Enk4cxqc5Pih/FmTJl2m4Pn1hf98A
	 bsj8I1YJL/TU7AQe0vtVpaxcr8+pODLRbPUcO5vBQ8gvaKWYuOjrcwp5xwZhTXRjvaGJJ
	 TukeK/kBfqsfSt37/f3rjJyWV/IiB5Y4dHIzpAfpQIn0Lk8ofqNoVEnElK7kvQX5qWWiW
	 vdcN8fnhraXgoXomNnUotZirtTIq1PNSI/08U4mAjtNPYaFtrrgTgjyqEs1vWq0X5qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=I0PyUK0J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.66
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012066.outbound.protection.outlook.com [52.101.66.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A6B606A6AC;
	Fri,  4 Dec 2026 08:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A6B606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=I0PyUK0J
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xvaTyFmw4hKPJ00sa5VsQoKMMn2yKrEis6kCu2/oS8e+iTNo3zrz74E7LQWO9aGW9NnRGbt9+RmkcLjkPrsOCcwfn8pW+/cj09P+L3dOmFwBTmUIKgs4hfF7j1x0Lyg4MW9Flr+U4ES+kdNG0xjQsx/UmL8axyWbJRVpXKX6rem+vqB073moW8LyRuzXvurWvtkbnkRtd9gD7Apg3aFDTZ0esXfzrQzIddwJVFdL10s9hBCw7dJT1hHerLXlkTYnu0piD10G/fZioY8ZlQjuNjd2O5nPRHz1UQ+oopHCHUKc9R4NXpPGNB3dIb5kbBrwPJJaPrmBDgWeTm/v6/WELQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=50qksfWVEaNqwGgO1WQTh1capoCEdOR6UTcmyGdq3nU=;
 b=ZxUu5m3cNHmSP2YMs0CMd2ZjlJm36DvAh95+VUTdCxVv6XfvNO38eN2xPUZ8YSKDAP6bMXYDmYOvoRUuRWegDlIFDGRug2XQiGf5t7xNAGlgPpKuvdMC8/HwFYt8mOs5y5yICJCm9kFV8v1DBVc1rNfYjGej7brNr7j0V4D4CRsigmz9ZKAeCByI62HeR7k04lPOdR1TE2q/HHj2m+3k8wMHsxiFeZXgXF7/v0gGMSBjtOK4W0lPECAki3S7stu5n6zv2fYnZqgIr2zIzin282O2SaTpufXxDse6fmjyBUPmfYEzDWFTIo7VBKJGV8M+r521qTXZjQ94WM+d+o2IXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=50qksfWVEaNqwGgO1WQTh1capoCEdOR6UTcmyGdq3nU=;
 b=I0PyUK0JEUBxIwAef2yeBYut2LI3kNGHGkS84eSa930qncuFCsYrZoBC804WNf211KqaRQFMxziC0a5xGCBvBfdmh/GQhBEXbgFRlUQlwf4k5DR4eLLZjgJu7fCoqxQWBYyw2giQ6GokkBAgRqTMHflqKG2yLLAhAZDY2FwKEiGos++kv8o6zfE1Os0Y6QLfrIQYSHh5fyHxdiMXUi/TNbyAIrD38SP8WhpgF6R+9xLy8czPFeBWwqW027/0INFv/19zDWmLTHjTsA2bKSWhN6BtYv7Hnxhjc2l7WLJArmcsETOr3LNzLyODsAD8Qc8GWKueJbf/68wJFj2D0f9nkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by PA1PR04MB10360.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:36:01 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:36:00 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:18 +0100
Subject: [PATCH v12 09/14] ufs: dwc: Move shared M-PHY CR bitfield macros
 to ufshcd-dwc.h
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-9-4cf32fc871a0@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373342; l=1821;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=JX2nsOabUy/TBGxhVK8w2TevyQp3cyFlyb2qe5sxI0A=;
 b=SbTWmb/ZBwLuGLG3qOYFoHC7u/6wEG+xNSx6ATnYbeyLHHXQRqwTzU6I+6whAc6TPy1pVlMYA
 9rDWDiShcf1DaQU+HLoggAwx8ecxjayVnsBjwvBYudzYp2yytpfOtqy
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0070.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::12) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|PA1PR04MB10360:EE_
X-MS-PublicTrafficType: Email
client-request-id: 204dc6db-2e1d-4654-bc60-2838529e7477
request-id: 30046114-6e5a-46a6-e1e3-08df51e1a03e
X-MS-Office365-Filtering-Correlation-Id: 30046114-6e5a-46a6-e1e3-08df51e1a03e
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|261009223027099003|56012099006|11063799006|10067099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 1xjnBXsnWiCHufhWotSsIwJ+uu23+eLjO0vRAcnX3ULilJ60l45LfPnuSbdBjBCHH0wz+Auc2HRR28mYsn99N1XzVKmWaBFGn4egIVMsM8jgnCTZerFUAlivthqFN/cyg6QZBnOUsOPuLEOT/NaebJIxNyBRxw21pkipV1/9u6wpo4xwSPhG8HE2n2SkLYkKI7EKPL+k046+VXhWg3Hza4+4se1E5ZCvKNlV3oWxoht8EhYm05L+4xlr5ZXPorE2f8GnTYTw6fuJCIPQa7kFIlHM8zI+oRAEJbkkC3EfQ9k5igwz/K41cvnuvWMAx7YsKpYx1HoDseFwX6HY+UYuYw3hq9Y2XNhB0jViUK0zbo8cykABWi5SW2/CdEX6C7Zl2QkJlJEBTQ1ZuN33ADVgNAkwt/nq88HrPHeBMStvVESkB3/ub3FS8P3Mwjuw+4JzNXWjKPsfMg1BdAzICPgzekXseEUkw1uhBpAhfU96zIv9UIpURZemHg7v6kXuV8NCHaQbKU1z7KjyjkTKliwMvlgDZFgRyIx0hJR3LejjwBpezlGlRX8B69H4GaT3YeFNHoNlboM5WUqXBoM7gxOVal6vEtzYTzUVtOkdXfhAJjINFVxvmKxQBBRnFO+PR31w0kVGZBuWhCiGEyRSCk6Gvi+F1ux0IHRG5qO6lTPOgbNO0wxHhgGCuxXnyDD7tfx9E6zjtd7b1fIBNt5SQyD9Fw==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(261009223027099003)(56012099006)(11063799006)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?SGxCbUhnYStYdlRJbHVjU2g4TmJTVWZoN0Q5QjViLzJ1RHdQUFhjSHdjQkNR?=
 =?utf-8?B?YkIxNUd3aGliSFF4YVQvWVRtRXkrT1ZuRU9mdHNGMXMweURocHQyZkUxOHp5?=
 =?utf-8?B?ZzE3T2xRRnpxK253d1lxL0JaSzN4UGV0aWRZTFoyT2NrWjBkZE1QYmNoY0sr?=
 =?utf-8?B?N2JoTlFQaUxrN240ZWxRV1FVMHQ0WG1VQVJyT1NVUTBLRnorVDV6R05SUmV2?=
 =?utf-8?B?VnFwVEFCak0xVHNaRngwR0NwS21xM1RRM3ZiRHFXQ21RQXhOWVFuRGUwY3ZZ?=
 =?utf-8?B?Szk4dDRMcUUwZWlEdXFqaW5nai8rcHRYSlVna3BUb3hOQmZWbFltVzhiWVl5?=
 =?utf-8?B?SkE1aDhPQ21XUmxjMmpRY21HY1o4YTZ3SWI4MVlZQ01xOXZMM0I4OURKWHRV?=
 =?utf-8?B?blpWVEpaenRjci9iaHkxeWJoaWRyY3RQNEFjMTdxa29VTUJyYlhiWTRkVzRV?=
 =?utf-8?B?V2d2bXVBeEh3TjJacG1FM2VQelpOT1pESDhXRWQxbitCYW1LMHhBZVRFYXVp?=
 =?utf-8?B?NFJPUVpaeEwxSy96eGNMWjN0RXU2SUY3anFic1daS1NCMk9Bdk11SkpEaTVa?=
 =?utf-8?B?dnp4STlaaUtrMFh4MnNOM28vZjRWajhianBQTk5NQ0RQbjFnaHkrV0FlalVZ?=
 =?utf-8?B?aEtRU2NYdVhyYmk1KzU1L3ZtWkhDd0NYTE9NS3laM0IwMWlqYXIwVTJjYmZr?=
 =?utf-8?B?ckNyU2xrK3Y0YytyV01kZ3NZaEdta2pZMTVlRTRXTmtIeFhOVXBRRDZsWWlj?=
 =?utf-8?B?eEFpcERrd043b1lNK1FXRFBzQXlWYUxmTTg3YTlzTEcvRUtscllCUFNySjRu?=
 =?utf-8?B?S21uZ3VrR3BLekdoRXc0OC85ZHZ1ZjV2MjNJbStZejRnMlFaZkFVdlYreHpG?=
 =?utf-8?B?bG0xdHBOSEZLa2R2MVBFMU9hVUNLS0xpenVGWVdnelJiVVlESEhpUVVjYW1x?=
 =?utf-8?B?UkxwZmNPZjRXd3ZnR1NUbmphQUFSSGFEdkZNMWxHOWJwYzVtc21mR0lIYWRl?=
 =?utf-8?B?c1pxL251ekNsdlM2ajY1WUE5d0duTEVLWmk4cWVPbG9yekxBdm10RnRtWmJj?=
 =?utf-8?B?aG1pakpNcUc2NzhOS3VmSTBsZGE1RnRqL1hLYXdVRmthUGZtdjRFa2dBU3lU?=
 =?utf-8?B?VVJwRlY2cDFtNk56eElnQzhXSTR6bGxqSEhCR3dyMzRqb0JmNXBKRElnaTZ0?=
 =?utf-8?B?M1JidjE4RTcyWEFFTWFJcGp4SVM3VHAyZDJ3WFIyVlRnbFJEbWU0Mk9Wdllt?=
 =?utf-8?B?b2hIZDAvZUVXaW1Rd2Eza0ZIeFQ1ajUxdVdxajJiNElaMEVxdzYyWVpTTTk3?=
 =?utf-8?B?cndpRHBVcjV1aHR2M0pXdGc5OWNjekE5SFNTbUE5Rzg3bFFLVEw1U1BicW5Z?=
 =?utf-8?B?eWVtTzY4VFBEUUxSWjJ0a0ZHcGVHQXA0cW9ad0lXU1Z0RFdkdjkwQm0xZUth?=
 =?utf-8?B?dVFxVTNSeG84d2dGRmhXNnZyZzRUU0VxN05FRTdWNGRYYy9XTGhkcDNVYjlB?=
 =?utf-8?B?emliaVVWM3UvWi9xUG5EbG9iNHVUUEdteG1DWGNjN2NjVzNxbks4M1lZVE1o?=
 =?utf-8?B?ek0xSFZhQWlsVTAxaDhWQnNXRm11ak5LRitlMi9sa2ExZEFTbkVpOFRzem9R?=
 =?utf-8?B?R08xK05Vdkgvd0NVdlNPcmxvU1Y5Z0xtM3djMy9USGpFSmoyQkhnT1V4dHN0?=
 =?utf-8?B?ZmNlWnBINTBuYk54MTNjMVoyeE0xWURxMmt4SFJ6eStRNjJUK3hNS3d2bEQv?=
 =?utf-8?B?ZHcrc05lNVQ0TzhBQVArakVNSzhyb3ZsTzNLV3k3VHBmUjhuajdES1BnMVZp?=
 =?utf-8?B?WTZObkoreG8rakt5NjdhVnNYL0hIb01jV1ArVEh0aFpKNjI0UzdOSXZPM0Qx?=
 =?utf-8?B?bnpRZVVrdERtY3lUaGhrMVBYV09RNFdINVRoOTFPcUpZYm02YUpsWm1aNE9v?=
 =?utf-8?B?V205MzRma01SN0tPL1NyWktvcVhLdUt2SEpGWk04bWwrM09CZmorRjdpbk1v?=
 =?utf-8?B?ZkNKbURpRllvOW5ZckVJYjNuWEdPemhRejEyU3h6eDE2V1E3TGJLazZsTmR2?=
 =?utf-8?B?SDkxTXdlUmVRbWg0V21RN2hyVTVDd0RoRGNRVCtxbWNuWEJsQjVsNDVpenhM?=
 =?utf-8?B?dkVlQ3dOZFZhR25IVWpybHo5VnV5alJxcXJtNVl2YTZnYkpZemY3dWt5V0dR?=
 =?utf-8?B?Z1ZSWkVYOXpCbGw1S3VkMkR4L1lrUEw4Tzg5djZEMlAzODIwSXZ5bEI4RjI3?=
 =?utf-8?B?WXFkdGNsQmNxbmVzQkRsRXRqQXJsMVJ1a2pVM0dpTU1tWUVKUlRiZUUxQnp6?=
 =?utf-8?B?ZGl1SmppeitWTmJDZmZWQkRBUEpPUEFsbEloQkM5QmcrZExZOVRpcnZCWkF3?=
 =?utf-8?Q?xystAAf2VC1wvdZ0=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30046114-6e5a-46a6-e1e3-08df51e1a03e
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:36:00.8720
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g30ZtYMTC68bOJKr1ZX4eVD2ZFqPS3Lb0csmBmCyGAyyUMG3Gna+dc1E78dLQVEQKpHWRjc/hhyLkvfCWvc+xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10360

The bitfields of the FAST_FLAGS, FW_CALIB_CCFG, RX_OVRD_IN_1 and
RX_PCS_OUT M-PHY registers are defined in the AMD Versal2 driver, while
the register offsets themselves are already in ufshcd-dwc.h.

Move the bitfield macros next to the register offsets so other DWC based
drivers can program these registers without using raw values.

No functional change.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/ufs-amd-versal2.c |  7 -------
 drivers/ufs/host/ufshcd-dwc.h      | 13 +++++++++++++
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index 4d6e08ac6ced..dcca6be5dad0 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -22,13 +22,6 @@
 /* PHY modes */
 #define UFSHCD_DWC_PHY_MODE_ROM         0
 
-#define MPHY_FAST_RX_AFE_CAL		BIT(2)
-#define MPHY_FW_CALIB_CFG_VAL		BIT(8)
-
-#define MPHY_RX_OVRD_EN			BIT(3)
-#define MPHY_RX_OVRD_VAL		BIT(2)
-#define MPHY_RX_ACK_MASK		BIT(0)
-
 #define TIMEOUT_MICROSEC	1000000
 
 struct ufs_versal2_host {
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 1abf2b1deac4..a76009b42088 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -35,6 +35,19 @@
 #define RX_AFE_CTLE_IDAC(n)	(0x4001 + ((n) * 0x100))
 #define FW_CALIB_CCFG(n)	(0x404D + ((n) * 0x100))
 
+/* RX_OVRD_IN_1 */
+#define MPHY_RX_OVRD_EN			BIT(3)
+#define MPHY_RX_OVRD_VAL		BIT(2)
+
+/* RX_PCS_OUT */
+#define MPHY_RX_ACK_MASK		BIT(0)
+
+/* FAST_FLAGS */
+#define MPHY_FAST_RX_AFE_CAL		BIT(2)
+
+/* FW_CALIB_CCFG */
+#define MPHY_FW_CALIB_CFG_VAL		BIT(8)
+
 struct ufshcd_dme_attr_val {
 	u32 attr_sel;
 	u32 mib_val;

-- 
2.43.0

