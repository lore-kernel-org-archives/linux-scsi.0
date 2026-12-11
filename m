Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982100;
	b=06q99nXRbu4vKCA3DalUMhcw8XnVX4qlkq2ZRhwXwKn3GjIAZiWHnOrpRyQyWyiuWY2F
	 xMQvf4ECAhBTCnZA+HvFUufkaMhPF2q7D6XI2xD+kuRmWaHILv6hth1P29BZa9hV7gH73
	 80U06x9vTARcA7j4hx5QGplcLRru6R2XrMM8Subg2xULOibeyFeOPwA13Ev2le+ocR0BE
	 cBQ07NU5ydTPG46LdPcxFgcj35GiDIZsBYWBfY50kta6q0osg2O6E35EeV9GwBpEU9vZd
	 jO88EF0zqm1dVFrLTy1vfHyufiTXrusitMjbR/U2xrwQXsVQnScZtgB3/EuDutaFFrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982100;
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
	bh=ky05tYE1HzeOk6nSyiOJWmI6rn0apaEA/Hh00Xiol38=;
	b=YjsjqMucUkHBpIaZNulsPaEzyL3FUNERpl0qSttllVf5Iw+qbC8TQxCB2Q3Ca92qlT7R
	 DDEOkFTFWf4+XzeZnEPUOnlXA2JVYE+y/2XRSvFbDScuGmMpx5vzPclNp/eOtxEzVxDHl
	 JnlRzJw/a2pJdQlGqzisBbQOFZCq6oZTJHkC+UeTguV+1qJqedK7jFbdhktn5UDm/ShpO
	 L94rW20KNt7UdZOHu+k8MAXfhAqxEff63E1XVawEuk4tWM2T4j3q6NhydfRp5HRF4v2mV
	 euCUTdyNM8sYWq8Ku1ZKjLiWA6Orqbsk9oPlo8ducQA8blc8MzErNH6G+3gSuQ6pyLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sZFlrbn8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.59
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010059.outbound.protection.outlook.com [52.101.84.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75480606A690;
	Fri, 11 Dec 2026 09:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75480606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sZFlrbn8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pRGSgHKim0GYBuY+hodXxIKSggTMimDnbvbRt8EvGaHvwoEVuw6ndYui76nHGlrYAKVZnx/kxZJXibpC1SL3iYgG2SvUD/b+Xxp6zdaAkyYkNAZkPBDFM5gk6CASlVYCMRxrXU06B4mdtT498fLquxOopH46F/VvH2+QQjD/hSQ8AIaimvaGh/3hlb/kFwpqt/nuElkCKfcjA9x/j4HVEfs4HAf5L/ZdnooxT1C41YYHVNj84Q1CfKWD5rBwZucq+nMsjJcokFH87AsT4Lp2GRs++TS81g35zGDvdx/5UIURtKZRtEMNgBwJ/YVQyDEiEVIi+h1rrxy5xw4MrZbscQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ky05tYE1HzeOk6nSyiOJWmI6rn0apaEA/Hh00Xiol38=;
 b=DZmQSMaRdkUoV0rHLNMgmSVLevTeQWxDvXiIWd31EnR0ZLKKsNrZOPnHYrxhe8bjDOEgJ/DeQYl2iu6+uIxKIzfPwfZcRmOuqyRsas1Susyzfckxi7kM+KXOrrJLPtOBWD/teSmyd1IEKay6xYPJp28ysFDnkH25uMsXSoyB5SC1/BK6bsb9BtLKVKlOvOnO8nCGN8YDTjKGult3Jsq/Dd4gdPQul1wZphTz8Jp6yphntzJNyuxLwK2iExOrfOG45tW6jdU6ivkp2NBJUJxyARLFTHgAJ/+h0SswGt9KombSZ9LYGMS+N7frzP6Cj2lLZb/gAvo49B9xd3H2eAWErA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ky05tYE1HzeOk6nSyiOJWmI6rn0apaEA/Hh00Xiol38=;
 b=sZFlrbn8m0ZH9eqKy4UcfQveI1u6s7i0y5yyZ8zUViQIjjrbPOPvnKXDhJIc7q0U0Mnyo+Kmdzi3VlXeifZun8gyEmAwkhdEBIjHGWqtFJ8GwENGjVzhO68KcU1v1o83PpqvIxncBEvhhXRaAbeQLzF5pJ3KzeoY6Is9NGs/LN2UuoYASgksSao84CpGhcT+4F0eqXvNRMp9msCnJE1Bfqb5ptTsZTSKmy5BdgvZZQplQLWaPXBRkIwHOlVijcRm3wnvKHiOSBPX5fyF7CU3IXB6CITAYCdJrK/ryx58QaiTghUD4NK6+XHTIXYQGhTnHe5CJPBZ8Or2F0FpIwwShA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by MRWPR04MB11492.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:33 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:33 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:13 +0100
Subject: [PATCH v13 03/15] ufs: unipro: Move Tx/Rx FSM state definitions to
 unipro.h
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-3-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=6648;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=CsQjX6mORwIkS5V5DF3rSbWbM8Cedl1jq4f+j+X8M0E=;
 b=d4x3L2HccaR1hpPyY4c2Yv5AxLuwOfEAPtrnIK9+/U/Sw0EuEWeSo4CAAUOzqcGOqRvHXt22B
 7Q5OuUQDrpQAOtaR3kOQXbWsIbVdPlWVY4tEjRqu3f6k8Q0rSBKV7nX
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P189CA0034.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::12) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|MRWPR04MB11492:EE_
X-MS-PublicTrafficType: Email
client-request-id: 74d8c5d7-19e0-4b69-8416-aed13ad8f83c
request-id: a80b550f-6412-4954-d309-08df576af0d5
X-MS-Office365-Filtering-Correlation-Id: a80b550f-6412-4954-d309-08df576af0d5
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|11063799006|261009223027099003|6133799003|921020|22082099003|18002099003|261102123227099003|10067099003|261021121427099003|261022075727099003|261021123027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Gfe7BNSujRm0NjVaCTt/s6fUIoCpluYX2UreTCLZKpJl+dtZg32x+TGQNGow2Wq8pX3yejeHF/1Ee9w2+Tv41g4BvyHbnOS35RSiRi0Z1yLgTsobpaCySFH7qD1Yy33u9nM26djivoD2+1AMOav5MeKYKpR6k7xGS2rvcTDBtspBpIO0nHcg5eEaIk9HbRUjRvV3+rKPb7wROUDtWeoW+POX75PvogH4k5H5SSfwwo/C540RiBnr8VvMXGqvfVRjxQcnn25Npf2TVmfJK8/X24ZNdNWzwMIYQVJTDhaOmrHEN7F0jhMQsfOXuJmdzFcTbhdAsdgOU0suEGvZgw5fsW28F5C4N8HC3SygLiAdlZlE9LJ9a7g38Q/3dOeiU8JhV2SFAFv5/SE/JCHd9iz/NIRIjJWLmD5nuEnnk0Tr0gImG30/zFTVtn5LeOaT1kjEou3F4lJiP3u+mLPpl5FtPrNy49NOpNhQYBAGngPoruWHIB7Pcf10MxrRVfh35CG7Htd7cSyfI77fCATXeLMEaCMkL0z8VymKhrdNCCFinSXgXjwiRcLDd3heXR38FtnUDvNhRIVlH9zkOMWVdEBAYZyzA+wrk3jMigDaEP/ng1ScYRlZE13s8Avmq3405icwI1bGsPX6xRbJ9H0rZ7hLB4Fv6pLAFdJFrKJrLw5e/KsfVwvF6nnnBIRg5yiDMPIpoyyKz8mot5GxJjbe+lKjCg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(6133799003)(921020)(22082099003)(18002099003)(261102123227099003)(10067099003)(261021121427099003)(261022075727099003)(261021123027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V1RNMEVyMXNSSk9lWDNkY3lTdGdtS3AwUi9DK0szZXdUVk1BQUpldEFVa0Zk?=
 =?utf-8?B?b1pSMHlSOXN3MVVORVBsVTA0bXZTazJ0ek1yWG1iMFhGU3duMjlRUDR3Z01m?=
 =?utf-8?B?OGJ5OUR6RFNyaGRTMHJIcUVlWXBjbWNPUVhhZHhPS2VHd25aYmNORVl1M2la?=
 =?utf-8?B?MmNZUXA0bWtUL3J5aHVZeFJpM29IdUljT0R3WnVtcldkVmVKRmZ2ZG9HWUpO?=
 =?utf-8?B?UVpSQzc2eGxpazhWUGZoL3dXSmVScHRzN1NEK0RrejY1cW9jN1hsTDhWVUw1?=
 =?utf-8?B?aFhaM0NhYkVJWGF0eGhpL0drZFZ1S0NXa3pUVUI5Vk9lZVlvemwzd3FoR3cz?=
 =?utf-8?B?TTlONVJpam1FTnJjLzNvRUJVaEo4WU9ybThCUkwycGhFdmlFbVNucDZHaThh?=
 =?utf-8?B?NWtmVnRWNXdaU1hLMGVVRk5mZXVTNndRYlRqcHcrQk1ScS9oZitpelQwakFk?=
 =?utf-8?B?UERDRUpwdDBPTTRKOFBVQ0dqY1B6UXVpWkpRZ1V0R1BzcTdyd1hUOUI4SnND?=
 =?utf-8?B?UnFYT0xqQmRmNHFXTTZBZ3IyM2xiODN3d3I1WWo0S1hoRTRMQW5GN2JyUE16?=
 =?utf-8?B?WG5zWm9EZXNwM2FMeDkyQlNmTnRhZSs1L0xBY0d6dCtVMjFFRUdsNVdvVWxG?=
 =?utf-8?B?cFJNNk50UElaUEt3SUMycE1lZXVic0hDTkkxd3BMaUY3aVlrRytPWXJGeVBO?=
 =?utf-8?B?KzhHWTRHaDRpelBEV3N3a3NWUHdLSVlmQmM4eHBQQ0ZGQUVDc2NXK0gzbFNF?=
 =?utf-8?B?U0RQWGJBcXFiWGQ4dmU2ZWFVNDY0TEFaVUdra1dHSWRNY2JucjFYQ3RLZEI2?=
 =?utf-8?B?U3hPMkpoQlFwL3llaHJCTVJBSUZKT1FSWmpnNTlTbFIwL2UzQzhmSEFVNEVx?=
 =?utf-8?B?bVd3MkJHbWwzclYvUDZmeG4xSkNPdmljOTI4cVdUM1ZVSlNuR3I1RGJNL2xy?=
 =?utf-8?B?QXp2TGhMdE91NVk0cGNDMGpVcVRnZnAyMXdFa21INzdESnJtczI2QkcrTmc1?=
 =?utf-8?B?UXVhbDRFSHc3K3E2WGRzVzBVbWVMYy9DU0dIVEw0LzBieUhDVDFwZnU3MzFP?=
 =?utf-8?B?dmM3SzVkS05EQXJTek50NUNTektlcTJVajlrRDVxd3NkaTdsb1JHZUo1czRB?=
 =?utf-8?B?Zk03cmNlYmhTYzRuR1BOUmpXRHFmNGNvR1NLNWhRK0hldVgyMVE1d3pRRnFW?=
 =?utf-8?B?NVNBNVNtSXA0THF3bU5maUpGZkJrRkc2MFV2VmliN0Yrbnp5WEg5L3BYYVlW?=
 =?utf-8?B?U2oxSDV4YjE2S0ZiYitmcDdoZ3J3emlkTU9Md1JEYXhsWDhEM05lTFhqaml4?=
 =?utf-8?B?SUpKL1JyTFVsUXhLNTY0M2plNHcxaldIU29iQ2xHMG1iazZsNTkrOXYrWjVk?=
 =?utf-8?B?UzBmTXEvNlFTU3ZZMWVDYnhYcXV2NHhnak5WakROV0Y1UTlIR1JzTUR4N1Ew?=
 =?utf-8?B?eEJ3OHJOTGxjTlhTb3Fib1RSVXhFVHJIeldNNmpqL0E2V3Uyc0xxZGpIb2tY?=
 =?utf-8?B?R1BGYXowYTZUL0ZsV1BsVDFNVnVlSHBWVk5qblVrUkxicVJIUVRVQnNwWlVQ?=
 =?utf-8?B?MFdPZ0hXVDREMDlQS1huNEZjNkNMeDg4UkY4V0k4alZTSlNTSkQ5WEZqTjdt?=
 =?utf-8?B?dWQwQVRyd0hQTjl1am1jREVLUTRDK1JxWTZRcFNDV2YvQmN6NlJLd2xLL1Zp?=
 =?utf-8?B?a2tNcW8zWmV2Vy9lOHZwNXE0ZVNJUThwanFjTDZIMkJOenRMOTI5ZDQ4VzNi?=
 =?utf-8?B?aDhuQ1k1STN0WURKSmpVTm1nMjJzRFdZMlN5cDFVVzg1UURnc29VbERRUTc0?=
 =?utf-8?B?amhYeTNTQ1Boa09TK1pKYVlwQnRyUlAxYTNkU0s1QjdlR3A0SmNxYWdsSkhk?=
 =?utf-8?B?NTMzL2lzMDI1SGc2U1RNVE5Kc1ZMSWhXc0RzRWNwMDU1TlRRTUoxWXJIY0d0?=
 =?utf-8?B?WXBGdWpkZVZ2bU5xdGZJbFJNUmZkbkd0TE9lUUZRc3JVQlBrK1NHdzB1TGts?=
 =?utf-8?B?M1ZnTi9kNzRKbzJ2aGg5aDVQNmxIcVIyejhCYnlJUk90UkNBcis0U2RGWlM0?=
 =?utf-8?B?WkMzTVNCQ01tZXNsQWFlZ0IzbmtONWdVNCtFUjBqQy82bnhTTlRqcUZkVGlP?=
 =?utf-8?B?eE9yWnEwa0pOMWd1S05wR21aYWM3T2ExUU04TXNiYmVvdnRlSFpTTlZieGtn?=
 =?utf-8?B?VDYra2tnc0w0b0JPTU5CM0lLMDFaZjhFbitpVm83SkJkN1dRR0lGb1ppK09I?=
 =?utf-8?B?eUx5SEYzRmRQTUYrWmU5amxrbkt4U3c5aU8zbGpjdjkxVVhmRDN3WUowTnZp?=
 =?utf-8?B?VVF4aEVJei9DN1ZrQjViMnJVaEZXYW5WaHQ4TkxLaW93Tzg3bm0yeVVRaUxW?=
 =?utf-8?Q?BmAoQnYxmSPP3U/8=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a80b550f-6412-4954-d309-08df576af0d5
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:32.9391
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RAw/JRGyfWkcRhN/xcDURRJ5VcN/FgqAd4unTercNeKUmf3NcgzL8XTvbJCVxaNhMJWT48asbhHPNPSKB7Z02g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR04MB11492

Move the Tx/Rx FSM state definitions from ufshcd-dwc.h to
include/ufs/unipro.h.

These state values are UniPro/M-PHY related and are not specific to
the DesignWare UFS host controller implementation, so unipro.h is a
more appropriate location for sharing them.

As part of this move, drop the driver-private TX_FSM_HIBERN8 define in
ufs-hisi and ufs-qcom and repoint their Hibern8 checks at the shared
UFS_TX_STATE_HIBERN8 enum constant. This is a no-op change.

Since the definitions become visible to every user of the shared
header, prefix the enum constants with UFS_ (e.g. RX_STATE_HIBERN8
becomes UFS_RX_STATE_HIBERN8) to avoid polluting the global namespace,
and update the existing AMD Versal2 users accordingly.

This also prepares for using these definitions in a subsequent commit.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/ufs/host/ufs-amd-versal2.c |  8 ++++----
 drivers/ufs/host/ufs-hisi.c        |  8 ++++----
 drivers/ufs/host/ufs-hisi.h        |  1 -
 drivers/ufs/host/ufs-qcom.c        |  4 ++--
 drivers/ufs/host/ufs-qcom.h        |  1 -
 drivers/ufs/host/ufshcd-dwc.h      | 19 -------------------
 include/ufs/unipro.h               | 20 ++++++++++++++++++++
 7 files changed, 30 insertions(+), 31 deletions(-)

diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index 65cb0b5028b9..3469e49df133 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -118,8 +118,8 @@ static int ufs_versal2_enable_phy(struct ufs_hba *hba)
 			if (ret)
 				return ret;
 
-			if (reg == TX_STATE_HIBERN8 || reg == TX_STATE_SLEEP ||
-			    reg == TX_STATE_LSBURST)
+			if (reg == UFS_TX_STATE_HIBERN8 || reg == UFS_TX_STATE_SLEEP ||
+			    reg == UFS_TX_STATE_LSBURST)
 				break;
 
 			time_left--;
@@ -138,8 +138,8 @@ static int ufs_versal2_enable_phy(struct ufs_hba *hba)
 			if (ret)
 				return ret;
 
-			if (reg == RX_STATE_HIBERN8 || reg == RX_STATE_SLEEP ||
-			    reg == RX_STATE_LSBURST)
+			if (reg == UFS_RX_STATE_HIBERN8 || reg == UFS_RX_STATE_SLEEP ||
+			    reg == UFS_RX_STATE_LSBURST)
 				break;
 
 			time_left--;
diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index 73eef0e0d278..d3fd340f2dd1 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -34,8 +34,8 @@ static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
 				      &tx_fsm_val_0);
 		err |= ufshcd_dme_get(hba,
 		    UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 1), &tx_fsm_val_1);
-		if (err || (tx_fsm_val_0 == TX_FSM_HIBERN8 &&
-			tx_fsm_val_1 == TX_FSM_HIBERN8))
+		if (err || (tx_fsm_val_0 == UFS_TX_STATE_HIBERN8 &&
+			tx_fsm_val_1 == UFS_TX_STATE_HIBERN8))
 			break;
 
 		/* sleep for max. 200us */
@@ -56,8 +56,8 @@ static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
 	if (err) {
 		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
 			__func__, err);
-	} else if (tx_fsm_val_0 != TX_FSM_HIBERN8 ||
-			 tx_fsm_val_1 != TX_FSM_HIBERN8) {
+	} else if (tx_fsm_val_0 != UFS_TX_STATE_HIBERN8 ||
+			 tx_fsm_val_1 != UFS_TX_STATE_HIBERN8) {
 		err = -1;
 		dev_err(hba->dev, "%s: invalid TX_FSM_STATE, lane0 = %d, lane1 = %d\n",
 			__func__, tx_fsm_val_0, tx_fsm_val_1);
diff --git a/drivers/ufs/host/ufs-hisi.h b/drivers/ufs/host/ufs-hisi.h
index 5a90c0f4e90c..6af6a268458d 100644
--- a/drivers/ufs/host/ufs-hisi.h
+++ b/drivers/ufs/host/ufs-hisi.h
@@ -43,7 +43,6 @@
  * M-TX Configuration Attributes for Hixxxx
  */
 #define MPHY_TX_FSM_STATE	0x41
-#define TX_FSM_HIBERN8	0x1
 
 /*
  * Hixxxx UFS HC specific Registers
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index a9ee9cd97b52..4b4b89fd761c 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -424,7 +424,7 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
 				UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE,
 					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
 				&tx_fsm_val);
-		if (err || tx_fsm_val == TX_FSM_HIBERN8)
+		if (err || tx_fsm_val == UFS_TX_STATE_HIBERN8)
 			break;
 
 		/* sleep for max. 200us */
@@ -444,7 +444,7 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
 	if (err) {
 		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
 				__func__, err);
-	} else if (tx_fsm_val != TX_FSM_HIBERN8) {
+	} else if (tx_fsm_val != UFS_TX_STATE_HIBERN8) {
 		err = tx_fsm_val;
 		dev_err(hba->dev, "%s: invalid TX_FSM_STATE = %d\n",
 				__func__, err);
diff --git a/drivers/ufs/host/ufs-qcom.h b/drivers/ufs/host/ufs-qcom.h
index d2647695abe3..a9a0b88a2e3b 100644
--- a/drivers/ufs/host/ufs-qcom.h
+++ b/drivers/ufs/host/ufs-qcom.h
@@ -12,7 +12,6 @@
 #include <ufs/ufshcd.h>
 
 #define MPHY_TX_FSM_STATE       0x41
-#define TX_FSM_HIBERN8          0x1
 #define HBRN8_POLL_TOUT_MS      100
 #define DEFAULT_CLK_RATE_HZ     1000000
 #define MAX_SUPP_MAC		64
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index c618bb914904..a5e40e7604a1 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -39,25 +39,6 @@
 #define RX_AFE_CTLE_IDAC(n)	(0x4001 + ((n) * 0x100))
 #define FW_CALIB_CCFG(n)	(0x404D + ((n) * 0x100))
 
-/* Tx/Rx FSM state */
-enum rx_fsm_state {
-	RX_STATE_DISABLED = 0,
-	RX_STATE_HIBERN8 = 1,
-	RX_STATE_SLEEP = 2,
-	RX_STATE_STALL = 3,
-	RX_STATE_LSBURST = 4,
-	RX_STATE_HSBURST = 5,
-};
-
-enum tx_fsm_state {
-	TX_STATE_DISABLED = 0,
-	TX_STATE_HIBERN8 = 1,
-	TX_STATE_SLEEP = 2,
-	TX_STATE_STALL = 3,
-	TX_STATE_LSBURST = 4,
-	TX_STATE_HSBURST = 5,
-};
-
 struct ufshcd_dme_attr_val {
 	u32 attr_sel;
 	u32 mib_val;
diff --git a/include/ufs/unipro.h b/include/ufs/unipro.h
index 9c168703b104..16b2051f7241 100644
--- a/include/ufs/unipro.h
+++ b/include/ufs/unipro.h
@@ -466,4 +466,24 @@ enum {
 	CPORT_CONNECTED,
 };
 
+/* RX_FSM_State encoding, MIPI M-PHY v6.0 Table 50 (M-RX Status Attributes) */
+enum ufs_rx_fsm_state {
+	UFS_RX_STATE_DISABLED = 0,
+	UFS_RX_STATE_HIBERN8 = 1,
+	UFS_RX_STATE_SLEEP = 2,
+	UFS_RX_STATE_STALL = 3,
+	UFS_RX_STATE_LSBURST = 4,
+	UFS_RX_STATE_HSBURST = 5,
+};
+
+/* TX_FSM_State encoding, MIPI M-PHY v6.0 Table 47 (M-TX Status Attributes) */
+enum ufs_tx_fsm_state {
+	UFS_TX_STATE_DISABLED = 0,
+	UFS_TX_STATE_HIBERN8 = 1,
+	UFS_TX_STATE_SLEEP = 2,
+	UFS_TX_STATE_STALL = 3,
+	UFS_TX_STATE_LSBURST = 4,
+	UFS_TX_STATE_HSBURST = 5,
+};
+
 #endif /* _UNIPRO_H_ */

-- 
2.43.0

