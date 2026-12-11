Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982096;
	b=3qDJdbHCK5KPOC9ZJquO4+LXCfq+Pf/A//1D3SinHNMeZXrg+7y5UKV0lDr0rn/mdbFU
	 MV3slwxPt4F0ckjrb+MwoCxoH19Wrau4a7rtudGUkPcKO6mddkjrp11GFudUUrMxpc24Q
	 wO7YCGvY7ibObdty6/O4TuHqbRqKZZcSWtsv04txcvzUUz+SSneWIEcqppuC4aZZ7CIGw
	 y/anPy2zDs5mBgES98DyI7nzXPPFtRVb3y/3qazPaN1kvIAu594Mpk1Qd2Pu8muHBfjcK
	 Cy5Z6tdM1Lo1EgUYPVwurq1EyRcJOwX3LaPa6o+jWDg+S6XRoK/DWSEcqk1mVz7c/xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982096;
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
	bh=lp79PyTlN6ly3yiJb8actsEt/E3LciHwrY5HAotTb5A=;
	b=l5BevVuGGoX2WgMRdaF6ClwlW2o2G1ogjiHBpLT8mjaY/EMO6/BH3CKybi4cGaxRHNuI
	 qCwuAcB6gIZq/OpR+8bN3nX+k3Pya5kODEVunbxhbQ8okpEA3QZBCULttkfRW7JQyOGbM
	 7tUdMgWOaMXp+tYjo+rjIhULAopEkCUq39EgidvjJJ6Or2PJe2Okb4+ImXX8HyM3tLNFo
	 AILtkeaytBD+0HgRVxvis8eW3Ls6c6J4s6KUf3ekeDJCZQDnldR+ZjDUJhp1Rw1khwe2I
	 jed1HQHAmP7g0hN7McOuSdTfgFtPAEyZ7WxrsgdX+NDXt0jZ7r/nIfQxXPjzBT8y62Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=yDTsvOGe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013048.outbound.protection.outlook.com [52.101.72.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E85B606A68F;
	Fri, 11 Dec 2026 09:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E85B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=yDTsvOGe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cvq7sctlODdCdSNAn9JeqYDRRgp9i5XoJNswfmFXbPqq5k1pmudXCp7YEvjPEeT8OyOcQ+58eyB/BxaPm6CCMSIgpORoan30f0R1LgQHJ0HpS7JQIpaFSEBSMDWRoQUIVS9xM1ALtxlBkunsyW4rpDjvJPDviJi5DI3qSSbwDXyj8J4A+DztgqZtKSNzaYiGQMIeQOawwswfPdD+PMAnoL16zG4cSG1GC/WVLemWYN8+V/v+YPYfm8oOkLXLpCOUohgK/5zmzTp2tFwVm3HPuPg5eZyzu2Gimn0jeLYtKdxh8P8updEjLkCjy5LsIuRUVN+3q4CqVRNLCGagG77v/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lp79PyTlN6ly3yiJb8actsEt/E3LciHwrY5HAotTb5A=;
 b=mnIDgYYu6aWldoZnmXLkvSTExVTWyLN9q/1Dv/XtvILz7B7j+FwkkAZeSkVBBIdU/jft4Ww7l8hgWasspjcwUuzyxLzfUCbmkF5lVgRgm4sN6iRm7l8X2qPuAi1gZn5K7fzwyOBlOgPjlx565gB+FrH241LmwMo5wL2xT0F4R0jAlZUAHbZjK9oL/LrX7IdwxYhhYtX+brybJOZcg1wM9fyoRfc2VAdFLRz9/IeGf1fMI/4wLfT3O35EFbUVV++rEAjkEWKe21U6cSYeD0OCK4d/rUeBmLUW7YgXl2J5p41MVc4Z47pm+519Q54AlnXoYCKppAMM/AYs76PChj1Cqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lp79PyTlN6ly3yiJb8actsEt/E3LciHwrY5HAotTb5A=;
 b=yDTsvOGeNv0yBCotaQzRWPxVc5q29Fks+z8etiP6I/MNzKDAgiX3EShZ9Am1zMrebZArKBkcRjvPY4pcH9rMMU7BF52uwkY2gcZPyGfVQ6qylKgO/Po+aEPRkY2PQtMb28yAz8Wl+LBplNVaCLCFoSjEEA9MtOKRngPWypNwUQnhFllJnffzzPIjE3ScgEzrrV5jGzBvFHDHUwvWe3MVHyzHvjKVWdBe3JBKAKlI/jGpz8to/SRIv/Stv3Yo3PcZHJC0L8CcgBX6dQuXZ1bohdOCELYzBnDPeVwdfori0GJfBiVfnwawKdxE5deEnDs6vwkbXaS/Eh1RK3xaSwGUPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by CPHPR04MB989611.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:31 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:31 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:12 +0100
Subject: [PATCH v13 02/15] ufs: dwc: Return a negative error if the link is
 down
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-2-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=1730;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=3iqhyDqtSmMHTy7iRVwvJKugbIlnKe/5rACzitf/+kM=;
 b=/S6dNX+QcgSqd/J6/xCXbWEuW/OCMKBO+9Pdo9Lml2qAEEegJgY3iCnW7nW/GyDKo/fZee2Ly
 OE1MmKUB8qiAHTrOGgM+npm8IzIfxE2I8x6uJV3gGZR+gPKKidUhT4M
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|CPHPR04MB989611:EE_
X-MS-PublicTrafficType: Email
client-request-id: e4a1a6e3-4704-4313-8acd-fff0866d9ddf
request-id: a36c04f5-e29c-448d-45fc-08df576aefcd
X-MS-Office365-Filtering-Correlation-Id: a36c04f5-e29c-448d-45fc-08df576aefcd
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|19092799006|7416014|18002099003|921020|22082099003|261102123227099003|261102130727099003|10067099003|261022105027099003|261026121527099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261028144727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cYKpnYFJ9oYPAhHIdUY6H/JpPv8KQENhJius6bbeJbolUSPt36dZGSY5ImcfWiGXU9QbemJldnWoO2uydbQ8wPBp//iX9aZe/B0CSd7T/xVViWDsgZEYXxaiHPE/aNdg6FZvyxtnpWEOpiplXDkUlwT53ePwCR/3DfSOOjq3dmWMJ8QKQyCvBpEM+7ZCPa1WAoUusIqwYFvGW+5tkdoJHt1akB5NVWavfOer/Yf8HOb0lja1e1QZS3dl3tNdScz9BH4x15h1bcEeSdISB+D2r9EUwqr7CAMaZ5yIYurmM2VcfcTjbvM1UiNUR+FFkVBhOHT3iLw0/3SDwtRBluj0R7cQRmd+X/+iNNpHmmfpaHwZfzaAOu4j38eLN2U1Zx2JQO9+shx3FYDQrBu7FITBPJIW1ixMav1orTqT8f3UEzp2yKeXoEPdNWCwWdQ5nVqJpzCOIF1R54nsiehG9aTayWWMa//JlKlNnK4CYe3DR0rAUrPcmG6QR2OKf5BztbXGqLYW7pizNutumP9VR1uKUlEg2k1aXZ+4ya+P0PtfmekNyJp0nYDkweqiRz/B/4CFrj71cpol3at1a2lsbWFBRI6YCpOH6XRYoXdNnXaGo1J19AODJrvHaUQ9QO7Q2OEuAk0Szg5orAy/3mE0fR7MqpFx/lo2ThEOcOv3tbXmqQ7SmW3e0/cQaRx39LVgpFC9yvA3/bjy0VR3HKcSEiIVqA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(19092799006)(7416014)(18002099003)(921020)(22082099003)(261102123227099003)(261102130727099003)(10067099003)(261022105027099003)(261026121527099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0ZmWmxrT0pjQ1RqY2d5RHNwVEFxQXptM2RuZjZkT3IxTHhXSHhSVG9zd3dr?=
 =?utf-8?B?Nkg2TVFSdFREcUl4bnVUM0pkSWVrODNucnRibzNZL0cxMmwxRXVxWGkrcEVr?=
 =?utf-8?B?d1RqbklPelBZeVJ3R0QvaXYyZi9BZkZzbHhyeWhiWmxLSCtvckN2ZmMyekts?=
 =?utf-8?B?M210Q2pBaWVKUm15VHBRUkpsb1NBZnQwVCtWUUVrNXM2SlYvNVVHZURVeG9J?=
 =?utf-8?B?aEpEbWtYZXM2elpDaXM4d0dqRVJGSlJGdm1MQkdwU1NJTmtMdGVPQm9SSnZt?=
 =?utf-8?B?S2hYQnZEK1pyUVQ4eWk2R2NsOXdCU3JzemhVSDdDMEI4dEd2ZDdaN0RDN0I0?=
 =?utf-8?B?MkYvZ3BDZThvYzdkL3VORGpxSmFZZE5hMk43M3VabWhjeG96aGtLK0hDamR0?=
 =?utf-8?B?dTlodktzZDNxWFk2V3FoTFR3cko4aUJrWjJFNmVwZFkyZmppbVZTZURiK2FO?=
 =?utf-8?B?c1ZGa24yT2ZKZXN5Q3RUUDVpSzRtY2FxeE5vYldRMmRaUmhXb1RUWXAvSEc4?=
 =?utf-8?B?blJnb1ovaERqa1gwdTNBSG9qbnhydFZnNzB5UXFxa3BtTnFIQmkrU3JGNU91?=
 =?utf-8?B?S2IxcytkQm85T3VreTB6bzUwcGlrTkhOVzFjMzk1dGVmdXFBUlpjQy9qdmFz?=
 =?utf-8?B?UlRrbHBqdkVIZEFUNGNvV3hyZktxcGw0TmdhWGhrZHlSYmxKN2RKU2hSRytM?=
 =?utf-8?B?TS83NjVadFBRS1JDSHM5dEc2b0pGeUZmOXFvWHhleklJR2lQVERjbUcrcTJy?=
 =?utf-8?B?bGF6NWJJREYzd3ByWjE0Tlg1WVR2dVhZLzRVNk0yeUt0a1UyQ0lSenE0NEtY?=
 =?utf-8?B?Zjh3NDNmN1pEVmtKTDhiQjRLbkFPYmpSWkRHZkJhcUdNbHBrOXRrdjNvRUNi?=
 =?utf-8?B?WW55NnNCQjFsbVY0d3BHOG50d2IvbkRCbWZXcGxYUloxL1g2NzlqMU1wa21U?=
 =?utf-8?B?Vk9yMDZ2cElJdlVZWFJ5UXFQS2xlUlM0dlBTWDJDZDFCeXRiY2xQRjBKU1VU?=
 =?utf-8?B?K3JqdnRESWZNU0ZDeFU5M3B5SVR2YXRLcjJkVFovaTcxN0tjRjBLUW0rV0NZ?=
 =?utf-8?B?dGNWZDJFYmd0UGNpN3FPRmRYWE96bFBZNDFmUEJDRndsaXExbGM0Y0dFeCtK?=
 =?utf-8?B?M1BaT1RFZTdKMVlNNVlROUtGTFlHamwzdDFhTG52eElwL3lqeWVtK3ByWThB?=
 =?utf-8?B?RGlQbDNrUzlvaXNnL3hlMmRpZklIby9jRG5qc1hGZVZIVWZiNWdJdkhaZ1Y2?=
 =?utf-8?B?Zk9kZTlMc2IvWXU1ZnNtTnNBcmdvTkVadUVSamNOV0tuMVNMTElUcmlqQ3FP?=
 =?utf-8?B?bVNTVmdab0U0ZUlpa005TFczS1psQzlsUmpxUHJwclVmTXQ2elIrMkJIWW40?=
 =?utf-8?B?VlJZT2xRL3F2cGJEOFR4N00rT29FY0IxY0oxT0NzNmJxRlAwWE1VK3U4UG1y?=
 =?utf-8?B?NGV1MGdxdWdWbE9Qb0xaeE1XWjlCUk5MRUVNcExUUkpZdjhDa2hYYUpDVmdq?=
 =?utf-8?B?bG01ZnhtcEx1d1ZXeDFYSTFnSVZ4dVNZdzJQOHFxaHJROGE1Zy9lN1psWGVu?=
 =?utf-8?B?N0VxNUMvSStGRjNmRExuWUt6dWt4ZlM0bXU0WHZ3UEsySjdJai9jWGZYSyth?=
 =?utf-8?B?ckJLY2RhZUhsajBrelg5STRsNHNGcUxQN2FIeWQxdXVacGVicG55WW9NaldX?=
 =?utf-8?B?VnViUTFwYWU2RWsyYklkL1JQdkVjK2twazgxWXJKaTJmUXh2d1RlMTVkQUY0?=
 =?utf-8?B?NWNOZDR4cUxsd1dLelBnd29oRHM5R2tRZVNvV1VYbC94UnR5QUY5Y1kzM1Mx?=
 =?utf-8?B?MlgxcFozN1o2dnUxWU4yZUQzRWE3OWd3YUJGanp6WHB1TnNLNDNMTXhtam1D?=
 =?utf-8?B?L1VmazNRbzVnQ3piL3dmOUFsUlVYT2poZFNJZ2ljbzlDSGV6Z3E3V3FiTjZo?=
 =?utf-8?B?YzBCZkxwMWZyV051MElseGhQa2hMRWg2cktuendNdUFNcWVjTm50ZVMwWUNa?=
 =?utf-8?B?ZDU4eFc2MjVhejFoYURrN0xEcXNJREh3M2RxT09ITzNIME1idXF6R1IrVURM?=
 =?utf-8?B?YUZ2ejJzSksxZm5ISzRJbDFCTzNLOVMzb0xOZXdqYjBoL1hsU1Bub0p6R1NT?=
 =?utf-8?B?dzZxYWkvS0FQamhEMVNiaEhtSW1PaVNNaFFsMml0OUR6aE5CMDBqeCs4T0Zk?=
 =?utf-8?B?YWxMSjRSNDRiQnYra2Q5a3VnK2NyWmdvTUpIM1dtOXRTWnpYclBiL2RnK0dn?=
 =?utf-8?B?Qjkza0VBSkNTUFEvNEJPWEUySGExSk84REt5ZEVEMEZkTFVQVjJSVnRUTDNE?=
 =?utf-8?B?Z0JCWUdPRHVGdittYkNhKysyRWY1KzVWeGNORTI1UEdkWVJJRUNxUWpYVHlR?=
 =?utf-8?Q?F5vuxOkv0hnGd2oo=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a36c04f5-e29c-448d-45fc-08df576aefcd
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:31.1856
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wWZe7P4gPQ4U+Nc6zy17hOTS3Zz06AlCVgqXvlapaFqGgLsmmg5X6bU8sLLzMv2TWpBNUOMdE00r8t7gOii+Zw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR04MB989611

ufshcd_dwc_link_is_up() returns 1 when the UniPro link is not up, and it
ignores the return value of ufshcd_dme_get(), so a failed read of
VS_POWERSTATE is also reported as "link down" with the value 1.

A subsequent patch exports this helper for use by other DWC glue
drivers. Before doing so, make it follow the usual kernel convention:
return -ENOLINK when the link is down, and report a failed
ufshcd_dme_get() as a negative errno instead of its positive UIC result.
Declare dme_result as u32 to match the ufshcd_dme_get() parameter type.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/ufshcd-dwc.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index 21b1cf912dcc..71433b4d04aa 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -48,20 +48,23 @@ static void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val)
  * ufshcd_dwc_link_is_up() - check if link is up.
  * @hba: private structure pointer
  *
- * Return: 0 on success, non-zero value on failure.
+ * Return: 0 on success, a negative errno value on failure.
  */
 static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 {
-	int dme_result = 0;
+	u32 dme_result = 0;
+	int ret;
 
-	ufshcd_dme_get(hba, UIC_ARG_MIB(VS_POWERSTATE), &dme_result);
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(VS_POWERSTATE), &dme_result);
+	if (ret)
+		return ret > 0 ? -EIO : ret;
 
 	if (dme_result == UFSHCD_LINK_IS_UP) {
 		ufshcd_set_link_active(hba);
 		return 0;
 	}
 
-	return 1;
+	return -ENOLINK;
 }
 
 /**

-- 
2.43.0

