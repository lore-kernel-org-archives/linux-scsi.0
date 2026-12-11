Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982106;
	b=Tf/68oH09lnsagOvbZIR76zCakZgpEJPh0FezY1cDsMe16fiOUOvdI0m0dnkchKO2Bbe
	 5hvWYKztPwaFbwwElvfQbnBAsia+kWku65aoAfp2gQm0n5T59Zyq2uhCbLy0Q8mQlh0OV
	 XkCL9eCssP8odUZO4kUpcR0sf2v5dsAvRDz1WpqP5k1aHqocA5zRIlNc09N0JPxqvwUKe
	 FYvpjEbjjjjEZFwDat8ZHw6kKnOaPeAdLy9yKZIXoOdKfp5Dv2eJOKFrL+tygFeVOB7/F
	 GQogPT7MYHFn04kbt6LyMFE/cb4Z7Oq6cn2K2zB7gpxlYkqE2NuTC6G9c82DldmvEvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982106;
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
	bh=ApA8pq811NsTV6qyMHdsWvUCB2dDISjHzr1gWZkuBnU=;
	b=Z5gFvyyHTgl8O63kMKqx4uXPaZtrzt/wAm1qNJmAdL16OoYRE1mrdbHIPuMVL5EWf5K5
	 B+ZidyDLiZ3K/p+43pzj51fgJ4fPVPRtM8C7XCOkNOPfdBQZ3QrzK3QUHb/TNPsKWU3xq
	 wPQtZCDHFctGQFpHoeUS1tveQgzASunPBOB4l4IJIBir/ZwKGea15epbPdXPCnrKY0/b8
	 7sBcSkPTu3OYDygC5vcT8JGWGqKqupNFM2dfMAaxU/pG91F5FZEHYcOhWvChjlngIsXqx
	 TKiuF27LD117ePGXQM0s5QeI9nClLWh7yU63apXz0hn+d5Gwq/XCPKxYkTBDuA7BZcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AatU4REd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.69
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012069.outbound.protection.outlook.com [52.101.66.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2976960A2608;
	Fri, 11 Dec 2026 09:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2976960A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AatU4REd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fDsS3H1xxpepEYfS0p8TFDP/EHPbmMaLAuai5SmAtUO6+OFyk52DQqO4ApeH1c16UJuFJdQCXuaABBdOytKYN/iLHkbHwL+xbqRmQvbfY+aNMTY3OPPp8VjSBe8YokvP2OEbjKDQyU0Mze9tJfZ+1ZK6dXctw/gWRa0WMxwSKU3ibbT4g4cOusg3kWG0+iLP66/aP0r2Cz7fIusSZBdNM/RofWcbmUZ0gYbC/ZdCOj0064ZSXdJ9vysFfjVCEmQZY86318sBd2i2A7c8tXJraWDPtGpeBGsNRSHoCEJPE5IptHBCKC0gJyE6ti1hIqJ9EItmNW+Ahmy/cJIWvSNoOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ApA8pq811NsTV6qyMHdsWvUCB2dDISjHzr1gWZkuBnU=;
 b=kO2WsmxZ65OpGAOqfC1fEuK6cguX+23bZ2eQ4B9ujADrtZcdvayaZksHBH5DsFJYkdIdUZiE/SAPhvLO7vCcMqxEQy9//oECUmRxZL2Xjei0i33NKIAcQE1kk5ThcqVhsLDo6jkrWHihPp1cKwEZGg70l+036lyy24hlsWv6KEK8s5rutvdpsbgPDBvLiFZWo54ryQleEw82hPQz/nPflUv8vMKXvyB3jrnTiG/zU3lXWcbzE2Ahc8PSajfNZupSgoQi6x8FJdknRYvfGKq6EL0z7Ov1Es4o3zBZfxV1dFmCezEsBkPxZcVguUTVLWCw23H2CyBP5TomxzwYLuH6Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ApA8pq811NsTV6qyMHdsWvUCB2dDISjHzr1gWZkuBnU=;
 b=AatU4REdhqNi80Km21PTtvCOphswcOD9wCIgVbA4Qh8xH9Tax69auxww124XYk0UMOZdy7jV4TiL21HRWH6FmaHcvWMg5hyYZbWDhjKz9lM/WaBDS00jj5+BPKKQ8WhYnv9Io1f6dFaa3O69G+bIWdI4WA22SG2Q/C9Vp8gBl0HY/7tUP7Pn6VHJCiXhFsHMZOLX7HLKoFJ8yJGcUCKfgRW2K49oXOdgopR4ux0wHWjIjwxl0yugUnSWNssDYhb23iFywR4G5tC6MEKFFry/bcl9rkSjJq7wqBC50JgZGM94roeaSzOvcLPB8BCPwTzqztY1BOtywbbIvIxJfG4Hrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by AM9PR04MB8065.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:38 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:38 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:16 +0100
Subject: [PATCH v13 06/15] ufs: dwc: Move Versal2 M-PHY CREG access helpers
 into ufshcd-dwc
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-6-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=10425;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=9RAKmLFhADjt+6uzQJ+UzFSzjkAffJGQInKNZDFX7po=;
 b=XKwKFkveBenQ8WFIYNpyUQctFr97cCtPEQWRlVACtvTxLh6rK+hv+B59LmHX0NmowY7bbWY4C
 4dodvz3WVqeDi+YjPRWEmcdy5sxf4yvXsNtoKhvoB4g1tM3Pjb91WOK
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P189CA0041.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::15) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|AM9PR04MB8065:EE_
X-MS-PublicTrafficType: Email
client-request-id: d6988ba3-386b-48ff-8098-45473b0b4d4c
request-id: 0cc9ed8a-28ad-480d-5513-08df576af3e0
X-MS-Office365-Filtering-Correlation-Id: 0cc9ed8a-28ad-480d-5513-08df576af3e0
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|7416014|366016|376014|11063799006|56012099006|6133799003|3023799007|921020|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261102123227099003|261102130727099003|261021123027099003|261022105027099003|261009223027099003|261021121427099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	ZqxmNr22C5lq6tth/NSj12cwjKnqQ8LUKAL9xczTDODBuqdgWpUJgRkMkGANBy0VvnR7+3gCwjWqPRPdyA2RlfVbTiUSgpcrkgeOAyMmNREWpdrR7AlyRE2wEVODC/9QpDUotSsHTWLDMRZ86Uqym7jsiea/qfVP71W5LlExSe0P8+yajj4ZFAAd6IIOQMF1NTgJdTSos2FTX1ODcsrG7wDRy22+cUcQz58hY/hdp5iENv2KQupg3riEfMdMc8U0eOF5ZJ9i5zZhnRD8WwkLzFLECPxSYE9hcdbspssepXbvAIK57PJbU//20dpYS6v6nhFmDvJ3NdPdLvGV1xETMhszA5W/AhOheC/Eq7RxghcdfeSEGDhh1gLV3N4zAPPNFYiGnjzlOm+9upVkS8o3wK67lszeGcIYycZ2vz6j541D2npYIlqkFk/pgJJLhfpKPa3Kc+B1ySyAg53sHX+3h5FPBTNr3NaNsdjISKj7FDHg6cV3NgBNZnXW/Z80n2xuWtufIrZf/WusYyQfmLoXouLdfW9eS8O1CR39JfCm5d60KKdnOk/2NH/4IgiOv9Qfl0/tU5OvtrcmMwxwZmpklZPKOHh+26a1Qki8g5boWXggrSEiiBFvsiAWJknV2mbhJtPejyGznyZe0tg8dyf86DgyNn8dfduBn92+2DUlctQ7y9//vpFazu1kPPW7zpKOXZsVCvp8x8XSsEexyz2Pfg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(7416014)(366016)(376014)(11063799006)(56012099006)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261102123227099003)(261102130727099003)(261021123027099003)(261022105027099003)(261009223027099003)(261021121427099003)(261022075727099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QnBCeEhyTWlFZmNCUmJSam1ZUldSbnBMV2hBVkJSYVYzU0RHc0VnNlNOMEVn?=
 =?utf-8?B?RkgrQjkrU1E2UDJ0cmdTNVo1ZndqeWNoRExWdldwdDJGTVNkdmdzWUp0TXhm?=
 =?utf-8?B?STY2VFRaaVFhRHQ3YXBHbi82VU95RU1kVE0wc2k1T1Z3c1d0bHNGY3lMR3Rp?=
 =?utf-8?B?K09qVkxMQUx5T3dmZEsrMytoOUQzUERSdGxGcm04ZUlKL2xTcE5OUENUditJ?=
 =?utf-8?B?cXd2RnBIRFpFaCs3aW82dERKcXg1V2w2a215UDJsU09hcDNtdUk1ak1DQlpn?=
 =?utf-8?B?WFc3c1BsK1pYNXc0SlphNHdrMnNsSkFJQzJOQis5elNFM0JpRHRDQkV1RjAw?=
 =?utf-8?B?ZjlLZ1RxVmlPeCtMcHFmL0dSYkRwQ1N0eXh5R2RGVHZTcEU4a1pWTElnRmRJ?=
 =?utf-8?B?MS9saWJQNy9RUHNoa2paeU5Db1JnRGZQdUhFV05DYmxvQzVuQmsvRHdKM1cx?=
 =?utf-8?B?bm1RUU5tbXhxUmtrNXhFaUFpTHlPZmZIREk4a3FkNC8wQ2xQV0lOTHBpak1O?=
 =?utf-8?B?WVh0b3lwREdjSnVKakhUVEYrVDA2R0FaODRVMnplbnRsZWxKSGxzblppS05J?=
 =?utf-8?B?aHZMQmdKR2lGSXM4MzdUVmhsQmRRR2FUQ2JnRXJwa0JNRVN6WWF2aXFOYXBx?=
 =?utf-8?B?Z2dpNjNUUWlvOGEzVS9tZVk1MGVYaW4wZElRMFFuYzhoUmlnb3VWOUduN2ha?=
 =?utf-8?B?Z082Yno0cjJZdkdVUHBzeU9jOFRRWVRVSnFXQkRPOFcwQitNSVZOYS91RWRE?=
 =?utf-8?B?TVFUT25paGZScmZFZWFvOGVzNS93UWhvUU1CRkNYYzlDR3VMaFNaeER5R2M5?=
 =?utf-8?B?NkxiR2drNm5YTHUzTEQxWEhwSEtUaUMvSmZmRXdEem5YMmxocDZCbEVPYWhm?=
 =?utf-8?B?RUErSDg0QmxHYVA3eWpRalhaSGx4b1YyNXRsUTN5OHEwUTdYL2srTGhXcUY5?=
 =?utf-8?B?emNuOVlrdlMyYjRwcTlaVlEyZFEzbzFqUjVTcWRpeTdYakwrV215ZFBvSU5N?=
 =?utf-8?B?V2pwanBTTHJPNkkvRkFWTUFsc2hkcm9xNXVBczhXeHMvdFpOSkVtQXFLVFAz?=
 =?utf-8?B?L3ZvTk9aa0lJQWdoRXZ6U0I4b093anNOR0t6bWhBRzkzeHQyY1hDVHlkRU5s?=
 =?utf-8?B?V2ZBSTA4ci9YZWM0Mi9VOTJTR1JCVEJWMUIxV2dCZnNldERya1Q5NjhkdkFl?=
 =?utf-8?B?Vis3Qm90aUpIZ2E1MmVFUUZNTGpIQUN2SUp3TEZCdnF4N3hyTTU0bUlBUnZV?=
 =?utf-8?B?ajU1NmdtdmFKYng2MDF2OEJZRkEzQWhrZlBjalllN0VsdjNDcHJzR1R2dk1h?=
 =?utf-8?B?Wmk1RndHeVRCQlFqWEhPb3hiYk1OZjczMUZkK0oxK0V1N1p2SlgxLzgyVWdt?=
 =?utf-8?B?M2taUG05R0FLck8xSUh5ZllESnpQSFgzWlhFSlpzTTFVbU4wN3FwbXV3VDB4?=
 =?utf-8?B?RGUvRjloNXpYd3RuVm9rRGlRajYzbENtSGUwdVhBck5sWmFIMkhkM1JtbzAv?=
 =?utf-8?B?QzN1amU1WTR2QURreVdRK0p3elA0d0g2TUd4WjB4b3JEOWZiYWtwTWR0elhs?=
 =?utf-8?B?QVFQeitFZHoxSmJuM1g0Q3Z0OEx0ZlVLVUlrRVFQNTBjOGdhL2JzV1ZMZTJw?=
 =?utf-8?B?MDd1WDR2UExxb1VvNzdUZko1UWhRdWtIQ3k4WFIrZk1aK0t5cFRYK3JQc3Mr?=
 =?utf-8?B?NWZ4WGtHTEN4eWcvL0RwU01IRWtRQmh2Qlc2STlDbGFXVzR1Y09kL1hIOEdV?=
 =?utf-8?B?SVhMOU1jQTVXUVpKcjZuakdJWm41MWFmTldNYzZKeE1DeVdzRW90Y3NTRFJV?=
 =?utf-8?B?UFZrTG04VllLNTRiTFpkSVR5MW5YRHBiUE13Q3lsWkl6VzZVMlhsdWVGSDNU?=
 =?utf-8?B?aC8xUjFMUmltNVl3LzlFRmtPREpVa0h6S0EzMjFjZjgyT2xyTlc1TXRVM2M5?=
 =?utf-8?B?NVM0bExpT3ovR3FWR1RRYkFpQ2F6bDV4QWc2dXNMb21YaVdsQytMMUNKbm0v?=
 =?utf-8?B?eTBKWE5lSTRvUy9pY0lZTDBYQlg4R3VNdlZ0TkpWSFF4d3cyeWpsY0ZadWQ2?=
 =?utf-8?B?eWtBUVhwMG0wMGtpcFhUdUNwNm5DMTBMTjVHTnc1WUxYRkg5K3ZqR0ZFN1By?=
 =?utf-8?B?RFRlWXlKMDFFeS9vb0I3L215dzJsclRJNHdmalQwYlZBc0oyQzFrSFFNNWxh?=
 =?utf-8?B?L3crbzRkNGkyOEtSdFVxMDdQRlpTSUxMY0p2QnNGSldtdGJMWThyYkRDQ1dr?=
 =?utf-8?B?aXhkeVRJOUVzanlGcDQzQ3BvVmoxT2VVejg5ZlgrdUxOYWYrUTRIQ1dlaXFX?=
 =?utf-8?B?Zyt3SVFHYUJHamlFbGdoQVlVZ1ZRTEdIeCtKYUlqYTJ3czRFMjdUTmVkclN0?=
 =?utf-8?Q?VWGLqM99ueq0ZsPY=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cc9ed8a-28ad-480d-5513-08df576af3e0
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:38.0197
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7ENWD1fRWp9dFlakPAWRmL78ieJJb8K3pedjiUB+19wFfoDMGetME7gRBIrtWu30PPYLPSGGBObcawBDWDpWBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8065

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

Update the AMD Versal2 glue driver to use the new ufshcd-dwc helpers.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/ufs/host/ufs-amd-versal2.c | 85 ++++++++------------------------------
 drivers/ufs/host/ufshcd-dwc.c      | 69 +++++++++++++++++++++++++++++++
 drivers/ufs/host/ufshcd-dwc.h      |  2 +
 3 files changed, 88 insertions(+), 68 deletions(-)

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
index 71433b4d04aa..37876e863672 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -144,6 +144,75 @@ int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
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
+ * Return: 0 on success, non-zero value on failure.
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
+
+	return ufshcd_dwc_dme_set_attrs(hba, phy_write_attrs,
+					ARRAY_SIZE(phy_write_attrs));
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
+ * Return: 0 on success, non-zero value on failure.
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
+		return ret;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(CBCREGRDLSB), &mib_val);
+	if (ret)
+		return ret;
+
+	*val = mib_val;
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(CBCREGRDMSB), &mib_val);
+	if (ret)
+		return ret;
+
+	*val |= (mib_val << 8);
+
+	return 0;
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

