Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939299;
	b=ACBkWaDhEI7RL8wG2KipO279epwjRn0BiWpf38shyBAMqcStTGHyR+NyC2VcnBdWwjo9
	 w1ODW2euqIzt6Zd+bZww5pdc3RsyWziAH07GkqfpmLOYgHcxMF20VnMsy4cOqOMjPkDr5
	 JCnxrv8s7fBIEoyoxaIeiJ0unsp8/r7/PYgTl2pFtuAV+rXyIgfZ0BbhglM4LYXcPIglR
	 3camCBEcvRIkxMS2ymoxjhNilxKcoGnHMrvfBS604tAXFCuUBrh2AHhHJCNjRoiUGCfGl
	 wcYlE8i+reaggwS/D248IO+6MxH3BnvHGScwQua7Vc+m5ou5G2LKxfVIU1/qZ22L/MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939299;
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
	bh=vOq1yKs2F8w874+eVxs+RUzattWmAqXEmPbDWAlAArs=;
	b=GCMXD/CQ+/qFjjBWt2k/24/gRAZIcRkWP+g/ZTxpbpxpoSeYRswjlaDEjxLOyK4qCZu0
	 WXIiz9kZiyQbgiuBZ3lac8yuUq1PMvZBTc18Z6OkoxlNRRYS3O0NzFKHBMt4k977Uv++4
	 IRRlDAUnZulQBYjO/GhBDxPEz2eDJTENmaoFa8Mjf3vTqWPEHV1rPsxQGdJpX7oB/9Kki
	 rlzWZPmFoA9pCKDngWZBiHaX9KPVYITcqH83Gqy93PYbs1Y56jkhoiV3ABLyP5AZKlj/A
	 b4TxGu/u4vjdxfeNTW/N1JW6g0CH83BD4GoTn9cI5YOfCE+D3HDVs8bveDnl5pxDR4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UMigyBr4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.70
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011070.outbound.protection.outlook.com [52.101.70.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EA5606A680;
	Tue, 22 Dec 2026 11:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EA5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UMigyBr4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y/F/4a+vIU/NvFx3lI70u4Rw8lFo0PK9PsDy4fFGcxdc8G1yjrJvBdQutcElPRd/OrTCc+EoZEN1sUisLFDjcGENnEfRfOGLeXDt0iFktvrp8Z9pLBl7cDpedyIDllR7km97kopNduStkjs1oZwp5gTkD4w4yR99Acflp3m6zt/wsNpr0xA4FKuogSgJ3dRw4neiu3KDr2/fJIy6n4qgxlIRZCyd7nte+gS/inpDnLWIwlJ0dE0rL48PPKljE8krqYwHmpTF+oRA7gc4oNoebRMD5TG74f1im1ltUd9J/kPD7AfQ8U017Tuf8yY7JU69og5f9NB73RY3QGHomu4TXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vOq1yKs2F8w874+eVxs+RUzattWmAqXEmPbDWAlAArs=;
 b=Rj5xBC9iNa4936R/4/+j0LZumD5jTBKK5arzMXZdMkTx4v35isvRYJPQd7vVw7LzCNgrktdcO9/+a20uSMoew5eHx+MfrxL1rDva06pGw8LFD1HJSykKqgP4Mf5nnusK1aNnwYK+/u74TXsKGFAsWuhdy8xdHOOItVEmrSCO/qfy37WXXKTzagPWIYwJ0DNCoN/VKa++pWWbW9vLsfc043brm9bm8Uj/zKS7m/iOSz57I0VJxQhYNXRh98xhLCrk7rYELzHwnT43ihsFzkVS2H5L+XTnsdLK+In1+lXwZyxi5YnmqKytENBdgY2WSiYwGF+93wwgJoBQiQUpL98Abw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vOq1yKs2F8w874+eVxs+RUzattWmAqXEmPbDWAlAArs=;
 b=UMigyBr4QEqtCduBsiwtIh/d8ptnZ5Fa5h3z9pPj4kcL1huBjENtiMf9V8TCQG0rfu9xsLeB/kydIG8ufDVksD/JE6dV9pngeRm4ZOhugu/OsClc+s2nneNvo499eMOWgWD1yGiTkn9M5yUBrHGRakJETfCVuXos1mCZdNNJqTyl8B1oC4wlOFWKcNuAbosKgFRgWChOsp6Y1mP5emJKpn25jw2q0Jo8qW+AFmPQ02OVhM04hNfIVRsBMlqTxpI16ySCHRDgwjvFmaMhhb72aWytzZxfIpzYFYbIjcUOhVHsHGHapK7W51Ue7c7LUN5fNigcS/2+u2wmjlpmtMpEIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by VI0PR04MB10973.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:34:52 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:34:52 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:53 +0100
Subject: [PATCH v14 03/15] ufs: unipro: Move Tx/Rx FSM state definitions to
 unipro.h
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-3-3de35659645a@oss.nxp.com>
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
 Larisa Grigore <larisa.grigore@oss.nxp.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939275; l=6699;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=dSLcvCP65m4me25rVX4DqmP3O3S0tnZS3ZjG1oIy+Z8=;
 b=cYjukAYyfjBYdMGK13+oA6qRdcH1bn3B55gKiZzx7uEw2yNnfGhO4HDP7yVeSSzQqiC4RcLpU
 vYaIlU/PM4cBkMadB+kGM7+Zk8VpaN3V0AnwXZBwvId4mo/YBz9LiC0
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P190CA0044.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d1::8) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|VI0PR04MB10973:EE_
X-MS-PublicTrafficType: Email
client-request-id: 94557f6c-a8f5-4cae-8b0d-0762e1e7e45b
request-id: e1b02425-83cf-4ace-9874-08df601f97cb
X-MS-Office365-Filtering-Correlation-Id: e1b02425-83cf-4ace-9874-08df601f97cb
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|19092799006|23010399003|7416014|376014|22082099003|18002099003|921020|10067099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
 GlK5e9kY5MO/K/gOT2qvZp1c6jhzFnsEixZ32UUjz1ppYPqEfDbzLp0zdg3rcVIJCpbhv9FbqE2Ed3KYaBbbHOhomQlHnv2Kd/+4bXoK61vLFiYJ+27i1UDyT4u7MTlnwWJY2VyfnWwUwT7FiSdtWzreOejzrAEmULsmV6ieBXdA2qSNmwQ7bdJVq4oAKZp2pXM+yX19enLotYi+1OnqHLu/O7LRZ+j/zTe3trq8Po+RZcjLflVhh3FzasxMaS65+xAdPKxROl2LoGStCcZUYVLixeNB+bFBhJFgl2LTeeQ9lI9u/l+dtQrMslyo8NyLQJKZ3z506C2mTp6qGQO/0PoM7z8057h+w2tGyb/dFgEy1oZgoFB1SXiidfRb3aExZtrfwK1J/x6+1GzKjXj9xzJbnAoDcWvafpUz1Lzqcx6JvLuWvxTOC0ngEWWhavJ5nhiObFjlDv8pd6GxTA1YKE/hnbLgKL49lqvLi0793hImfrLyamqbbTOxX09tpFpgbxdRY33wlMpO2tlLeJWwKavCu9qRKPCNQQ1Zc98VK2QNcHWHsHYBPVO7W28ycs07I4CIcCiPyYpimnp8oajUs0G7ystKijFoc0ABr1sM5pTXSoF4PzkX3Dp9yY2V41EjQknd+pGMTkFGSyCNNEX1i15D6TV3Su0N17D30PRWkeCCrCpa1I7Y937OXDC2LAPUD5AnfpMgloztoM8iS0vGXA==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(19092799006)(23010399003)(7416014)(376014)(22082099003)(18002099003)(921020)(10067099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?YkR6eHVGSlJxS3FoS0xCWHZ2TVFBZUNWNnIvMG5ua3F0aW8rbUtEMGN4eEVG?=
 =?utf-8?B?YnMvRzhNbHgzSWhNRVZuZjZ2NlY0SFpjazZETVJDUjFVazlpUWNoN3V0d0VX?=
 =?utf-8?B?VmxPUmFwemZCWWE3NEZGaFV4S250ekR1R2pTamNvSE4rNUU3enVaY21la3N6?=
 =?utf-8?B?SFhCeDZISW94b1JwM3ExQ0lTNDhlVEFwOWpOaFp4NzVIU043Q0NEbVJ1YzNZ?=
 =?utf-8?B?YStmdTUyNklmUHVnOUVUM3ZkZlU1NXpzUit5SURDbkZvc2NwczRab3pWYWFu?=
 =?utf-8?B?SUxnaTltbkk4RU43ZlNUV0ZZN0duY0E5ejd6dWIyMmEyaDY4Sk5Eb3B4MzBP?=
 =?utf-8?B?dlpYOXI0VWVacUF1WWZPNXQ0cWRyZk1LNFJMeTFVdTR4TTlSM3FRK1ZUdXRD?=
 =?utf-8?B?MWZ1VzR2bk9IeTNnUnhGd2YwN3d2VXBEZ0d4MWl2cm8vajZwdWRHY0ZnYnpW?=
 =?utf-8?B?NzBWdkkyNW1xYmtEd3ZOa0tTZC9tckE3RTlpNWI4b3JlZ1Z2S1dQTGVYRk5L?=
 =?utf-8?B?Z29LNUc1dHZxSmZDMjM2UXlFL0RROThLVm0zZ2xrOWNMTWlEeE9Vc2F4bzgz?=
 =?utf-8?B?Y0hCUGsrZTJrQzdlQVB0cW1KSEpNR1JaTmYxWGtOZTlRL2pmVUt6aHFLWW5N?=
 =?utf-8?B?aW0vRFdZcDMreHdWNUh1dFM4bU1xK3ZHUVBCZThwNisya0Z5ejlSVkx3cERw?=
 =?utf-8?B?dUpvWElQbStzYWoyc0lUbEk4ZGl4M2VxSGQrSzI4N0RyVXVZcUNIRGN3VGY4?=
 =?utf-8?B?dkdYV3NwV3IwYkR2MEx1N2ZORjNSa3dEM0N6WVlZTzVUcHpZbS9BSTJQS3RM?=
 =?utf-8?B?Uk8vM1RmSGNCOFZQRWlBQnhXeW50cHNtcXZIdnNKejlMSVVBaU1lTUxXb3V1?=
 =?utf-8?B?OVNLRTFMaThaSXFHbVR2TkxEY2xxMzY5L0pGZWZSN051NmFCUjlxNWFYSS9w?=
 =?utf-8?B?dVZ4aUcrVDBDOU1XS21LQVoyRStzQWc5a0M2d21kUGlFUEJCVFRVZ284QWpW?=
 =?utf-8?B?a1IvelZJS3JQclNVTFpWN1hoenZ1VzR2RVhkMW1qRTZrRDNDMEFVNG5uRUI3?=
 =?utf-8?B?OGdqMU9ldXVxQ0kxR2p2cXNISlhIQmUwK1UydEZxV0VKM2xna1QvQmttNGE5?=
 =?utf-8?B?dFh6NHVrNlN6Qm9Cck92RUM4alA0d05NUnRmb3JnemEyY3BvcE5tNWlFV1B4?=
 =?utf-8?B?UENaS3MrYWc4YnNxdndOMzlWb3g2ZHdsazdTcU1VaTdacEJHY2gzTFh0R0tr?=
 =?utf-8?B?TjJERXRpZkhxd0pLNTlocHhlU3hRd09mUncyeU16am8veVBQcE1taFNNdExT?=
 =?utf-8?B?STc5QkZMVHZzZnhrdjgyQWYydmx5WE4zVmxYTVlERXNLNTZ4NWNhQzVKZ2F4?=
 =?utf-8?B?NmZoampiR1pjS3pHY3JjNlpUbHJLQk15UVU5ZWN2SEkvc1dmcU0zQm5TdGJa?=
 =?utf-8?B?ZFQ2M05rU09PNDA5VFM3TXVTVnRJL1RRTzk2N3IydDBIV2IzK0xobUNZblFX?=
 =?utf-8?B?bnlVSW15dkNHMjlIYXRoN04wU01KN0NOU3RIbExQV2JiTHNubmczcklsZlh2?=
 =?utf-8?B?SDFhMWJEaDkvQk9DV0lkOVV6R2szWlNGbUxUSFdSNnkyVmx6aVdCVnc5WEhP?=
 =?utf-8?B?VkVRL0JOZlRLZG9jbDZ4elVvU0tqSUQ1elRDN1NLMHRwM2JrbWpKZCtQUnMw?=
 =?utf-8?B?UnNmKzZsWlRZT1JEUmE4WjhacForME5mWlB6RlMwR0lLOWszc1FqTUJiUUp6?=
 =?utf-8?B?OXBSbTRqNkNSeEd0Mmlia3ErTk9XRFJoak41NnhiK3ByY0dQc3pZR0FDYnVq?=
 =?utf-8?B?d1J2RkNrYXZnVTVHQWVzbGpmV3o3V2Zjcks2a20yd3pvZG1DQ3lUTktpR0VJ?=
 =?utf-8?B?eHRtYk1yRG9VdFVrcjhzVU14VXlVUEo3cEVUaHhzaFlhanlsY2xlb2tuMUlh?=
 =?utf-8?B?NzZFSi9iakJRY3JzTlU5YllhbzFNb2JLZG5XWUZJS0NCZEJBTE5OQ3VlVFQw?=
 =?utf-8?B?K2pOMXFxTkdkU2d0WitpVzBlVTYrUGVpdW5mNEJVMk41QTcyc1dBTnlVMUpO?=
 =?utf-8?B?S3RqTGV5SlF5a2I1NWg2ZXQxQ3Y2eXJVY0pVVWVoYnIrSEdpQjdVSUcrWDNt?=
 =?utf-8?B?Y0dLZ0pkS0thdEFnb2pmcUdlV1dFazdHSHpFUURuS2NhUHY0OG1BSTJJY093?=
 =?utf-8?B?aG05eGVtSTJNVTZLWGdyNlRuMWtOaGR4eUszencrTUhmQnMrZ3NlTGZqU1Ns?=
 =?utf-8?B?UnovelpXRUVQa2dzQllmSUdyS01IVE5qQkJTM21yMUh0TWVmQnBaeDdzcWc1?=
 =?utf-8?B?WUREWG51RkxwR3dZc25aVzMzWTRUTDFFM1p2K2dWRm9JRVVtU1RQUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1b02425-83cf-4ace-9874-08df601f97cb
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:34:51.7737
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UdcDE6WH0y+AQPIlykC/kwK6nlE0xoKS2g9TzXpRXIPuk9LokcXJqoUevGqAShpm98rAv2EfW/+X/lE3WEJXYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10973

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
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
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

