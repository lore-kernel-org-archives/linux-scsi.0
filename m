Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939286;
	b=Z+tkN6R/YxwflJScgS1N6xOfjN6MpCvSniPmN42irxE77CCKcZbaXC1h3ZSEtPl0/4hC
	 /aGcXP9a5aDydq+KyM2p6eLUV+/LlBozNd2nX2/lLW2MeRGYACrKO9GWHplIgox6GnNxe
	 5m9wqc9j0sXxTAoIC/7wwiPhT2F/7EPb+TuRizaoGeAATrdSbF1C5blqoNh6BoNTnfCht
	 CKn+Ml2Con7wBRriTdDAe05q395BUVr++1j65xqPDcui3S/PVSw+znqYvUe4IEA5OIiON
	 a+KBIOHGDcxgCm5OkJ7Ir5XA2MtElsbjfv6Ilj4rYXyNnh8snY/Fo6JDJwcj3OATbPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939286;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=tIQhLs7UO6A4BVXsBbjL3zq8LgzQUPz7oE7dcqK+3yQ=;
	b=ehf5g5pBNApIMSScuCgYSDvD+X6PHq4a0XLxiAiwCg4JpkOo/8sh8GTtaCUTDJDqO3Rp
	 NnxDgbjGlBoLlgZSIcmV7GpNZJB8u9CdUTwwbt35NgpdL8t/d3avf9L+l0Lslrl0J1MjM
	 DeYuxldLL4YQTgcPWGjs3ICIVOfAccGUYVe39e8PR2MTcP3ZVMvS4gp/4P5r4QPerdyUM
	 bof4bLE/VY+2dS3rlOR1oIoArmSt9pd6/sZpLvWzcbIORzaKHka7sDo5EsoGBf2JSigX0
	 w6NtzXX0xHokn9WZXHsvh22tUt5AEMd8Gwticq0i5ts31pwPlb/q+ybpTq9NP4sTw0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VUa5+eB3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.40
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010040.outbound.protection.outlook.com [52.101.69.40])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BF5606A31A;
	Tue, 22 Dec 2026 11:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VUa5+eB3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mOYrYS3WLJZkx59dNQFtmD2VJ+zoExI00K/q4XDP9v8iA8E4Q5+ONfGCoGRbUSAEj1xSquxtQRjyHBAd1nBWTd1wL6g8K3bwLzoaVpZiQFGGDU/wXLjxyWpEglHmgf6MxlM2UkxNVUuZ9rP4+yJt+79+GfyWcFln+tlkxiDYOsTB4FfsL6xIRLibIIea4+t2U/6+fcna03ibbFV0NSa7kESJUVic/LrRn54XbZpJjfuo1hsSn7rz6IxI0Apg3KNyO6PiwoSjibQv7vXj5TaU7TGV8+NEIdA50xFU8ArptZD3MBKVL/5rOU3JLxbEZEsC7oh4yjbXHdo7rmOD6ZhjVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tIQhLs7UO6A4BVXsBbjL3zq8LgzQUPz7oE7dcqK+3yQ=;
 b=Upo2rnKb5QoR+nWkkIv24XEDRPeyOdNGMERNIvWJDOIuKWNHWONMvNHLrxNrm7+rrN+i7D63FVD7AC2qwKcjAyXnObn1i36TB1Y3Gk27UKFM2PecI2TLqRK/yYzFagklf95hfp3LhNzZIxhlzvzUoYix9wP419YN0K7pbrZAGEXMCT8e+dcrlNPM068G8vmqBcQAlVt5xeptGA6jQUYEs4BG3Wgg7xVQmLZoVN32DgwR6a4HW6irHKGPhJ5WzGR6mrpIhbiHmwcyh5wXQiQ2uXi1gPhb+pTVPNuECc0a+5i6eLf3JoCnleaOSfLiLqyE5qDToAUGreP35VFI0B/21Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tIQhLs7UO6A4BVXsBbjL3zq8LgzQUPz7oE7dcqK+3yQ=;
 b=VUa5+eB392yGnfn3ZD25gvqY6NWefLITi9RmVop9XREpEorHxV1sPTe89ISs12xwOLWNpxCUGEEP2bX5+zSAdiGM0IbG+tUoW+G3jDUvyjWQeVOuDV9QI4h/0YMSJRLUYeTlSgmLMqL+HBjhomZn3z1S7y3058uVUShaM7rf7Is1JJ18BoIydSb27R/1tbPbyAcy1LMZNKKuRdwlx73h+lG8/xxuVOOlsehbuUQldPjHFusJtwpRUnNLVvGRIr9Rt67Nnh7sKCvkRbop7nL4diyNclKkD0wpwCWvnuv7atLWcwklsNa6saG8nBD5ZPDgccUZmZTV1O748MvMp6vvkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by AM7PR04MB7093.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:34:41 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:34:40 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Subject: [PATCH v14 00/15] Add S32N79RDB UFS support
Date: Tue, 22 Dec 2026 12:33:50 +0100
Message-Id: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACJgKmsC/3XNTQ6DIBAF4KsY1sUwoKBd9R5NF4hQaVI1jhob4
 92LdtH/5cy8+d5M0HbeItlHM+ns6NE3dRgg2UXEVLo+W+rLsCCccQkACS0SOjikKHitaJEpKXg
 qrdaKhJe2s85Pm3c8PWYcios1/Wqsicpj33S3rXAEWIN/7HCljJZGSAuQQ16mhwYxrqc2Ns2Vr
 PwI/Alw9gXwACTGCe5MpkCzH4B4AULhByACkBvIpWaaMZ29A8uy3AHmcPKmQQEAAA==
X-Change-ID: 20261114-b4-ufs-s32n7-b8763256eaa7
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939274; l=20651;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=AQaCK6YXtEAgvXC+WCyrRSBKiAD13uJWxvZ5v+DrFJQ=;
 b=nr1uEX1KRLu4X08FxLAILCnGbIwFFaGGb+lQUoHDbkCQJr9JhXdjWARM1ArjkHN5xoR1NGk+Q
 v0k13hOSi4xCnYVp57q15/rEbtF968hb+kCzZAsPcucU+I1FXRgru49
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P190CA0035.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d1::11) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|AM7PR04MB7093:EE_
X-MS-PublicTrafficType: Email
client-request-id: 53c0c8a3-9496-481d-9706-49e7b2cd79b8
request-id: 19b0e2ee-a497-4e4e-707d-08df601f912a
X-MS-Office365-Filtering-Correlation-Id: 19b0e2ee-a497-4e4e-707d-08df601f912a
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|19092799006|23010399003|1800799024|376014|7416014|261021123027099003|10067099003|261028144727099003|261102123227099003|261009223027099003|3023799007|261102130727099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|11063799006|56012099006|6133799003|921020|18002099003;
X-Microsoft-Antispam-Message-Info:
 whWUwBYyjdCGXP9B3a+XhL6gLlbQSoJBCJ8muJX4KYPFS9vQDjmIk8ZvfEazdSatJZPXvLKejczD4ZoSFMv/tf6B2BTPgODo5UeqZyaCMy4cwgW2vyyV9KkJuwDT1W2X50Q9auDOu7cLWBuTRtiwcS0mcjs4Lj1xBlVfKTsaNIbYY9c2i9eKRJkL54F2m0d5Fm8TNPl2T5tcX3qZw0bZ6jwpvMQ/mlAoJdePW/SG5iisjOKt2v1gpTCMgliMsaFevsBsiy5GVGUC+wvT/6DQa0vASSawglg2gdHWyqd1fTSkKImcaw82zaEfYqikjluZY1/9P5IbwZGTrAMm+5omQOkmJQO8LfoVmZ+aQ9/Tj8aia5bPdX27Ce7Ddh2US/AI1QctYEuQwjnjbxKszYUIDrogvP8ND3gH2MR1v8kh5VCx6fRRD5+7jkGDP3q57qq8V/ea4pm/XkE8UB9KZO99b9itnyb6EZztLRYvnvHJ6JPlSinYWm1lDfvQ2a4RTMTYVIgy1JQupByQPQ+Ivk6VDVEBYasUo9dJTJ0G7AccjipvP+iZ2J7a6MSLpDH2n3T7eAK4e7wI/ze2uJ5ZDKpe/j4GY6Yw5LhaXEL0+7RIcCpZ5O2PvaHT5/qBS5otpLb+5bz0mO0VFLjOfeYZ3tLIS6jG2zRnk5PMa3D1w2NIuxs=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(1800799024)(376014)(7416014)(261021123027099003)(10067099003)(261028144727099003)(261102123227099003)(261009223027099003)(3023799007)(261102130727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(11063799006)(56012099006)(6133799003)(921020)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?YzVob0dFdVlLMWd1a3VRWjBGK1lTdmxSQTlWZU5GWDFhdHJzN3R0aWl6aGJC?=
 =?utf-8?B?L0lWNjQ5STdRU0Y2NTlJaDVncVRtVVhnaGJXbWtXemplaXU0L2xmMGV4M3B5?=
 =?utf-8?B?MFp4MStvNWxMa0kvZ2RNMFlkRjkxM3RKTmgrS0l5YVBpYWZMYWlVODBPbkFl?=
 =?utf-8?B?NDZTVFJGMTZSbS9WVGVxeHBGRTJBYmY3NE96SjNPcWVTa1RhdXVUbVhybVZC?=
 =?utf-8?B?Vkg0akMyTFBqN0Z0MXA0MUN4Uy9OdTBEdmVEd3l1VnBtbFFOZGNFUVZVamN5?=
 =?utf-8?B?ZUduNVJ6aTNBbnArOXlYemlxN0MxSWlGVFEwQjE4QmN6SnJqUTAvTTNrb0cy?=
 =?utf-8?B?dkhHOWs5a0RLMURhS0crcTlNUEhlY2lmaVhpV2xTOXJBbVNZTUNHblI2OUJF?=
 =?utf-8?B?N3lpNWNaTHJqdHNtT0NNekhHY0l0SG1hV0hEQ1FSYmFTcWIyZ2NBczZ1SWZL?=
 =?utf-8?B?TC81UHhLTkgxRkYzMkFRb2RhZ2VxdGJpREROWXFTQ0FoamxGRjRXaVprZ3RE?=
 =?utf-8?B?SEFFMW1qS0VGWGc5QU51dFN4d0tKRTVaUzZlbDhWa0gyWXA0QUNTeFBhYmJT?=
 =?utf-8?B?ZEt4L0xJWG5PMjc0cUlpWUpOQ2xUUm1FQjdNaFhTV1hrTFQ0R3ZHSUJ2bTlI?=
 =?utf-8?B?UmRDU21YNFg0T1p4K1A3dzdMcUF3SzV3MDdyd0dlQmc1SkJWK3BjWTdhay9Q?=
 =?utf-8?B?Y2ZyQkY2ZjJ3bXBzWkhnK2VuOEcrODRVQjE3UjB3RnVLOUtqOG01RFZoQXE2?=
 =?utf-8?B?ZGtYSU9ESk9zVGZ5d2JaWmtLSkZuOC9UeS9XdGNqdlBuc0VXd0pCSElqVjZF?=
 =?utf-8?B?NGhoT3g1Nlhndnp0ODBvNWVnQmNVcFFTckFBbk9CTFFzcmozbVk2dEJ6QWJs?=
 =?utf-8?B?RVRnQS9xd1NFTTdoVEJMT1hYekh2d2VDZTUrem4rUklndk1kN0gwZHNPRTQx?=
 =?utf-8?B?UkFVVllMV2NuQVBHTXNZVHd4eDR0R0s4RVVhYVQ4YnIzTi9hdXhGeUpwRUNs?=
 =?utf-8?B?Ui9GTWlHZktiRmNsNFB2MWltMEdjNzF2MmtxMDlYVW9TaTBxNVJVa3IyWDlM?=
 =?utf-8?B?YW11VTBGcThoTXhVcHdwY1dTNXhQWlBkcjlxazZRaUdFOUFkejVuY0RQRWVJ?=
 =?utf-8?B?bXRqUm9TN1dzLzFXazRwMVVncmR4SEN3UUhSMWZHTEw5SDhneE41UmZQSC9D?=
 =?utf-8?B?SVRkcFkvenJQd2xRS3NuQVZpWldpYXZ1bGJENTZoNlRmVGNwOXRuSmlzdk9O?=
 =?utf-8?B?WDUzc2xsaGIzR2xLWGpwbXFQNFRicjdzd1k0ZFppc05mT0NacUgwVzhUTzBh?=
 =?utf-8?B?MGlDQTdLL3c5d1Q5VVNMeFpWUXJ6SjhCUXRjK2Y0N1NtVG8xcmh3cTJxUEN6?=
 =?utf-8?B?eWR2bjFIdFNzVFFJZFFzUVJUREFiK2NVdlpoWncyMWtiakt5SGhGMlpDN0pE?=
 =?utf-8?B?cWZiQVcwV3phR1JpN3lOZ0tBNVpQL1NMOVlXSHllQk1WVm41Ujk0R1BYQjZv?=
 =?utf-8?B?WHJpS0FHRi9tRmQvZktlRytXUE16aWRFZ3VyN2NmTWR6MXdkZldkODhlemJG?=
 =?utf-8?B?aVo3MHZDUUpzbUhVK0l1OW4vZkQyVFVTOThvbUNjQnE2eXRNclpKTkFsUHcx?=
 =?utf-8?B?QlBLNzJUVDlNNE9XZlN6Nnk1ZjNxMEF3KzBNVlZ4OWlHdDBYMVFNUWN2QmhT?=
 =?utf-8?B?cDdKSHZITmJSMVJMNTVJSHBTOUFraEhkUDdJS1pHVW5sbVhORVczbjRtYzRG?=
 =?utf-8?B?TmY5VnRZcWNuUUJZUXBiM1ZpZkMxQmwwOU1PaVZtcjdyb29UZzZvUVNsY3FN?=
 =?utf-8?B?VGYvdisvOFJBVWFNalNFcHNKZ2JZRmtEckx4Z1R0TSt1YXBmUGJPL25oZVQ4?=
 =?utf-8?B?dWJFYzFaVEd4UXdTNlI5eVozL3JuN25NK1d1c3U1SlM4ZHA1T3d5TGQvUkdj?=
 =?utf-8?B?VVJlLzZhaUd5RTVsOTFIaHFlY0NBeHIrSzRLNXU4NmpXdWtSR3Q5Yjh3Q0Rr?=
 =?utf-8?B?OWdYeUFTNHhxTC9XQmlZd0pLM3BnRTR0UFF1LzZDU2NFTzdKOHhiL1JnUURv?=
 =?utf-8?B?bFlrUW1zcVNTOXU2TkwyU1VIVGN2UFducnV6NytVRFJWWTgxNjdOQ0JIU3hR?=
 =?utf-8?B?QktKRHJNV3lPenljQXk1VUF0MUNaWXdyeUtPdE5SamszUVQxekJuUy9uQm9w?=
 =?utf-8?B?NHVrYllrYjFlTlNSVm54ODRibkpOZU85TVIwTFRIbXRSZlhPcE5ienRLRkJP?=
 =?utf-8?B?VTdBMDRPMnVhVlNNWFRXSVIvZEI3VTJZc3U4OUIzRWx0U1Y2MFU3U2F2S1Yx?=
 =?utf-8?B?Sk9zVlNnc243VTJJckF1MFJrQW1ueW9CdENwNDdjQ1B3Y2UzMm9oZz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19b0e2ee-a497-4e4e-707d-08df601f912a
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:34:40.7585
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8MjKxScrcJpqjJlQnRhKY8bl7l6i2qfb1YG2vb1kGM6zEP+waeyuOQaAVKN213lY5CDh2VgQYcb91neX5Ckoww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7093

This series adds support for the UFS host controller found on the NXP S32N79
platform. The controller is based on the Synopsys DesignWare (DWC) UFS host
architecture and requires S32N79-specific M-PHY initialization/calibration
sequence. It is compliant with JESD-223D "Universal Flash Storage Host
Controller Interface" v3.0, and supports up to HS-Gear 4 speed grade. It is
compatible with UFS 2.1, 3.0 and 3.1 devices. The MIPI UniPro is compliant with
"MIPI Alliance Specification for Unified Protocol", v1.8. The MIPI M-PHY is
compliant to version 4.1.

In order to keep the S32N79 platform driver small and avoid duplicating common
DWC code across platform glue drivers, the series also refactors and exports a
few reusable DWC helpers. In particular, M-PHY CREG (CBCREG*) register access
helpers and the shared M-PHY CR bitfield definitions are moved from the
existing AMD Versal2 glue driver into the common ufshcd-dwc layer, and are then
used by the platform drivers. The series also introduces a generic Hibern8
TX-FSM polling helper so that multiple platforms can reuse the same pre-link
checks.

Device tree binding documentation for the S32N79 UFS controller is included.
The SoC and board DTS updates that instantiate and enable the controller are
no longer part of this series and will be posted separately.

Changes in v14:

ufs: core: Return a negative errno from WLUN suspend/resume:
- Added Reviewed-by: Peter Wang.

ufs: dwc: Return a negative error if the link is down:
- Added Reviewed-by: Bart Van Assche.

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h:
ufs: unipro: Add TX/RX FSM state attributes:
- Added Reviewed-by: Peter Wang.

ufs: core: Add common Hibern8 TX FSM polling helper:
- Added Reviewed-by: Bart Van Assche.

ufs: dwc: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Report a positive UIC result code from ufshcd_dwc_dme_set_attrs() and
  ufshcd_dme_get() as -EIO, so that ufshcd_dwc_phy_reg_read() and
  ufshcd_dwc_phy_reg_write() always return a negative errno. Updated the
  kernel-doc Return: lines and the commit message.
- Dropped the Reviewed-by tag of Frank Li, as the helpers now return a
  different error value.

ufs: dwc: Export common clock divider and link status helpers:
- Added Reviewed-by: Bart Van Assche and Peter Wang.

ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset:
ufs: dwc: Move shared M-PHY CR bitfield macros to ufshcd-dwc.h:
- Added Reviewed-by: Bart Van Assche.

ufs: dwc: Move Versal2 RX rate-select handshake into ufshcd-dwc:
- Dropped the UIC result code to -EIO translation in
  ufshcd_dwc_phy_rx_ack(), the CREG accessors now return a negative
  errno. Updated the kernel-doc Return: lines and the commit message.
- Dropped the Assisted-by tag.

ufs: pltfrm: Add a flags argument to ufshcd_pltfrm_init():
- Dropped the Assisted-by tag.

ufs: pltfrm: Add a flag to manage fixed rate clocks:
- Only fall back to fixed rate clocks when freq-table-hz is absent. An
  empty or malformed freq-table-hz is reported with a warning.
- Dropped the Assisted-by tag.

ufs: s32n7: Add NXP S32N79 UFS host controller driver:
- Dropped <linux/kernel.h> and <linux/of.h> in favour of more specific
  headers.
- Dropped the Assisted-by tag.

- Link to v13: https://patch.msgid.link/20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com

Changes in v13:

ufs: core: Add common Hibern8 TX FSM polling helper:
- Factored the TX_FSM_STATE DME read, the error print and the UIC result
  code to -EIO translation into ufshcd_get_tx_fsm_state(), now used by both
  the polling helper and the timeout report loop.

ufs: dwc: Move Versal2 RX rate-select handshake into ufshcd-dwc:
- New patch. Move the rx_req/rx_ack handshake on RX_OVRD_IN_1 and
  RX_PCS_OUT out of the AMD Versal2 driver into
  ufshcd_dwc_phy_rx_ratesel(), so it can be shared with the S32N7 driver.
- Convert the rx_ack wait to read_poll_timeout() with a real 1 s timeout.
  The original loop bound was a retry count of 1000000 CREG reads, not
  microseconds. The register sequence is unchanged.
- Report the lane and the expected rx_ack level on timeout.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Ordered clocks and clock-names before interrupt-parent and interrupts in
  the example.
- Added Reviewed-by: Rob Herring.

ufs: s32n7: Add NXP S32N79 UFS host controller driver:
- Validate the core clock and derive ONE_US_TICK in .init(), so an invalid
  or missing clock fails the probe. The return value of the link startup
  PRE_CHANGE notification is ignored by the UFS core, so the validation
  could not be reported from there. PRE_CHANGE only programs the cached
  value now.
- Use ufshcd_dwc_phy_rx_ratesel() for the RX rate-select sequence instead
  of the local table of RX_OVRD_IN_1 writes.

- Link to v12: https://patch.msgid.link/20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com

Changes in v12:

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Dropped lanes-per-direction, it is implied by the compatible.
- Dropped the related paragraph from the commit message.

- Link to v11: https://patch.msgid.link/20261114-b4-ufs-s32n7-v11-0-dc36e11919d5@oss.nxp.com

Changes in v11:

ufs: dwc: Move shared M-PHY CR bitfield macros to ufshcd-dwc.h:
- New patch. Move the FAST_FLAGS, FW_CALIB_CCFG, RX_OVRD_IN_1 and RX_PCS_OUT
  bitfield macros from the AMD Versal2 driver to ufshcd-dwc.h, so the S32N7
  driver can use them instead of raw values.

ufs: pltfrm: Add a flags argument to ufshcd_pltfrm_init():
- New patch. Let glue drivers request optional behavior from the common
  platform code. All existing callers pass 0, no functional change.

ufs: pltfrm: Add a flag to manage fixed rate clocks:
- New patch. Add UFSHCD_PLTFRM_FIXED_RATE_CLKS. When it is set and neither
  freq-table-hz nor operating-points-v2 is present, register the clocks
  listed in clock-names with a 0 Hz min/max rate, so the UFS core enables
  and gates them without scaling. This replaces the dummy single 0 Hz
  operating-points-v2 table used in v10.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Dropped operating-points-v2 from the required properties and the OPP
  table from the example, the fixed rate core clock is now handled by
  UFSHCD_PLTFRM_FIXED_RATE_CLKS.
- Reworded the commit message accordingly.

ufs: s32n7: Add NXP S32N79 UFS host controller driver:
- Pass UFSHCD_PLTFRM_FIXED_RATE_CLKS to ufshcd_pltfrm_init() so the UFS
  core manages the fixed rate "core" clock without an OPP table.
- Also clear the DWC BUSTHRTL clock gating enable (CGE) after each HCE
  enable, as clock gating is not supported on this platform. Added the
  DWC_UFS_BUSTHRTL_CGE definition to ufshci-dwc.h.
- Moved the local N_DeviceID programming from the link startup POST_CHANGE
  to the PRE_CHANGE hook, before DME_LINKSTARTUP, as in the recommended
  sequence. Kept the local-only CPort 0 setup instead of
  ufshcd_dwc_connection_setup(), which programs different settings (it
  clears the host N_DeviceID_valid and sets the device T_PeerDeviceID
  to 1). This additional context is provided here rather than in the commit
  message, as it explains why the suggested alternative was not used rather
  than the change itself.
- Defined the CBREFCLKCTRL2 ref_clk_en_unipro and ref_clk_en_app override
  enable bits in ufshcd-dwc.h, next to the existing ref_clk_gating_support
  one.
- Embedded the variant ops in struct s32n7_soc_data and recovered the SoC data
  in init() with container_of_const(), so device_get_match_data() is only
  called once, in probe().
- Documented why SCM_STATUS is first written back to its reset value: each
  M-PHY start-up sequence must start with the PHY in reset, and the PHY may
  still be running on the host reset / error recovery paths.
- Replaced the raw M-PHY values with the shared bitfield macros, including
  the CBREFCLKCTRL2 override enable bits.
- Updated the commit message for the CGE and fixed rate clock changes.
- Dropped the Reviewed-by tag of Frank Li.

- Link to v10: https://lore.kernel.org/all/20261103133215.1385823-1-larisa.grigore@oss.nxp.com/

Changes in v10:

All patches:
- Dropped the "scsi:" subject prefix.

ufs: core: Return a negative errno from WLUN suspend/resume:
- New patch. __ufshcd_wl_suspend() and __ufshcd_wl_resume() may return a
  positive result code, e.g. from ufshcd_link_startup(). The runtime PM core
  treats it as a failure, but rpm_get_suppliers() only checks for a negative
  value, so the LUs consuming the WLUN are reported as resumed while the host
  is in the error state. Convert positive values to -EIO at the WLUN PM
  callback boundary, as ufshcd_init() already does. This replaces the
  Fixes: rationale previously carried by the dwc link_is_up() patch and
  covers every source of positive values, not only the DWC glue.

ufs: dwc: Return a negative error if the link is down:
- Dropped the Fixes: tag. The PM-boundary issue is now fixed in the core;
  this patch is a cleanup so the helper returns an errno before it is
  exported.

ufs: unipro: Add TX/RX FSM state attributes:
- Fixed the commit message: AMD Versal2 has no header with these
  definitions, only users in the .c file.

ufs: core: Add common Hibern8 TX FSM polling helper:
- Changed the subject prefix from "ufs: host:" to "ufs: core:".
- Fixed the helper name in the commit message.
- Renamed the internal per-lane poller from ufshcd_poll_tx_hibern8_lanes()
  to ufshcd_tx_lanes_in_hibern8().
- Log the TX_FSM_STATE of each lane that did not reach Hibern8 on timeout.
- Moved the prototype to the non-extern declarations and dropped "extern".
- Report a positive UIC result from DME_GET as -EIO, so the helper really
  returns a negative errno as documented.
- Fixed checkpatch --strict alignment checks.
- Dropped the Reviewed-by tags of Frank Li and Stanley Jhu, as the patch
  changed significantly.

ufs: dwc: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Reworded the commit message and explained the static array race.
- Use the "name() - description" kernel-doc style like the rest of the
  file.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Restricted lanes-per-direction to 2, matching the driver.
- Explained in the commit message why clock-names and the single 0 Hz
  operating-points-v2 entry are required.

ufs: s32n7: Add NXP S32N79 UFS host controller driver:
- Changed the subject prefix to "ufs: s32n7:".
- Added <linux/bitfield.h> and <linux/bits.h>.
- Reject lanes-per-direction other than 2.
- Dropped redundant error messages and the remove() wrapper.
- Used u32 for the ufshcd_dme_get() result, aligned register offset style,
  clarified the SCM_STATUS comments.
- Documented the PERFORM_LINK_STARTUP_ONCE quirk and spm_lvl in the commit
  message, and updated the HS rate-select bullet.
- Documented in the commit message that the DWC BUSTHRTL power gating is
  disabled because it is not supported on this platform.

Changes in v9:

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h:
- Prefixed the RX_STATE_* and TX_STATE_* enum constants with UFS_ to avoid
  polluting the global namespace, and updated the existing users
  (AMD Versal2, HiSilicon, Qualcomm).

ufs: host: Add common Hibern8 TX FSM polling helper:
- Use the renamed UFS_TX_STATE_HIBERN8 constant.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Added Reviewed-by: Frank Li.

MAINTAINERS: Add NXP S32N7 UFS host controller entry:
- Added the imx@lists.linux.dev mailing list.

arm64: dts: freescale: s32n79: Add UFS host controller:
arm64: dts: freescale: s32n79-rdb: Enable UFS:
- Dropped from this series, as requested; they will be sent separately.

Changes in v8:

ufs: host: Add common Hibern8 TX FSM polling helper:
- Added Reviewed-by: Stanley Jhu.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Let the UFS core manage the core reference clock: declare it in DT via
  clock-names/operating-points-v2 so the core adds it to hba->clk_list_head
  and gates it across system suspend and runtime idle. Dropped the manual
  devm_clk_get_enabled() and the struct s32n7_ufs core_clk member, and now
  read the clock rate from the core clock list.
- Dropped the ufs_s32n7_calculate_us_tick() wrapper and inlined the division.
- Dropped the unused struct s32n7_ufs hba member.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Added the required clock-names and operating-points-v2 properties.
- Dropped the Reviewed-by and Acked-by tags.

arm64: dts: freescale: s32n79: Add UFS host controller:
- Added clock-names = "core" and an operating-points-v2 table with
  opp-hz = <0> (fixed-rate clock) so the UFS core manages (and gates) the
  core reference clock.

Changes in v7:

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Wrapped .prepare/.complete in pm_sleep_ptr() instead of pm_ptr().
- Fixed code alignment issues.

Changes in v6:

scsi: ufs: dwc: Return a negative error if the link is down:
- Translate a positive UIC command result from ufshcd_dme_get() into -EIO.
- Declare dme_result as u32 to match the ufshcd_dme_get() parameter type.

scsi: ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset:
- Added Reviewed-by: Frank Li.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Added Reviewed-by: Frank Li.

Changes in v5:

scsi: ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset:
- New patch. Split the macro reorder into its own cleanup.

ufs: host: Add common Hibern8 TX FSM polling helper:
- Return the real poller error on timeout, not a forced -ETIMEDOUT.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Dropped the jedec,ufs-2.0 fallback.
- Removed the select: block and the clocks description.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Documented the timeout values as driver-defined bounds.
- Wrapped .prepare/.complete in pm_ptr().

arm64: dts: freescale: s32n79: Add UFS host controller:
- Dropped the jedec,ufs-2.0 fallback.

Changes in v4:

scsi: ufs: dwc: Return a negative error if the link is down:
- New patch. ufshcd_dwc_link_is_up() now returns a negative errno on failure
  instead of a positive value.

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h
- Added Reviewed-by: Frank Li.

ufs: host: Add common Hibern8 TX FSM polling helper:
- Refactored ufshcd_dme_check_tx_hibern8() to use read_poll_timeout().

scsi: ufs: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Added Reviewed-by: Frank Li.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Added Reviewed-by: Frank Li.

Changes in v3:

ufs: host: Add common Hibern8 TX FSM polling helper:
- Use -EAGAIN while polling and only normalize to -ETIMEDOUT on timeout, so
  real attribute-read errors are returned instead of masked.
- Drop the stray delay.h include in ufshcd-pltfrm.c; the helper lives in
  ufshcd.c.
- Drop the now-redundant dev_err() after the check in the HiSilicon driver.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Use devm_clk_get_enabled() to enable the core reference clock.
- Rename the family-level identifiers from the s32n_ prefix to s32n7_
  (structs and functions), keeping the s32n79_ prefix only for the
  chip-specific data.

Changes in v2:

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h:
- Improved the enum comments. They now cite the MIPI M-PHY v6.0 tables.

ufs: unipro: Add TX/RX FSM state attributes:
- Added Reviewed-by: Frank Li.

ufs: host: Add common Hibern8 TX FSM polling helper:
- Moved the helper into the UFS core (ufshcd.c).
- Split out an inner per-lane poller, ufshcd_poll_tx_hibern8_lanes().
- Expanded the commit message to document the -ETIMEDOUT normalization done
  when converting the qcom/hisi checks to the helper. No code behaviour change.

scsi: ufs: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Made the DME attribute arrays const. They are now initialized inline instead
  of by later field assignments.

scsi: ufs: dwc: Export common clock divider and link status helpers:
- Added Reviewed-by: Frank Li.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Renamed the patch subject and simplified the commit message.
- Renamed the binding file to nxp,s32n79-ufshc.yaml so it matches the
  nxp,s32n79-ufshc compatible string.
- Removed the nxp,mphy-boot-mode property.
- Made reg-names and clocks required.
- Removed the conditional if/then/else schema.
- Removed clock-names.
- Changed the compatible from jedec,ufs-3.0 to jedec,ufs-2.0.
- Updated the example clocks to <&clks 0x92>.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Removed the nxp,mphy-boot-mode handling and the mphy_boot_mode enum. The
  M-PHY firmware always runs from ROM now.
- Added a struct s32n_soc_data for SoC match data.
- Moved the calibration writes out to static const tables.
- Renamed struct phy_reg_cfg to s32n_phy_reg.
- Moved the rate-select sequence out of link_startup_post_change() into a new
  pwr_change_notify() pre-change path.
- Used devm_clk_get(dev, NULL) and dropped the redundant core_clk NULL check.
- Switched to *_PM_OPS() macros and pm_ptr() for the PM ops.
- Clarified the Hibern8 poll timeout comment.
- Enabled Auto-Hibern8 instead of setting UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8.
- Reworked and improved the M-PHY initialization sequence.

arm64: dts: freescale: s32n79: Add UFS host controller:
- Changed the compatible from jedec,ufs-3.0 to jedec,ufs-2.0.
- Removed clock-names.

arm64: dts: freescale: s32n79-rdb: Enable UFS:
- Removed the nxp,mphy-boot-mode property.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
Larisa Grigore (15):
      ufs: core: Return a negative errno from WLUN suspend/resume
      ufs: dwc: Return a negative error if the link is down
      ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h
      ufs: unipro: Add TX/RX FSM state attributes
      ufs: core: Add common Hibern8 TX FSM polling helper
      ufs: dwc: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc
      ufs: dwc: Export common clock divider and link status helpers
      ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset
      ufs: dwc: Move shared M-PHY CR bitfield macros to ufshcd-dwc.h
      ufs: dwc: Move Versal2 RX rate-select handshake into ufshcd-dwc
      ufs: pltfrm: Add a flags argument to ufshcd_pltfrm_init()
      ufs: pltfrm: Add a flag to manage fixed rate clocks
      dt-bindings: ufs: Add NXP S32N79 UFS host controller
      ufs: s32n7: Add NXP S32N79 UFS host controller driver
      MAINTAINERS: Add NXP S32N7 UFS host controller entry

 .../devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml  |  55 ++
 MAINTAINERS                                        |   9 +
 drivers/ufs/core/ufshcd.c                          | 113 ++++-
 drivers/ufs/host/Kconfig                           |  12 +
 drivers/ufs/host/Makefile                          |   1 +
 drivers/ufs/host/cdns-pltfrm.c                     |   2 +-
 drivers/ufs/host/tc-dwc-g210-pltfrm.c              |   2 +-
 drivers/ufs/host/ufs-amd-versal2.c                 | 159 +-----
 drivers/ufs/host/ufs-exynos.c                      |   2 +-
 drivers/ufs/host/ufs-hisi.c                        |  50 +-
 drivers/ufs/host/ufs-hisi.h                        |   6 -
 drivers/ufs/host/ufs-mediatek.c                    |   2 +-
 drivers/ufs/host/ufs-nxp-s32n7.c                   | 557 +++++++++++++++++++++
 drivers/ufs/host/ufs-qcom.c                        |  44 +-
 drivers/ufs/host/ufs-qcom.h                        |   2 -
 drivers/ufs/host/ufs-renesas.c                     |   2 +-
 drivers/ufs/host/ufs-rockchip.c                    |   2 +-
 drivers/ufs/host/ufs-sprd.c                        |   2 +-
 drivers/ufs/host/ufshcd-dwc.c                      | 200 +++++++-
 drivers/ufs/host/ufshcd-dwc.h                      |  51 +-
 drivers/ufs/host/ufshcd-pltfrm.c                   |  66 ++-
 drivers/ufs/host/ufshcd-pltfrm.h                   |  12 +-
 drivers/ufs/host/ufshci-dwc.h                      |   8 +
 include/ufs/ufshcd.h                               |   2 +
 include/ufs/unipro.h                               |  22 +
 25 files changed, 1086 insertions(+), 297 deletions(-)
---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261114-b4-ufs-s32n7-b8763256eaa7

Best regards,
--  
Larisa Grigore <larisa.grigore@oss.nxp.com>

