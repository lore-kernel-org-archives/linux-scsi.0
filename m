Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939304;
	b=dM6RlyYlLI4rebQIjVJvjkrDj0iZked7l400ifa50VpiYfxsInoCEhhZ9Mtch+MCd4Fi
	 8VSPpWS7DjkvFcC7azIPcnxkDr8YaiGTFha7pr2mlt/GpwvsUh511fUdKne25iXUJQS+L
	 cAozizmgJPf+qHheZRatQR+UC+fPPMokv1FSQHBH6opsefOtyrPH6s5My5bIRicMAG6hY
	 Ldt/RACi4btngvw3ejZvnO9z5Imha0vF792vp+fZeKz5Yi0/uycCEchXzqXTBPDEh9xSc
	 thWdYTK/CdJ6LmiIhuMizYuq1Vz+EtUNNnIvjm0TvPIkiIwWRQcT6eGitRIbL4ZD85g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939304;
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
	bh=1Ht1H3ACFA2aqSb/NUomOvvf1vAN/H9SjHM/5XHB0N4=;
	b=W/ImdLWu0pPtySLKM28vB8JyIkkYlWCX9W/kHR8rUKWZ3r8lhU9knZy5tL78SSEdJVV3
	 U45dGnZHN+0KtakJ4iM5O46BWjk/pFMdBCnAiIW5PeeqIw3Oc0FwmU5SSrwtVPWad022J
	 FxFWgqxiWIKGUiSKPcBPUXWpivFre45RIsc8NgvjXhZiwUeObnofkYLXWEQevqgk5Pr1C
	 fWknTYq+5hOz/3yFIAUhCbnMe1HwGTDZ+2DNwu4kxQjhEdYdmJJqT2gVOhpqUBWQGRUxh
	 2QxWahWnhT3dM0qLKORsAsKwjkVjUn3Z/FoqepMsFKRHFFcRwdtnOH+jAIZyscdnA5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dh1fk612;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.10
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010010.outbound.protection.outlook.com [52.101.84.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308FE606A334;
	Tue, 22 Dec 2026 11:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 308FE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dh1fk612
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VqT1GOGF4E6omBttA89yO7CB2S3kl52UPo35nit3I2MnZXBqxAzeSmVZzn3fhwLc0OexO195nZHgf1OlRIi9sXOKb1V+/fw3k4rXVAJi8OI0zEA6Q+SwOrC5bc3F9bvlczrOkH4ZS4FCwe7ZIsTlryVfZ0CISNr05tc3ceKHBSdV299jgeEjNpYsl+qpJSmP6VvRrT+FrPwTAYAeVJr8bY/Qxy07tETONs57IaQzjVxPU0WsEZ9CgqlLWwL6Zu4YHXM/B+QsJL7eyKkq/0gaLUeENWBGEA/MJzyHHkFY1SGRJ/M6vjqjW1yhJ2TQ43LC/U53F8RDGD/6I9hAaEG4fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Ht1H3ACFA2aqSb/NUomOvvf1vAN/H9SjHM/5XHB0N4=;
 b=qF58ZKwfIFKKQaughvyGNC73M1Ni4j630Rq/4+c9DasNuxFQIhDIvQJJXydepm0fNlUMRgimijdduFC8hqhPSAwDY+PAZLeqaQKEMGsN9pl5PphkFSNS/7pmMwDNo7aOzy8D7ZLEfYRMOwHJ/JbrHRlxXOSeVwCFqlHK5cE+N8umnaM+UsO/h45AjqOtk4RfsE2U9w5ZXB94IQpzPZPDdXn/iX4HJDzZwWPQba1HFGNSUR6G3pCEjXTR3+1OjxxGuwoVKEDENxMgGoRUtD5d1hgSIEIEBq/Blft6H5N81xImURjPwa1UHOZC4F9MBPuXOHlYGjbw5NmIEGfuQ2Ps/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Ht1H3ACFA2aqSb/NUomOvvf1vAN/H9SjHM/5XHB0N4=;
 b=dh1fk612KTiJQfExs/O5kOrbV2roRNNxI4UfKC4dvat2it126lJ+/WgNDJ5St2YTQtEjmQX55LxQmicWMEa4/YLG7LEnRTen/DhUZ0gYQuktiyGlInyfam+juonqpctHzt0ZcxXRv2Sle0yUcp/p7sBh+eSCTsRRxQxFRCpJ1l10MsOaSsgQlGAJVwOBn62S6DAGtqYA1s3wij0aC5531lgFWaOgW64CmMQpKAUtKDcUrn8nP7uiS3wKAljxbqZk5fTa2b9vqwU8jDleXy86RSll66Ky/8UpZ7wamGTZos61AQBX7vupcBf7RFRmRaOIjy/6WQcgdFAEjTDYo/qbmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by PA2PR04MB060688.eurprd04.prod.outlook.com with
 HTTP via P2P; Tue, 22 Dec 2026 11:35:00 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:00 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:55 +0100
Subject: [PATCH v14 05/15] ufs: core: Add common Hibern8 TX FSM polling
 helper
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-5-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939275; l=9513;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=fE1jTi/b7UWI3Z6sx1EBEFYEjOIeWmgltpFCdll96EY=;
 b=T6LEUbi8NWVEj1zAzVOBd3ImJjxOrJ59fhWbZNIxmCs4AWPG2O4mpFLndePA/7rVJHbnk3CBy
 rYOg7eEOiSXBX85RdZjWnQmBvcCb7ROm8xrpO4ZokXrvE/NRAJzjyV7
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P190CA0037.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d1::18) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|PA2PR04MB060688:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8007df44-8597-4af1-8255-686c2a2a1bd8
request-id: c5968e9e-63d0-40cd-0ae8-08df601f9cec
X-MS-Office365-Filtering-Correlation-Id: c5968e9e-63d0-40cd-0ae8-08df601f9cec
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|366016|1800799024|23010399003|376014|7416014|56012099006|11063799006|921020|18002099003|22082099003|6133799003|10067099003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
 7dAK7RkrB1lJ2HFKK5rPxzkw6mheAEIu3TftXQNedzAra44IQNtZQ8YY4/lczHvxgsadtUQ6fvxw09LUmdNbbUfQb+hQltHMpjpKl1FAPaFfNh5EpvpLxxdT8lQONym92KAUD1XQ1UoFjMelsAqxMZMojbUu06V3u3rSpcfBXDAuxlKELCMB3nX/ixPFTgkMq1ylda+erKveGOB9zPeZ07cCCoKGkyfkgORcryhRD72MECrNDIytXsSos6fB7CFXbMB60Ux8mPgL9IKXNrKQkBQhG4U6pi4mte5sz5TtF1txsEgDbkxhsZtkSzwaP6izd9mwl/j9aoNdyyyf4Vna1MGBySx+IFEztGpapXI80H0p2rrVGgwmZEF1ie96mE2s4wI7+LEV0cxQMk+Jc0rO1Dj62mQVTmosfx6EyIXK6Rtxr2Tvh4MqJyvxx2Dx43lwFQNMSLKJ3DjPXjjSDcTJMYaXFdZOlnAWn6S+TOVEBVWkSoIkPJKff0blFgkcGOuYAIZr3mj8jE2gOkE0WurTAVnlHMBqfcwqYWwzg0khu8avRbisXR1Ja/q8weHTmJLm9sKj+73AZ9PnNsKD8eWvwKFPHiq2SNUTFDnMdXHJ6uZj/V6pmRo+9tXftB1PD+6IwZAlwJ8zOaIXdnkrylB1fH+isVTFP5wGQ7CD3VAjfdPwcCwgNJsXUOUZjWs/K9gv0SPyscY1HkF10nREylOVPA==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(23010399003)(376014)(7416014)(56012099006)(11063799006)(921020)(18002099003)(22082099003)(6133799003)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?V2lOREI0ejJYTVVBY2x6b0YwRUhjYTJYSHNxRTZKUFhnOFNOZ0xzOXdmenRu?=
 =?utf-8?B?cUgwSWNGaThBaHdmZHhoRXNzMURSN0RRK2JzeG5LVjNzUUNZSVJCd3NHUVlH?=
 =?utf-8?B?SENXbEE2Wk5xM2lsT3lVZVBDaWpLMzdISVlIRDE5Q1l1UFM5SkdvUUFYL3cy?=
 =?utf-8?B?L3VpZnliTno0c0EvNzJ2dEV0aGczaUNCeXl2cm9haXpHT1E2OHQxRERYR1RT?=
 =?utf-8?B?eHgxNGhWbmdIVDlYazVaRHFmSXphK0lVa2x2L2EwS1lVMXZVYlRmLy9pc0ZN?=
 =?utf-8?B?QXh4OUlBUWZ3aC9FRTgyQ2piWUpma0JEZ3hWUSt5bTJTazhPRDhQaks0aSt1?=
 =?utf-8?B?cnFCUDRjNTlXSlJRa1F4a1poWFpkUTRxbmtla3gwNVJHSG96ZlR0MWZ3SzVH?=
 =?utf-8?B?eUV2R3ZhUDJXRjdDTGtxNEtDWnNFYTJsYXJvUUtoTFh1cFlnNDZ2Ujl3U3dS?=
 =?utf-8?B?bk1LL2gzalVLc3BVdFhualJsMmlJaGNROEl4aEZObXNJNmkzYm9iNkpwU29H?=
 =?utf-8?B?WklFOGxQMDJQZVJCa090Tlo4WTd2NFZnQXdYb0dRYTNmNlpYZmw4dDE1YWdz?=
 =?utf-8?B?VWlTWGlRWEhmQlR5MjhpcW96UjJoN0htV1pTMGplRnNKVjlXN0tmczNad0x5?=
 =?utf-8?B?ZmRCUUJPeUJwTVgxK0FiOEdCc3pUVkdlamFSM3pVTHJKKysxU0dodjVoRnFp?=
 =?utf-8?B?UHpibDRxVE9mYkczZ0pkNUl5MGlucU52NlJLeTcrUHZNY1VaWnZEMG92Ri8v?=
 =?utf-8?B?SWpjeGRsdlFUN0dKTlpGZ0lKb0lEWUpMMk5QZDRCMFA3TktIcWFpUGpGOGVw?=
 =?utf-8?B?dGIxdCs5cDBEeGVraUNzNGlKaExNZ1F4NFh6Ull4Z1g5eVdXZzlub1JDcHha?=
 =?utf-8?B?cHNhdUZRUk5zeE5zQjlDVlprTUZ3dElLZ3NRcWw2VENxM3lHS2VLT29FZ0wx?=
 =?utf-8?B?cmVRcEpBODRRa2pmUCt1ck5zdTIvMWh4WStGUmxJWWtWd2RVam50OFZHYmN0?=
 =?utf-8?B?aExaNjFEMW5uTHNDajBybGJXd0hpZGdiYzJqeTVON1VwWWZKNksrT1VTbzYr?=
 =?utf-8?B?ODc0Wi9IY0F3cUV1UEU2QXJkOFc5Rmp4Wms4ZTRvNlBYYTBQZTZDMDlxU09l?=
 =?utf-8?B?aHhQMVdkaHN3WDBLY0g1VCtVVVdDekFqSTYxcU1pb0FvYnVBNVR5eElEem5T?=
 =?utf-8?B?ejBYQmI4UVNuRmNjS2F5N1ljZ1NYand0ME5hQW4ySnF6dm5xTHhPLzNyc2hu?=
 =?utf-8?B?VWpObnBzdUZ3ejFublJYb3Y0Uld5UmQrbnd6anpmVnZ1Wm0wRzUwMG55SlF5?=
 =?utf-8?B?ZEV6SHAzZXNpbjhBR0x5MnM4RWloRWE1YjRUcGtXWUNvVDQyZHdCZDBiVlZR?=
 =?utf-8?B?WmdKaDloZnFBdlVLNUE5bllRaGFzUnRMbUFycFBSTStIYXJ0eTdEL2NFN0tw?=
 =?utf-8?B?K08zV0tRU2c4SW1Mbk1kM2crdmxTbnFTR0tJdkpkK2FvSUllTnJTbU9MR1FG?=
 =?utf-8?B?dzdweEFKcWxadWd3Ui8wVmU2ZlRIQ0Foek1EdytiaTJZajdYZlBsNW1ucTQr?=
 =?utf-8?B?aGZZSWZrQ09saCtKQkRMSUdRVE00ZjdLU0VsNzRIQlQzV2E0K0pUYXljWVpP?=
 =?utf-8?B?KzlFcVpvL0hDd250Y2tTRnFNOE9NRHFiS2lKMzZrbXAyZ1FvczZIcWhzekk3?=
 =?utf-8?B?U215U1ZKT1l4enUxc29tRVVaR3FDVG1POElkanVzRjVWQUtWOWpJUTF6RFZ2?=
 =?utf-8?B?d2xsRW5jQzlxMExTWjFtQkZNMnZNWUdoU0VLUmY2dEtGOXNtbzBqdWxvWEZa?=
 =?utf-8?B?V2ZWUFo0Qzl0VUQzeGZ1eHZKeEVzWFQvMFFPaWlMdUl2eHhvbVZXYURSS2lw?=
 =?utf-8?B?eXlqV1FVUVg0MnRraWp2L0FNWWVOamxncjBSQ0dFYklMYUx1eHl3Y0dVeHU4?=
 =?utf-8?B?bXl0MTNKNkZ2cFhPNGJKVTN6T2Z3UGRrVFlLWkU3ajBQK0dVNk40dlZFTSt0?=
 =?utf-8?B?eGtLVklPNzZCUUs4dE9pTGkveGNKRXJ3ektBaVJWVkQvbVZZQnZXUjdvYzFl?=
 =?utf-8?B?c3BWSEhLckQ5UndYazAyUElpTFBBZzRLanlpYUpKWStZMHh2Tk1ZREE2dTds?=
 =?utf-8?B?TDdZMGlOR3JDVFNLSG04aTJyK24rWW9TaEJXdWFWa3UxKzVLM3pJazJHTHdU?=
 =?utf-8?B?MEwwMkFtYTF2am1OL0Q0TjdHNjM2RmY3TGhzeGQrSW1pREdudmQ4WUZQTEpH?=
 =?utf-8?B?MHlQMHdaSzFqalVKcHV5cjBSMzZWa0RaWDI1VjllUE9vejVDZ0NpRkJSQUFa?=
 =?utf-8?B?ZXJUVE12dDE5NkdBelF3dGpnSDdhcldud3JWQk9PWm85VXdCVDZoZz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5968e9e-63d0-40cd-0ae8-08df601f9cec
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:00.3815
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: osKfNRbg8fpSoNp0euDvO4lIL2nZBWNA8anspBxWbaQX0NnURWVft/ajcdUzVjZFOypemuveiFfO2DHQg6mSpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB060688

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
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/ufs/core/ufshcd.c   | 109 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/host/ufs-hisi.c |  48 +------------------
 drivers/ufs/host/ufs-qcom.c |  42 +----------------
 include/ufs/ufshcd.h        |   2 +
 4 files changed, 113 insertions(+), 88 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ad9c895a4867..40edf8b3ff23 100644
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

