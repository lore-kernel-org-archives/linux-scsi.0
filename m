Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982109;
	b=x/CUhP09ePcPLwUJmigMi8/KWEdFNMiJLTTtskNftQ8aIw20he570KLDI3EyMuIiBBgI
	 7d6LmOdVOjStge9i1LvTpcizdp3yEHzPPKzMZxX2rMt17Ty5C76QyFvqCr92mnzXtS4ua
	 rDjufJU9qLyau7/Y94ejPchjowEIlIzKl2oGv5dYN948Jn/2VXEx+SSbSe9rR/RU8NXBQ
	 oD55cyj5bSCwVaehQ3Rdoq13tfLvL9qjNM6SFuQVtrgd2Djg3CAaLKfkxLxdhvMGPyo5T
	 L3yAjI+DGi3fUZKgkhHptN2yrnCHRO2e5s2IA9PAW9+seAarIWkNCJkXpkKE6wlkXCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982109;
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
	bh=KTpjzHNcWzZytjir3ccZwOo6tlg7YWH9nz15GXx7v8o=;
	b=4aYKMkHvsQ68R15wpRgby2pzA5SHjh7QkuzlqJG4V3gmI52zHrFiI1fJ39wz3j4Y1oLo
	 V+Y/Y2SkysnoK7H8IDQOhPZEPa25R4H22a+NeajEpp/GSTFjkYZ64FjaC0gDL4gIrWsNJ
	 FLlaLXLw/pE2Ll8MuQ+toHTQsQlWsJq3hH63nPzqD7EKv6HvvVMdEXXzBlsb6Gn/5S5An
	 cpw6Tk5ddze0Y4eQch3MMzvcS8Xz8D8DEQM9aO4subBv6Bip8405m3O+hf7pTJVN/YkBP
	 2CO/x49ReRZuM3fqXuXlqMjdURqtwg8eHUJaYiD0SA7ZwokPzsyod73ggMS5BjcecEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rQ2dzjyz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.52
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013052.outbound.protection.outlook.com [40.107.159.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1667C60A260F;
	Fri, 11 Dec 2026 09:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1667C60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rQ2dzjyz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y/XDs44xLIkiYakwbtkVHYvqXv50dswY8RtAp+B0s+7lSfTow4iwXckHIJJHA9+ygKBmM1GvddSTcivHbbgdGzqFt1rNt+p8F5a1UO2bMqNqQdEm6WzUubTqaj+SwfSMmWVXhQkUwdjkAq7tvsbXV4FkroEN8WzRVcTIgSvaH8igdWN9HPFlbgkusRx+/jA4Wi1HNKTTlhgDSxmunoQ7Uslq7iWOTPWicSOcUNAkK8v7fFw8tDzMaityQOhiNMhzLhJbo0esc67yhChx9OWff7YvmOXgLFQExh4aQyPb12ig0fCz65MwODGpz9vQQY9G1raBGYf8C+Blo8tjWp6yCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KTpjzHNcWzZytjir3ccZwOo6tlg7YWH9nz15GXx7v8o=;
 b=G169tHTs8CX2hn/Y0yjb4W6zPiWzkHFxLD/aZ/bngb2vekYWkrXhTetStJp9+nwhILXeua/Doqv/WMLXfQ2SelqpjKtcF3J1AwQf1hQEkW/dDz1pGaqqOoF6Ti8n4xyH8S2Uq/8FQH2lclS1dZfxHIviWk4LtHkdiqagCwxyTBG84GSbBBuBiPe6KWodi4CgawU2KUOIGvsBpnqypDsvUSC2e8SDV/UaoBp8xr/x5iRpFy5IryQef4KgE3dYd2NoapWpmfwDPaXQimRkbtFdzL26q0xNtGiV+08Qoq03RvXf4eJhHT2dzF9guI+4vL54/U2cu/QPuKwToJzZoFrGJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KTpjzHNcWzZytjir3ccZwOo6tlg7YWH9nz15GXx7v8o=;
 b=rQ2dzjyzSCwrJ49mQ7eS8D00Q7/lvXB9UMsdAnJgstAWiETkLpwTfhc9GAUFfcYro8XQxoH3MaRxGC/PUqaYK0Dxti4UWfKQ5PcN9CmHtYj9ebTA9qOLoqIe/IugBou7cHOwnFtAU1orkrW0K4sCOBcJZfHy3wjHOFkDVZqV0O6FvZN70VX4dvjiEyI6kiVVf5+wGh6RQj0Mv4obi52Kg/ZPrmuw9zX5p+Vczgb6atlvTvWvN7smJ3Hv0f7RGisgm1wDBm5uZP8CFSC+ZjXxJd3BH5PwXCGxkCn1129WTJ27PFfyJbZj8tLq04ZZY1Qco4AhsScXBKTDqoK+3GNeYg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by DU4PR04MB10316.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:36 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:36 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:15 +0100
Subject: [PATCH v13 05/15] ufs: core: Add common Hibern8 TX FSM polling
 helper
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-5-9c196a0a00a8@oss.nxp.com>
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
 Larisa Grigore <larisa.grigore@oss.nxp.com>, eballetb@redhat.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=9462;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=b+XIcgR5xVxfqMYAv0gggchuUtRSvrbDpZ9A9vMqSLg=;
 b=0iIHFQPjNfsPUYZSIT9RRMqou6KNPENOgnQ2jwOI4HaX+N4nhXL5o0LjF8joLJSQNlkl1A+ML
 1FJSJmJlSFABcyhjUSrAMCGGKCrZiTDxJNLFk8nxhfXNKPev7hJmHiz
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P189CA0036.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::7) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|DU4PR04MB10316:EE_
X-MS-PublicTrafficType: Email
client-request-id: 50ba7c6d-9f64-41d4-bbb3-5cb1ed8ad1da
request-id: 0bb799fe-08e5-42aa-ac89-08df576af2e3
X-MS-Office365-Filtering-Correlation-Id: 0bb799fe-08e5-42aa-ac89-08df576af2e3
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|7416014|23010399003|366016|56012099006|11063799006|18002099003|6133799003|921020|22082099003|261026140227099003|10067099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003|261022105027099003|261102130727099003;
X-Microsoft-Antispam-Message-Info:
	LTvM28NMzn7qQEC9qZs7mOedY6Ex5r0pttxnt8LZCAdFLeODqFHyxqTRblm2rcYq+/5edeQVLQhb1c88P4ELJ7wwZP6D4b06KyGkMV4txLFlFQpOygrnUVdLwLKe+ic5YutZGHHPw5MeCez9URnCOmW6V9NQnlbCDVqRKIHqsiDv6Go+nmWpvIjx+zqgCVRezHCO9SU42NG0B35WRXVoUHZq5ZNnQSq28k5NEY1symN1OsOlMGbPWEnPT2OW5SgFP188pPp6a+XKmvRwM9Uip0cxxO4oK5sssI9WJP/btdEoDAMXdtRy/wrR13c6A9FEdaqtsJpE4etSallvkboOg3XSrO2BvLFSpnASqP4S0eyyjkubELTTHRuzGJDkfdhRDiXrPTu8wdyNukmzmc5DgEjZ/MN11TxG968O2qgZqhSlyS8po18r46fKV0rU2UufnWEuARF3576q7wOfTUNLiSSTnXc5RUtw7x1okm6ZND1w19WJ0SR8+Tm9O2P+mdAZgUUZGWxLxRh9jeDbGCG8nvYuFZr8OqzulAaVqOKQpkfMN1+Kc5Yye1JWPDK33CQ6QjQF2PZW6OwFBJltoVuJKGNw/QCQZDzaXdUOD+V40zn9qOpeFFgGLsJufuICkYM2TmfsieBIJcAQSWNiOYe/ea8YhC0ZZDI3J08cAmZeFXDTSBM+NaUZKJeNfCPsnCHL+kSPV/0mFPqukZeT39tfpQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(7416014)(23010399003)(366016)(56012099006)(11063799006)(18002099003)(6133799003)(921020)(22082099003)(261026140227099003)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261102130727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TWFYWWxxZnh6TFFGSWRyVXJCendsMlpkK241UkgzUm84d1N4aklDbUpoenBC?=
 =?utf-8?B?Vndub0U3b0dWdU9XMHVFaTB5RWVMbnVERlNZSjI4czBmY05UbFBKMlFkV0xi?=
 =?utf-8?B?NHc0STltR0lycmFTSFdhbWp2L0hEZW9qOFQ1QXZ0RndiY2RsWnVGaTZjTmps?=
 =?utf-8?B?dk1JRUpNZmh2UHkwYlB6and5MHgwVkdOeG56NVNyZHNnUTRxV3JLbXlsbUJP?=
 =?utf-8?B?aEdGU09TNmRmaXMvWE5yNW4yVUtBZlpMNEw3V1VIM1ZPNUYrQ1V2K0JVRHJS?=
 =?utf-8?B?NVl4ODBSS2tuSERqaHRqYnpya3A5V1FRcTVFZGJMRUdCVU93a2JOcThvNGJa?=
 =?utf-8?B?cGZnL2tNYkF1UzFXem5aSFpucU0xNDQ3U1ltOG5QYmFjT2xwVGRDeTlBSlI5?=
 =?utf-8?B?VDVUaFJEQUE1ei9hcGEyNVNVWDhkdHE2anp0bHlhbEpuSlJoWW4rL3M4QXdB?=
 =?utf-8?B?a1AybnNCc1M4bWJxUmREbTFaa1pOdllyWjRua01QeGZSaFVsd2JscXY3ZDU1?=
 =?utf-8?B?OWxZL053VmhMVjJ5M2R3VHdFRDh6SURvWVE2c3dtRnlITnRKRmp3bHlud1Bn?=
 =?utf-8?B?cUZzRnhiMGR2VWVORkFEWWk5K3p0amJVbnIrNmVwRktaa09ZdS9qaGRLWUNG?=
 =?utf-8?B?b09hRHg0aFVReVJIVys3UWlDazM4bVcxR0ErZkxRSGgrdFFoN0J4Qm50ZHM5?=
 =?utf-8?B?dTlQb1RKOVJZSnJ1UEs5SGJkdzVaNzFJMkorQVZheFAwOFpYZlBvN1NEVm9F?=
 =?utf-8?B?Z2hlUjZoOEtteFlQN2FqYm5OdHRBNkZka09nNGxJRWhHYU9KTjFETzJEQjho?=
 =?utf-8?B?amhqVkhlYytMR1oxSjhXbWVjQU92a3BRTFpmZThBU2lvMVpzd2VZdEpQTU1a?=
 =?utf-8?B?a3hLNmlKeXFhK05TbjFwa2tKT3Q0Y2UrdmhaRXROeHF0K3AzaWhLMTZ2T0w3?=
 =?utf-8?B?U3hwS2ZheEZoS01vaW9uTGJEaEE0b2Fyc3hjZ0RCVDBZdnVaWThuVWhHaFhj?=
 =?utf-8?B?UjZBeXNSeGJwT1R3MkVCL2w1OW0yUm53aW9DSjZoOEhxenQ1NXA2K0dnOElx?=
 =?utf-8?B?bHhiZUZoQXlyanRXNW5rVjFpODFsNDlNaE5qbzVYZHZiTnl0RUpselFxbTJE?=
 =?utf-8?B?Qk85UDFOVFVlV1RHRG9FV3g2ZGZsOTFUTDI0aUJuMkRsckhCS2dFeTY0TDR2?=
 =?utf-8?B?MW5TaTRaQkRNU28xamZkS2VMQ1NlVGJ6VGVxb3BsbXY3YmpQTE5UeWZJVjlP?=
 =?utf-8?B?K1UyUnVMdWJrZSs3a2pUS1ZObjJKK0p5ZVNNV05EUlVNSEdqVjV0SmVxOE5T?=
 =?utf-8?B?ZlY5S01hL2MweGl6cFRaVmxDWWtIekNFT0trcUhpdjBKUS9mNFd5VCt5SHdu?=
 =?utf-8?B?SEYxMm9CeTFvMGJ1SWhTMTFETFdGV1p5S0FJcVZTa0Exd3QwSWs4S3pkaG8z?=
 =?utf-8?B?Z1dHeHFvVHJwTG0vNzZWdDZKMGVMWTdTaWlzWHJpT0t2elp2TDhSY3dva25w?=
 =?utf-8?B?ZE1UUk5SQWVGQTNzSHl5emttdTcrNU05TXRYSUViUXdBNGdjN1hvWkJURW9E?=
 =?utf-8?B?Rk5DeVV4bWJxWXB4V2xJMGNyeHpsNlJyanpicms0SjR5dFRzTkJmNGNDamtr?=
 =?utf-8?B?VXNDYzIzeEwxaHBucGlTWW13S3pFejY1Q0ZUVmpCTnZ0ZVlBVUg0aWU1bUZD?=
 =?utf-8?B?ZkEzY2dXSVlaZ1M1OTBCMG1xQ0hsSEVRd0JOa0FSVFVQcVoyakZvQ2xNLzA3?=
 =?utf-8?B?UGI5OVJhWFFIQWI3Rk1GN0hUZ1pBQU1IbnpLbnZEZnV2R0NWdnpmMG1GL25J?=
 =?utf-8?B?bmw2UUdkTGFWM3lGdWZEaVJKSG1oRUpvTnVmVFNNRFI4ZjFNR3FGc2ZsZXpF?=
 =?utf-8?B?R2VncEdDa0NaendjNm95V2pSeUt2bndvT2Z5Q21iaHhzNHBkd0wvaTBScVJC?=
 =?utf-8?B?b2ZDZjcrQ2ZZdm5EUC94NUtvZEhqMWZaNWVqQm1ZRE9tZHZPaHBqYmVNbHE1?=
 =?utf-8?B?bVVlZnRGblFQSTQ2b1g1S2ttR1N4SVZCQWdCbmVBSUpRRW9SczdwaDd6bjhT?=
 =?utf-8?B?WFR0bnQ1NjRBazRrdmtrckRNc0pBWUlqSlg1Y1oxMFIyMmVmdzl0TXc2QlJn?=
 =?utf-8?B?emQ1THdXMElMR0F2SHYyQ1RYSXJGVlE5ZVFpZ3dzK3Y5UW0wK0VvTjY0YWhT?=
 =?utf-8?B?TVJBNk40WDlMY012d0xFTmZlR3p6SG40dEk4RmljOGNnaGxJdmUrcGlNY3N5?=
 =?utf-8?B?OWlpSlFRc0I4aFY0UnJaU2NnRG8wcEtzSkhEcW5DbFZtWG4wNU11dWtubnFt?=
 =?utf-8?B?emxZeStua1VDZEo0OVVLU25LdlJJcS9TQkZNT1pJNUpqcSsvSEFLSzZycGJr?=
 =?utf-8?Q?11QcpE97LWyOWVZw=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bb799fe-08e5-42aa-ac89-08df576af2e3
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:36.3634
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wVzUq0H3qOPZz/DrY6p8gTTGyENKTYs0fo16KbdN/rzMNFtD+Gj+t4p1KIjur1Z3sdrtMf5U6/+1UOnWO4xvhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10316

Factor out the common logic used to poll TX_FSM_STATE until the TX lanes
enter Hibern8 into ufshcd_dme_check_tx_hibern8().

The HiSilicon and Qualcomm drivers currently implement similar checks
using the M-PHY TX_FSM_STATE attribute after PHY bring-up. Move this logic
to a common helper in ufshcd so it can be shared across host controller
drivers.

Switch the HiSilicon and Qualcomm drivers to use the new helper and drop
their local implementations. While at it, normalize the "TX lane failed to
reach Hibern8" error path to return -ETIMEDOUT instead of the raw
TX_FSM_STATE value (qcom) or -1 (hisi), so all callers get a proper errno.
A failed TX_FSM_STATE read that completes with a positive UIC result code
is reported as -EIO. This is an intentional, harmless change of the
returned error value; the pass/fail behaviour at the call sites is
unchanged.

This also prepares for reusing the same M-PHY specific Hibern8 check in
a subsequent commit.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/core/ufshcd.c   | 109 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/host/ufs-hisi.c |  48 +------------------
 drivers/ufs/host/ufs-qcom.c |  42 +----------------
 include/ufs/ufshcd.h        |   2 +
 4 files changed, 113 insertions(+), 88 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 73d645cee6f9..b05683405ceb 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -4496,6 +4496,115 @@ int ufshcd_dme_get_attr(struct ufs_hba *hba, u32 attr_sel,
 }
 EXPORT_SYMBOL_GPL(ufshcd_dme_get_attr);
 
+/**
+ * ufshcd_get_tx_fsm_state - Read TX_FSM_STATE of a TX lane
+ * @hba: host controller instance
+ * @lane: TX lane index
+ * @state: returned TX_FSM_STATE value
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+static int ufshcd_get_tx_fsm_state(struct ufs_hba *hba, unsigned int lane,
+				   u32 *state)
+{
+	int err;
+
+	err = ufshcd_dme_get(hba,
+			     UIC_ARG_MIB_SEL(TX_FSM_STATE,
+					     UIC_ARG_MPHY_TX_GEN_SEL_INDEX(lane)),
+			     state);
+	if (err) {
+		dev_err(hba->dev,
+			"%s: unable to get TX_FSM_STATE for lane %u, err %d\n",
+			__func__, lane, err);
+		/* A positive value is a UIC result code, not an errno. */
+		return err > 0 ? -EIO : err;
+	}
+
+	return 0;
+}
+
+/**
+ * ufshcd_tx_lanes_in_hibern8 - Check TX_FSM_STATE of all TX lanes once
+ * @hba: host controller instance
+ * @num_lanes: number of TX lanes to check
+ *
+ * Read TX_FSM_STATE for every lane and verify it reached Hibern8.
+ *
+ * Return: 0 if all lanes are in Hibern8, -EAGAIN if at least one lane is
+ * not in Hibern8 yet, or a negative errno if reading TX_FSM_STATE failed.
+ */
+static int ufshcd_tx_lanes_in_hibern8(struct ufs_hba *hba,
+				      unsigned int num_lanes)
+{
+	u32 tx_fsm_val = 0;
+	unsigned int i;
+	int err;
+
+	for (i = 0; i < num_lanes; i++) {
+		err = ufshcd_get_tx_fsm_state(hba, i, &tx_fsm_val);
+		if (err)
+			return err;
+
+		if (tx_fsm_val != UFS_TX_STATE_HIBERN8)
+			return -EAGAIN;
+	}
+
+	return 0;
+}
+
+/**
+ * ufshcd_dme_check_tx_hibern8 - Check if all TX lanes entered Hibern8 state
+ * @hba: host controller instance
+ * @num_lanes: number of TX lanes to check
+ * @timeout_ms: overall timeout in milliseconds shared by all lanes
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int ufshcd_dme_check_tx_hibern8(struct ufs_hba *hba, unsigned int num_lanes,
+				unsigned int timeout_ms)
+{
+	unsigned int i;
+	int err, ret;
+	u32 state;
+
+	if (!num_lanes)
+		return -EINVAL;
+
+	/*
+	 * Poll every lane until ufshcd_tx_lanes_in_hibern8() stops returning
+	 * -EAGAIN, i.e. all lanes reached HIBERN8 (err == 0) or a real error
+	 * was hit. A read error has already been reported by the helper.
+	 */
+	ret = read_poll_timeout(ufshcd_tx_lanes_in_hibern8, err,
+				err != -EAGAIN, 200,
+				(u64)timeout_ms * USEC_PER_MSEC, false,
+				hba, num_lanes);
+	if (!ret)
+		return err;
+
+	/*
+	 * Timed out. The poll helper stops at the first lane that is not in
+	 * HIBERN8, so read every lane again to report each one that is stuck,
+	 * together with its TX_FSM_STATE.
+	 */
+	ret = 0;
+	for (i = 0; i < num_lanes; i++) {
+		err = ufshcd_get_tx_fsm_state(hba, i, &state);
+		if (err)
+			return err;
+		if (state != UFS_TX_STATE_HIBERN8) {
+			dev_err(hba->dev,
+				"%s: TX lane %u stuck in TX_FSM_STATE %u\n",
+				__func__, i, state);
+			ret = -ETIMEDOUT;
+		}
+	}
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(ufshcd_dme_check_tx_hibern8);
+
 /**
  * ufshcd_dme_rmw - get modify set a DME attribute
  * @hba: per adapter instance
diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index 3e3d44ee0c14..5217e2e294f8 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -22,50 +22,6 @@
 #include <ufs/ufshci.h>
 #include <ufs/ufs_quirks.h>
 
-static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
-{
-	int err = 0;
-	u32 tx_fsm_val_0 = 0;
-	u32 tx_fsm_val_1 = 0;
-	unsigned long timeout = jiffies + msecs_to_jiffies(HBRN8_POLL_TOUT_MS);
-
-	do {
-		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(TX_FSM_STATE, 0),
-				      &tx_fsm_val_0);
-		err |= ufshcd_dme_get(hba,
-		    UIC_ARG_MIB_SEL(TX_FSM_STATE, 1), &tx_fsm_val_1);
-		if (err || (tx_fsm_val_0 == UFS_TX_STATE_HIBERN8 &&
-			tx_fsm_val_1 == UFS_TX_STATE_HIBERN8))
-			break;
-
-		/* sleep for max. 200us */
-		usleep_range(100, 200);
-	} while (time_before(jiffies, timeout));
-
-	/*
-	 * we might have scheduled out for long during polling so
-	 * check the state again.
-	 */
-	if (time_after(jiffies, timeout)) {
-		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(TX_FSM_STATE, 0),
-				     &tx_fsm_val_0);
-		err |= ufshcd_dme_get(hba,
-		 UIC_ARG_MIB_SEL(TX_FSM_STATE, 1), &tx_fsm_val_1);
-	}
-
-	if (err) {
-		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
-			__func__, err);
-	} else if (tx_fsm_val_0 != UFS_TX_STATE_HIBERN8 ||
-			 tx_fsm_val_1 != UFS_TX_STATE_HIBERN8) {
-		err = -1;
-		dev_err(hba->dev, "%s: invalid TX_FSM_STATE, lane0 = %d, lane1 = %d\n",
-			__func__, tx_fsm_val_0, tx_fsm_val_1);
-	}
-
-	return err;
-}
-
 static void ufs_hisi_clk_init(struct ufs_hba *hba)
 {
 	struct ufs_hisi_host *host = ufshcd_get_variant(hba);
@@ -224,9 +180,7 @@ static int ufs_hisi_link_startup_pre_change(struct ufs_hba *hba)
 
 	/* Unipro VS_mphy_disable */
 	ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0xD0C1, 0x0), 0x0);
-	err = ufs_hisi_check_hibern8(hba);
-	if (err)
-		dev_err(hba->dev, "ufs_hisi_check_hibern8 error\n");
+	err = ufshcd_dme_check_tx_hibern8(hba, 2, HBRN8_POLL_TOUT_MS);
 
 	if (!(host->caps & UFS_HISI_CAP_PHY10nm))
 		ufshcd_writel(hba, UFS_HCLKDIV_NORMAL_VALUE, UFS_REG_HCLKDIV);
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 339209e43e13..059be29f32c6 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -413,46 +413,6 @@ static int ufs_qcom_init_lane_clks(struct ufs_qcom_host *host)
 	return 0;
 }
 
-static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
-{
-	int err;
-	u32 tx_fsm_val;
-	unsigned long timeout = jiffies + msecs_to_jiffies(HBRN8_POLL_TOUT_MS);
-
-	do {
-		err = ufshcd_dme_get(hba,
-				UIC_ARG_MIB_SEL(TX_FSM_STATE,
-					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
-				&tx_fsm_val);
-		if (err || tx_fsm_val == UFS_TX_STATE_HIBERN8)
-			break;
-
-		/* sleep for max. 200us */
-		usleep_range(100, 200);
-	} while (time_before(jiffies, timeout));
-
-	/*
-	 * we might have scheduled out for long during polling so
-	 * check the state again.
-	 */
-	if (time_after(jiffies, timeout))
-		err = ufshcd_dme_get(hba,
-				UIC_ARG_MIB_SEL(TX_FSM_STATE,
-					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
-				&tx_fsm_val);
-
-	if (err) {
-		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
-				__func__, err);
-	} else if (tx_fsm_val != UFS_TX_STATE_HIBERN8) {
-		err = tx_fsm_val;
-		dev_err(hba->dev, "%s: invalid TX_FSM_STATE = %d\n",
-				__func__, err);
-	}
-
-	return err;
-}
-
 static void ufs_qcom_select_unipro_mode(struct ufs_qcom_host *host)
 {
 	ufshcd_rmwl(host->hba, QUNIPRO_SEL, QUNIPRO_SEL, REG_UFS_CFG1);
@@ -638,7 +598,7 @@ static int ufs_qcom_hce_enable_notify(struct ufs_hba *hba,
 		break;
 	case POST_CHANGE:
 		/* check if UFS PHY moved from DISABLED to HIBERN8 */
-		err = ufs_qcom_check_hibern8(hba);
+		err = ufshcd_dme_check_tx_hibern8(hba, 1, HBRN8_POLL_TOUT_MS);
 		ufs_qcom_enable_hw_clk_gating(hba);
 		ufs_qcom_ice_enable(host);
 		ufs_qcom_config_ice_allocator(host);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index be62165b785e..09ad11f7165f 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -1505,6 +1505,8 @@ int ufshcd_make_hba_operational(struct ufs_hba *hba);
 void ufshcd_remove(struct ufs_hba *);
 int ufshcd_uic_hibern8_enter(struct ufs_hba *hba);
 int ufshcd_uic_hibern8_exit(struct ufs_hba *hba);
+int ufshcd_dme_check_tx_hibern8(struct ufs_hba *hba, unsigned int num_lanes,
+				unsigned int timeout_ms);
 void ufshcd_delay_us(unsigned long us, unsigned long tolerance);
 void ufshcd_parse_dev_ref_clk_freq(struct ufs_hba *hba, struct clk *refclk);
 void ufshcd_update_evt_hist(struct ufs_hba *hba, u32 id, u32 val);

-- 
2.43.0

