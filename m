Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939320;
	b=bIor6vofk+Njq7wz2zSd//UEREIiAzxeCVSQo917c8oWLmLxS8o1fWelzVaag8Ps7MTf
	 7rkBniBu3Qtv4xOGoeqg+fAaf7/jW4U5vCKzjkUemnfAL5q+A6tXurtYnocnSbj7orLhv
	 96cfL7LcHITBpwusi7lDCVUPic2zJRdD/26PmEuzuwcyoE20cOG+tamBBNH/rA9LvrPbL
	 ddhlztFdJhGDj39st2dLSZw7su4OcGrpauylem4x96BT9+9lZ6EvpLIQ4L8cz4S9jmBsb
	 +QynS/RhkkNCpWynmtLXTtfSNypklhUZ5GbRURgMOogoeh44u6uRAR1rzLK4WpQ+/uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939320;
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
	bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=;
	b=AxclpPZPFIEjvzurLkfrmqjeNaIkzCpW3iV3nuzhd8w/Me/B/fviFMV+gBnebQJqU4xn
	 WDeddERHj+GiaL0pBqcQa8AqF1S4GEO2MrV/eG9Cs2leffQXU2fdZL54g3IubTywXK5Jm
	 O+dRdPrZDgNHaIHj1r5ZFafnoPSudkVcsmRZqdGxO5wJO8jNM6vDgzqyl+MgBJRa9U1aj
	 ojf91wdhKu0ZZpK5/5Cia16inHHPZRUhpbITTj8k9xdgLoXd8D/6lRLUwOM6rgGlCNpnL
	 zqYDkKXI2eyC9nVv+bWxnXI+0Fo6Bge5fudenWHemTkg0qFczfbSKSru/VS5/Z9eaRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=m3hQPenN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.60
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013060.outbound.protection.outlook.com [52.101.72.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A26606A681;
	Tue, 22 Dec 2026 11:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A26606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=m3hQPenN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ICfUQK8O8/DIbT2RPEolm0VMHIfYY/JtuMf6+5QwkYYWyaIc7S3DGK4prklMZ/2Vqpvjd2qAkreRG9kmGrYDja1qZDKvqz4gTchm5xOd1QKcoT69rZSrIt6MIMPhfBl7lmtob3HSQMv3+ukVW/CMtx+aylMk2oqhi3DK7c+OO3fM4TEs1J5Zh+P6ME7m8Oi/VosMbK2bUuXk9Z46PyM5B0B4vNTCWLhlQwijYmNpTwlwwVyk8u4RBg7rXkN8iy7XD4ZgRLahdcP75AxNxh7CrA4vJhRYaoj2vo7GlfpMZ46XTtC9FHn2Dcp6uOrBCWRy25w7ToN2McxI1AOAGhzICg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=;
 b=LdazmZv9Wpv+X3Ol/PvOAeIb4Zdn07xF/gZsUeTEwPwSRnOTu91l9aRxWl6sRMgJUi76BG9lPoSMUOjNAinUKrtSTWN/l1d1SBkwZw0MbPKSf222X2QnnJ7CLLqN6zS9g0MVj47S0g5RfPeJQ8qVs35V+hj+COu+ATnQ0qK4lXIuhHSly3XCZber3e9J6OUMTGYR26JpvAGiHSiUprKrZDWza4XYdN1ZyFN0IZsFL9MumowpJdp8rVMrrqk26kaBkn5vuJDh8A2r5VcSBB1py2QTMl7FbND7KEal2jVodlf6yjq4wdoduIyccwMz4R+5EPQmH3je2rZdVJeh4ISOnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=;
 b=m3hQPenNrn96D37yrhEiW/U+tVgzAFZ3xYjKrJ1+sBwpXSxPtz/aNJ9NCHpz4XN+R5ajydtQRfMbFXTj0MENrerp0ZWMJIf5rNn9E8fw7x82/EFKRC62l12DK9sHrQx8GBO15hS1J/L6lFNHjLwFDJUIbWxN5g3DIblCv6cdv4urSNu+od8zfUEhUNiaDVD8RSVVrQvUMb5Ep5wgkNgeSMkEF8X6Fm8/Z9MZTUhpvqr7rhWuhIHuUHn+ajigX7UCr3jTvkYQ4q1MfrOq1zVVwvjD9ccnaGRcgK3TyPxs1LFmlJI+jniZwdsPmpbyAbPV+JWi8FcHE50RzF6yi0qh/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by DBAPR04MB7462.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:15 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:15 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:34:03 +0100
Subject: [PATCH v14 13/15] dt-bindings: ufs: Add NXP S32N79 UFS host
 controller
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-13-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939277; l=1945;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=QIvSLy77wHkf8gl64cCWY013jDD3caLhapZjNq0hoEQ=;
 b=jmWpePStbGeQ5NYIc/vcfHv+Pj4qH/TWFIoFP8Hjo4f3RSaskyTRnpSlupAR1YLUcHYcqECYe
 Krb/XG8ezDeAhil4ExFCfzu966UWBNnGd5+9mYY7XKPWtLxWxcqwmP+
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P251CA0006.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d2::15) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|DBAPR04MB7462:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9d0f14e0-9cec-4296-807e-f0138ac645c3
request-id: 8f513a13-3085-4386-9ec0-08df601fa5b4
X-MS-Office365-Filtering-Correlation-Id: 8f513a13-3085-4386-9ec0-08df601fa5b4
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|19092799006|22082099003|18002099003|921020|261021121427099003|10067099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|261102123227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
 NseQHvVNO+e7dfHgYfRBVuy6PBtowveo0PhjFdLGLxkIMGOAWv7hprDHL7jPyZbJjYhPLSO53VCaZqrRAmyRkpNE//t0nFHBwZChcUdAsMn7xbx5GS4hq+5mjh2gw6DhwATP8QvBZVX0Y6a0DMHKrp5xtifhR5dC/4U7+Sc8eb58pKv0a4gUITitA0MDS5xRehblRkzTlx8LccA8Jx0uQb7cdyxk79u4YhcNVlxK3yW7oTmiN8W/li2j8PQoQzePjCDL6fLKQXhRIrLLES/tms/cD93AC5FBdUb2Ju4z+93rT5wJM8b9NSgNyPV9IgUIwORVOADrzdBSpnjArSyqZoBg/3VJX54LqHCWdzV+VS4AuUh5ptD21ztlWK8fTFI5QvXw0dzu1IqNDOOxL2ePdpvBpT3zCgva04lBkkxuVvn5V7dmWLoMMB69wznYY3CNnCjO3G7muEFVZYcNy6tZluAin3h9Z+EEwqsjTEIZM55/IXUqUVCGnfQeTHAMVSLAZ6r9CJWe/rp/cvG6xTyDO5ZfL4gi5XeoXS+kfc77BRBEOQ7pHhypcxeNjcdC6YBgs/hQObgq/zmIvxrTNb5KAVGtcN9zOVcTJuBBBMbHqBI+5FbLfgbbQMOKsLym/hmyzIEoZwSsC4iuvatIke3wZseKuUNU8y4nqaKlrfheasE=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(19092799006)(22082099003)(18002099003)(921020)(261021121427099003)(10067099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?VGc1elhxRmV4ZnVtV2gvQVAyV3V2RFhhdXF0SEoybXlKWFlqZzRhSElhZGhD?=
 =?utf-8?B?ejRzeG5aaWxmREFBZ0JqOFF3eGlCUVhVRTZzVENZK0laN2tpVm9mK3d5K2lP?=
 =?utf-8?B?RTY3N0lqeWZKejc4NUV2R3ExcWxiVE5XSFhYUjZoeHZNRTNZU2ZGb1FBNUFw?=
 =?utf-8?B?MjN6OGE0bTNqWGY4Rm9QNi9kZDZEY25BdktEbXFhbHc0SFR3ODIrcEFKVnJu?=
 =?utf-8?B?RTFBcUVzNXhBd0ZWZmtENGhrdEdnc3dKTUdrVmpZaGdJRDlRZUdQQXYwWktH?=
 =?utf-8?B?akk3ZGw0TVNjZWo0NVdDQUl5RVc3dnhacDIrOEtDYVlHck5OMHdtNHNBMFND?=
 =?utf-8?B?YTJhZjJDS3c2UDdjZDdjMGpIRVpwNkhPQ1AvZldYeSsycUlWS0RYVWlwNEFP?=
 =?utf-8?B?WmtGbUpsYm5Db1dsSU5pdVZkM29uVGtlZExMYWNMbTQ4ZHp0WS9LSUJvSkU3?=
 =?utf-8?B?Y2V4VDNTZ1BWRE9mTmFnWDZIL2djaEM1cnFqLzN2ZkMxS0t6YTdKelJYMVI4?=
 =?utf-8?B?UnY5WDFYWnFjYVRqaXV4V2hxSXVUNDAxTDVEck1SVmdzY1BuU1JTUW1DVHlo?=
 =?utf-8?B?K2tyK2VrWUUwb0VTSkNNbVJTd2c2RUZyeGY5UWZlRW9Kbmc5QTAyQzAzUkJS?=
 =?utf-8?B?ajQya3FaUzAxdGVLOVhDNjNLQXFxTDNZSkFTN2N2aU80bXU3dXRadDRDZmg2?=
 =?utf-8?B?SUFSUHdVVFljVUE0a1VZeFV0T1FhZFJYQzZlTTJFaWM4WTlXQVlpSStkeU8y?=
 =?utf-8?B?V0wvSXpMQW00VEtPQVl4ZXZybUpKS1FNdENDMHNBdVFvQk4xL29ZS3FMRXcw?=
 =?utf-8?B?cVBGc2puTjBmaCs5ZXo0aElmN1F3OTRaT3VTcmhOSlcySGFQZmFsWm5vUUdG?=
 =?utf-8?B?eU82RmN2UHlCM1NLWlAxdlpHYlB4Rk5vWVlKM0h1Z2lqR3o2ZUhLaG5OcHhD?=
 =?utf-8?B?Vy9iUW5aV0J2eUZFamNqQk1EbElxOVZBWVR6YjNJR0NWMGxzNUc1MTBUeFJz?=
 =?utf-8?B?Z2xiNm1ZbEsvTmR5dGxPeWtOd1F6Z3AyZnNEUGN2dUltL3VMcjJSbHdMblVF?=
 =?utf-8?B?ZVR2c1ZJUi9TaFBuNlEwWHUzVDg3cUVldjZEMEFaNjllaVpheFFhdlNIWHJt?=
 =?utf-8?B?Ym1qNWVhdUFpZUltUzh5UEdHT1EyY05LdStXbUVGMUtjcWVOTUYyQzJHaytw?=
 =?utf-8?B?a0sxZm9pcldpV0dUb0x2cWtHK2FQUytQUi9NV0FpU3VIUklmQ2lhUGUwdVhR?=
 =?utf-8?B?M3ZNN081Zk1BUXpFSGtJQ0JwN2hTRHpjZ0M5SjQ1ZGdWb1NPR0ZxdXVNTHBW?=
 =?utf-8?B?eHY0SVVpUkpBaTdYa1d2UDVWbFpUQWpRMUdRbmg5VEo1TysxUk12NGlvTHRu?=
 =?utf-8?B?eCtZbjdBVUlTWXpPdTlvTWhNYkRLR3hCdkVKSWU2dG9oMFR2SjlBYUlneVhI?=
 =?utf-8?B?REJnd1BIUVM4SjBabmtMZms4MHRQU2U3QXEwSDc5UGU4WUFLUklOMFpZdUZk?=
 =?utf-8?B?emx6NFd3TUplUnBNbXJwdmxYb09oTm5JUFM4d1dtMWttVUJPTHlmZHZvbUdI?=
 =?utf-8?B?NVN1ZjFnbndXcTY0aXJCUnZyM0FNY3o2blVNSHF3L2N4RmIxaHhhT0ZWb3dy?=
 =?utf-8?B?UzIzQmY3ZkdodHQ4bWRmMk11R0lwZDVFcjdZdjN1SzcrYmVFWmgrS1FCbFpU?=
 =?utf-8?B?WDJ0UmJXT2ZHMVYxSC8rQ2lXdHJMSCtGVGVMd3ZCVkJldTVGeXFYWlROS1Ni?=
 =?utf-8?B?RUFDNE9lQkpxNzBsYjFYUEhaRjVDTHYzNGlXcU9tNC9xanNBanpZc0NzZm5C?=
 =?utf-8?B?RnkyTVNFN3pPd3FRZUMvMkVHZ0pYZlFLTlZoWlQzNFRsM0hTNlZ5SVhYbnA3?=
 =?utf-8?B?WnY1c2ZOdHRybXRJaElwdkhRZkY4NjBwL0pqMFBPZjZaVWQ1NEF6aHVkNXVJ?=
 =?utf-8?B?dmxQdGdEZnYyNGtveUtNb1pEaWo3RFZkd0JoNEhaQmgyMzdVb3k0S2FLWFVY?=
 =?utf-8?B?a1RDZ2tYSk1EVWxVNXllZXJJeXV4bWo0a0E3MXR3WDkremtLTkt6bDQrR1A3?=
 =?utf-8?B?SDE5akFNNGUzTUttUFl6Nm9NWWtHVnRwdTlyVUpBSXppTWx6ZFhWNXR3KzRQ?=
 =?utf-8?B?bDJRYWswdlJWUmI5cGhLRFF3VEZiUDBXSkV6MUlOMmc1Z0pSb1ZJSHl0Mnhk?=
 =?utf-8?B?c0lSU2RnU25YQWc4ZitweGlXSzBvejNXNlFtOWxkZHNXaHNXYi8wQTBNQ2JY?=
 =?utf-8?B?TGNpY3NjOXIxRThTaW1aTXg5TGdUM0tUeThuaTdSSGFjYklZZnpqZUFnSEFa?=
 =?utf-8?B?N1g3TkloVWJHWjBQMUlHVFd0YlhJY2RRZzU3cU1uTnNjc0hETDR2Zz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f513a13-3085-4386-9ec0-08df601fa5b4
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:15.1318
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y6bG0aF1E6UPBcHU0OlUCAkqodFMHDvF1ZjjBLRFh5aI2HwGSi57KUmHZGJ3Lg6+MXD6fm6BkKQETnHK5zSG6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7462

Document the UFS host controller on the NXP S32N79 SoC.

The controller has a single functional clock, "core", whose rate is set
by the clock provider and is not scaled.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 .../devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml  | 55 ++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml b/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml
new file mode 100644
index 000000000000..991d71444e05
--- /dev/null
+++ b/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ufs/nxp,s32n79-ufshc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP S32N79 Universal Flash Storage (UFS) Controller
+
+maintainers:
+  - Larisa Grigore <larisa.grigore@oss.nxp.com>
+
+properties:
+  compatible:
+    const: nxp,s32n79-ufshc
+
+  reg:
+    items:
+      - description: UFS Host Controller registers
+      - description: System Control Module registers
+
+  reg-names:
+    items:
+      - const: ufshc
+      - const: scm
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    items:
+      - const: core
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+
+allOf:
+  - $ref: ufs-common.yaml
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ufshc@4ac80000 {
+        compatible = "nxp,s32n79-ufshc";
+        reg = <0x4ac80000 0x1000>, <0x4ac40000 0x1000>;
+        reg-names = "ufshc", "scm";
+        clocks = <&clks 0x92>;
+        clock-names = "core";
+        interrupt-parent = <&irqsteer_coss>;
+        interrupts = <211>;
+    };

-- 
2.43.0

