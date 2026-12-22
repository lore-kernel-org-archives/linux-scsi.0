Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939391;
	b=XNPVu6t9SWvOhnziwQmPeSvAGcGJbEp3I/le02bqq4vPD2+WR7QNhLdwHJbFmcBHH37h
	 YV0P3SBCxDvgyb18nue1WF3mDfbPzTsjtqKxDrWPr1+UdaZMrB0KfUJF7Ih0mXB/Akhx/
	 4mOVO8QPYSOAIxLBOD9bwAKFO7K2VO9p+vmhV0vD0EcXmEeMLpS3zevHnEV7iygGsG1b8
	 /KWn+h5T3+7G+4DMAn7wM3EOZX07EYiwJgy5y6KOxTB+t3uFRxJLyElw9well1uLQPob7
	 B21+BM/QyN3h8SkDU0wlumQs3k4q0OojiS0gqI9D2FxiS22CtF/ZzrbzL8e0YyiFIuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939391;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=LzqlGwwWdk05ef4lF6AsO7eNnQLJS8BHQN8llrcydpI=;
	b=nvME+NOv4oBW7IoOrUZBjQl7upv04FG7/D+7006ZFuDX8NiXYHcofUjDJzMJ2PMmprDS
	 GVNaym/opR5PfvOqc9z3fdUR7yqKnq9CK/R0SH19t2tQua7sUodpwLJ/zAhRFZ/5xfTtR
	 D+OIzpfjObrua0JksKKNSTxvU274OhuyqYaZBXxxibArdVMqCvyi8DIvbXjCq3XEeZtmE
	 GAQ59TX9avhr2EEGvCmdAKx7ugN7ij80k/xKjBVq0NyIfEUPF2GjrdbCXSwheSzzgEYzX
	 YIsBo8i0TDIkNzvtsJA4Fw4alz3Oqf56leSsuRLDH8SAr7gxTXLkYoIWHN3D6RvLV+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eXcOCVPB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.16
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010016.outbound.protection.outlook.com [52.101.69.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C0F606A69C;
	Tue, 22 Dec 2026 11:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C0F606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eXcOCVPB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sx3rgmQIL/S98hPRLwFfpoaVNnIo8ZlaBwNTuj0D7TCv7JlDa57LS40w9lfHf8L8aQO/6QqqtFPQZzBengRH+XZoPUy5Dokj8Y68Hb0PWumnvCzs7QOoJ2P1iEJfKBhJRj9UOImxoBgi+GUYiJjwSIY5iqBC52i8h9L4J3VdH1W3gbNZ/XPRr1+i5ZJOeVmdZ7uVmClYzJS2gPKDwf34ii+y8CyTtkpsAs+iV9HkKooLO1HP/MOxztiyS0zBbIw28HPoMPdaaQmxtswrDuAmhKmji32KbyWhS93Cp0YzVStF0F6sRJtHftLsFeoIJrQCt+tgR65OT2uMR27TCJIzyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LzqlGwwWdk05ef4lF6AsO7eNnQLJS8BHQN8llrcydpI=;
 b=jTqaKmCzNQs/ZBztQRdQQm3TVt1OKf7iEIlgs/0YkXx4miN9B6QiexMbO5DO75ppcNDkEAHEXQExduSnHfOl9MHprEcX394cZ/eBSx84U9BTcGb6bORvL5PG4cgKwEL0Hd/CHzbJ0xR5Xs7G4CwYeqQrG5S7mQryhMsXlQWb1eYp6FeVjYl/n6XB94ePoWaSFRQsWEH3oAsgmmasBm6UDLvn1LOwkWmZ61fRnL9j60q5f3yG83P3cAwmBdjPwxJoCQy4ZWJd3HHrOVNsPxMhc6LhJJZf/K6RBsMvNNEg5lQQPtU2NfcAM/9Z896bntOPeAmn8BmVp9NzeGUVBr9tSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LzqlGwwWdk05ef4lF6AsO7eNnQLJS8BHQN8llrcydpI=;
 b=eXcOCVPBMQp74e9JkzA3+k+64AiPKaldgfWs0JAex9nzsNyA12TEsaNlH98UUA8+zpDOVOIIrz5N4MC84lIOJeZATMD2LEdmPnmJDmLxbHg6cjK0Wzo7plgOe7SlcWVAtRL0F4H4g3PBFMi0i2LlsJQoyPDXF8htjHjrXjDuv3HfhK1v6bcCf9tUlu4H9RXjcCp4P0gx424UO7zdxAVP5byqRfCKxNodx3Mmpi4y8AAq9hgYnDjAhqHu3SiHZWsn2zBcjrfoMyXr8U4e8L9fEcj2sYe2ttmwJ4t9yGVhUFM5F+IZkPBvh6XaWD66YXci+Nh50sKeq+s/X4vYLtVCpA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by BR2PR04MB047874.eurprd04.prod.outlook.com with
 HTTP via P2P; Tue, 22 Dec 2026 11:36:26 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:36:26 +0000
Message-ID: <ab5d1cb9-233d-4b88-ab94-bfcab8e94ef2@oss.nxp.com>
Date: Tue, 22 Dec 2026 13:36:21 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 06/15] ufs: dwc: Move Versal2 M-PHY CREG access
 helpers into ufshcd-dwc
To: Bart Van Assche <bvanassche@acm.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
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
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org,
 imx@lists.linux.dev, devicetree@vger.kernel.org, eballetb@redhat.com,
 Frank Li <Frank.Li@nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
 <20261211-b4-ufs-s32n7-v13-6-9c196a0a00a8@oss.nxp.com>
 <2533790b-ad35-47b6-b245-d51da0e02269@acm.org>
Content-Language: en-US
From: Larisa Ileana Grigore <larisa.grigore@oss.nxp.com>
In-Reply-To: <2533790b-ad35-47b6-b245-d51da0e02269@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P189CA0056.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:659::26) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|BR2PR04MB047874:EE_
X-MS-PublicTrafficType: Email
client-request-id: b1952de9-b64b-48d4-87f9-70fd40cc3c15
request-id: 3af1d9bc-6e47-466d-a8d5-08df601fd05a
X-MS-Office365-Filtering-Correlation-Id: 3af1d9bc-6e47-466d-a8d5-08df601fd05a
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|19092799006|261009223027099003|10067099003|11063799006|4143699003|56012099006|261022105027099003|261102130727099003|261026121527099003|261026140227099003|261028144727099003|921020|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	GKNbRICBl55Jf/Ah9IxjwJdr7Wp5QrvH09r9fmFdAqlPMnEfzgOIeNKSXHXNHfMXIWwu6hN84/GighF7Lr0l3zHt10VQJac1CGjLQFr3Ip/wAe50lsGIG8diXW+z+Q6gBbR1qC4j2nwmb8iFqMIYm7pfYpGyiWurUg6K8mU347JuB0ss2m6yqg7aiY1zMJOvbwJ+pc3ri7UJn8SanrZVsKisKQ8Dq6d9Dur4BAtQY9cNjwfmcqyUd4a+355y5wifOXBtqOqMaWzzaM1KXkd3rZbOzLDd9Z86YDoGrijL9u1kMS4AlGt4kR7/0x/tuCvoFCd1tVhF17QJUbKNVGpi5uocmhs1Yqi90Au0/DlqZlhx5SxAnZLuZp62f+aY0/p1YaHVf/jx9wAT44VKPwUJI58UnUz1HLLq1l4HMu0VXRsY55gahnGVN0TVw/yo0tZjMB/D8Bhv25jdEF3Vv7/E+JTdeiiSQPptaQPhS7WPbHsOrYk8INpfOeGQlIJLniJb4bR2MKAJSzkMeshu7ldH8qVva5ocnEDZu6Tr3F49q++26E9WLUZDj2Y0H0OnWPg+h2s3/YhANm4basyQcpY1q8xFVyyV9CqBXazi2QCVdOcKv9rHVy4HLcteqN8a2FqHTmfo8PuMBENZy8J9cEnznoCIKg7aNBG5t9l5a2Nf7PdxlObSvLyL0ElOrAa1UlUoZbhN3Hgw6y8mcuYsdIi/Gw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(19092799006)(261009223027099003)(10067099003)(11063799006)(4143699003)(56012099006)(261022105027099003)(261102130727099003)(261026121527099003)(261026140227099003)(261028144727099003)(921020)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V2NHVmVyZEo3S0pRM3VyR2lsSFlYUWc0VFVTVU1jWURFUUhpZWt5UlhPRHdW?=
 =?utf-8?B?YWV3MFB1OEZWMjNmek9BYkdqcGRHUFIyQXFDemF3a3pvL3JiWlhTejArYS9U?=
 =?utf-8?B?eUNHa1dmL0xXQkFWOGo1bTV6UDkyQzJYMU5PblczVlZMTElzbFdLRGszekVy?=
 =?utf-8?B?VE5YaGFRcWRsY1Z0cDE5TGxTTmU2NlUvMklxV0QwV0NnK08waDJraUZidm15?=
 =?utf-8?B?a2YrY3pabjlta1VDM1NEN1MwcnFjTXVnL2pNaWhwSU5jWTZtYkNXbzFndFp0?=
 =?utf-8?B?OG5kOHloMmdpM2E4SVRCOGhZUTE4c2w4cXpiMDhFYStBY1BWUlpuZjdkTS9W?=
 =?utf-8?B?SEw1V2cyUCt2WjYrMUY0R3VBU3RwM0k2ZG5odE85VzJUZ1ZKdTZtdUxlUGpy?=
 =?utf-8?B?WUQ1VjQ5ZEZVUDNyMzhEVUpFdmo3UU9tSHpCUW5oay9SVjFiMHZHKzRFOWtL?=
 =?utf-8?B?eDh6amhwTUk3RmdnQ0NHUHBSZ3BDUUhSUmlHR1dXUitUeHV2S253Tk0xeXQz?=
 =?utf-8?B?UmJ2TzF5OFVFdUxQdjVEa0hVeGtnSVZ5ejNFcnhMb3ovcFpYdVhKK0FmUVM2?=
 =?utf-8?B?b0xvV1R5cHZwbUMxb2JUdHZJd2MwNVJsUEZhNk1lU1dhTk54dWIzMHZpVUMz?=
 =?utf-8?B?Ukx0bW1vUDkxakQzR2lOR0FmVGVORUZaUDkwU2dHa1lMOGlvNWU2VVA4dlJh?=
 =?utf-8?B?S1lkN252SENrckFHSkNUVXd2VFBsWmJxWEpQdUxURzdTV0hqOC8ySDhwUVNJ?=
 =?utf-8?B?UjFZNUVGUHFxNU1SdkRRMmx5QUdvU3hDSU5Fb2x5MytGdlNqcnNlRzltUjVH?=
 =?utf-8?B?dmdNeEpNVXh2OEgwUlArQ3BtMDhOVDBNd1p2S2RvVlB3QTFuYURoL2VneHdU?=
 =?utf-8?B?TGE3YnF0NWRyQUdkVUxMR3VwQUNsK01ZQ0lGcmEvODQ1T05VQms0ZVdKTUdP?=
 =?utf-8?B?b1cxejM2YlJ3Tmh4bkcrSnc2MzBUeUNFdk81SVRMTlYxa2toQ3FTeTFGaVlQ?=
 =?utf-8?B?Vm1ReStWZ2tOdlNUMEh1c1QzczdyMmVXa05lR0VTcnZUUlhPYk4wVkplR0JO?=
 =?utf-8?B?WWlYcjdQMUFCc3NvRWp6OVBwUk5xdFVNZDE2ZGlLQldsekdrZFRMZk1WaWtt?=
 =?utf-8?B?YkszaXAvbVdINnhqWVQ1cmh6YWNISnYxd3VKYTVvOVpnL0ZJOUFtRlZWUG5F?=
 =?utf-8?B?QVpGOURoTVR6QWkyUWNmNzc5MmdDdWllSXM3c2kyYXB4U1dKNllZZGI2RG9E?=
 =?utf-8?B?bGFxWlE3bXcrWVlsRjhTYUFvYnJFSFlVdzJyaFpUcWRZZjliYmR6K2ZvemNn?=
 =?utf-8?B?a0R6UlIyZW8rejNGd1hqWkJicXl6d2pQWkdMM0R0YTMzMDBuZzNWWHdmL0s3?=
 =?utf-8?B?MjRhUXJnOVh3d2Q2eEtPS3pGWFZsdkpKWFBaeURITmxEK1d3ZlJaRG9hL1Q3?=
 =?utf-8?B?TjY1R084YkVuelpScHRvQmFSM2dpTnJHS1MwZ3pxcW1mbWJJV3hMK0JUb3hw?=
 =?utf-8?B?YXpUTWFwRVZPQm1Tc2hrK1ozb01qZnpoL3d0NlQxeU84bEF5bURrWnVHOFFv?=
 =?utf-8?B?U1AzNm5LMkUvRnFEdFprYWRYcloyWCszT0VVQUVXODhScEpQcnUyald4eE52?=
 =?utf-8?B?WVlsRHNJOFh1V1hoWXQzNXM2Qk9DSmQ2cE1pZEI0dGJ6TFpHYmFjRFhjV1JI?=
 =?utf-8?B?M1NUQVdKdVN2N3RRQ3pMVjNmdGFBUDNmbnNtRGJ1V3RGaWF5dVptQnpHa1M2?=
 =?utf-8?B?WlhsTlJnejBxNEM2VDBNbHFhNVhCdFpqUHNvNi93M0FiUjFpMXRpNzlsUjBW?=
 =?utf-8?B?bm9lTWF2V2tsZ3RYYW9ndm5kaWlJTUdNRHdMMXhJdGdOaHhkT0hPdTJTSkFR?=
 =?utf-8?B?aXlURk5GbFIwamFDZ0hvc29wKzVNejRwL3VLaEhFdDUwblg0OWYrek9ZeHcw?=
 =?utf-8?B?QVhDdzNvYUdvQkwzQzFGeGtoQmQyVkljU3FSVnJnZ0JEOVZNNGpudmxqVDBh?=
 =?utf-8?B?ZjN5M2R0LzVRd1p2TjJTZlJEOEVuMVZiYm1XeDFZRDhqRUlZNDhYL3BVMWEv?=
 =?utf-8?B?dVVsbzF3OWdmNkRwNFY3V2V2aG5qa0ZjK0Y3WC9keWZ2cVlFN0lOcXpOMlV2?=
 =?utf-8?B?L0I1V3FpQ1pPMVBsdTF3N0lmV2hHc2ZxQmtRdVpZMWNjcWlseVl1YVZKTXcx?=
 =?utf-8?B?SVRJckdHQnNLelllamVxb3lReVc4d1AyNVB1M0dlUmR4YjkyUWZWMjV0OGta?=
 =?utf-8?B?am00V1dxQ0I2dVVHMEthYXl0OU55YngrcUxyU0JFMXlsaXZVYXF2Q3F0Nmsr?=
 =?utf-8?B?amlkTE80ejh3TEVqekRZbnhkaFlkZXBMRnJteFpNd2JEWlhWN1d3QT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3af1d9bc-6e47-466d-a8d5-08df601fd05a
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:36:26.6887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D/icmwME+NK0W/BPrUylDHwY1rAgkfVCJL+HWlHI3qUqZoag/vKzNM9gHzDjftdY8wtPE+f5C632mkgE4+K23A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB047874

On 12/11/2026 7:50 PM, Bart Van Assche wrote:
> On 12/11/26 1:41 AM, Larisa Grigore wrote:
>> The AMD Versal Gen 2 UFS platform driver carries local helpers to access
>> M-PHY control registers through the UniPro CREG interface.
> ufshcd_dwc_dme_set_attrs() and ufshcd_dme_get() return a positive UIC
> result code on DME command failure. Before exporting these two helpers
> for broader reuse, please normalize positive return values to -EIO (just
> like patch 2 does for ufshcd_dwc_link_is_up() and patch 5 does for
> ufshcd_get_tx_fsm_state()) and update the Return: kernel-doc lines
> accordingly.
> 
> Thanks,
> 
> Bart.
Thank you. Addressed in v14.

Regards,
Larisa
