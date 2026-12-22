Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939325;
	b=KMcLei5l3jS9MnqzmwngX8y7XpgaRqzzTfsPncllGwwt1l5y4vr411UV84VQXkfIkYKw
	 2EH2yxWVq3MJ94JBGEiJJbqawO6pZx21jM95OqUs9NQLpLn4ePLQQBBN+cwLGjTGcz2pz
	 df/dlFSrJB+jzwctX7v9rgfrrEAATAI3QytJ/qVLd7KnT2bQz0JGIgRbf1HTLgWAAys7e
	 YUokG/C5gxgrCOTzCQvqy+2N/cqDumsNoOHc2/5JKz48NO7vzUwts5wfcW+v3GC2f4HpK
	 6u4gm9gq+UPvSv13VmuI4XHR51500bLNqo5/x+v+VPOdjimcvPbVX5xuwfNZ/g3dSVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939325;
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
	bh=oYrIix3zodIMxErcTTj8QLWFx2YNftC5vvWjvB9rtPo=;
	b=vtrR2bdKfo+brN9hFJvN+hTq7lYAA+BsPJpX2hoBBcb5+MG2IdGoGDmDZRfPzdjUYcix
	 ISYZssquGCfcm4fN9s95NHv2ex95kZtUcmKyA4OP/M4EcSiEtTKVZIoMx5UNR3JA1Rkl2
	 IER9MT888d1OlMjJ3Afd1I8WZ7DIWkzdXb2yGW7BOkw2cQ57QQcc9IXKI4b0a4UtQ4ZX0
	 5OVSGsONMThSvsJ7L05pkwZWcWl7di1k5ZK5Xo4HYuAW15DAxyKBRxAtZJleq8jGsRIl2
	 1ARlVmRxMEL5vbZfsWFwVb3uYywjr7Tw+SUyh7eQaYSkgG9b+pa8/trZd8B0q6BUROw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jrH8Cz+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.37
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010037.outbound.protection.outlook.com [52.101.69.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865A760A2614;
	Tue, 22 Dec 2026 11:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865A760A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jrH8Cz+r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TixuFrVltUfXMRZK/Sbbvak7EzRxShpa7PxtPsoDmYB5nEbBhLPKVPiW/e6Nvta0ZZaEszfv7ze9yQcAFkB01lRPmWqF006cN4ue6EI6WZKaeGHS5xo6m3nuxa2JhatsCjycod4qKLG/1MOqst8X8pBG2sJHOLGfhtdtVaRb3I1dg3j+7qgb7xNwRBY7bi7va+3geiWLmMgL8bquBCTcaj8AV1qFOE7kp9EEKTqZ6iXTjVeBvzdQpizQqiKWIn/59fCO/Qfj6ZjPmZdYYyAm3huSYOh8pFRcO2GDpzKI5YhxdjdZ4cjpfAa3OuSZUij7kciAaxXzofZtTRBh0b+dAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oYrIix3zodIMxErcTTj8QLWFx2YNftC5vvWjvB9rtPo=;
 b=fQR+RZ6Z/uhnfE93OwLemKf/ORcL0xmJNVTKItwRqndraTNfMzCAWmIl7QUksT60GLAW3kxwbzAhgCboHzioIIUB/7aC5kG4P5zfFeuveAm7DJNO3bPhmhoxOD4tVJ34BIif+eHzYEUx1kP5uV6d1gF9L1TrR9SoXCT0tOeVN80Zu5lHFDYLO3UhC0TmvNnvFXx+CzMOD8G/Yn7Ih/5JCIaMx+4mexyYCFFRprrz8MmF2UHVnuZDUrz0IIT7npvxtuSxsjBuQdGYM1AAYwRyHv9FJdX+pGNw8K8IpVaRWy287tor6rUUuOizmz9Z3Ie9HPyiCYOzBKkGCXPzaYWPPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oYrIix3zodIMxErcTTj8QLWFx2YNftC5vvWjvB9rtPo=;
 b=jrH8Cz+raXlVjWI8lzmWvEGgAdlZuA6GZA/ZOijGxM/MKW8Hw8dMpgjWUO90OgtT6mP/NW2pIGGRRF/uhUqop1psKeC2/pppVQoGH28lqcSAl/6S9UgrfriSVBP4SEVBuTuHBmPBfaSs83I6zRusvCpUjXm9OcjrvLeMnDJiTlImgShSiTCpucqDmftdph68rCERgDi2zlO+WVRV3jZ8Qftu/Cf8jxxU6OPVO+nxIyMzFMDuAldYjheRsp29m4amLqzG40glG57dYlgfyIwV3o9NwXevdLa8/Repl+N/YG50lIAI+DJJAHFQeWFofIc4qAEHKi2ndW1EkWyVlifBMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by VI2PR04MB10617.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:17 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:17 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:34:04 +0100
Subject: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939277; l=22841;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=J616H5BeQgl2crYQRCPVMsNvdQhOAnF7QxKb6iTa0PQ=;
 b=xyesoVjGb+UTzU65SHonnKDgHYAvmGIjCXLrhwsovfa8DG2xPKYRv5Xl6wV0mznPxk2Ju3jAh
 kXAVh/bNZh+BL7+fTUrlptFZutSU4QpYLv3RFC3lQosJqKtaLWzspnZ
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P251CA0003.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d2::9) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|VI2PR04MB10617:EE_
X-MS-PublicTrafficType: Email
client-request-id: 56df47e7-f468-49f1-a8a4-2891d77bbe2e
request-id: d9d72de7-74c0-4511-ed41-08df601fa6d8
X-MS-Office365-Filtering-Correlation-Id: d9d72de7-74c0-4511-ed41-08df601fa6d8
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|19092799006|10067099003|3023799007|6133799003|261028144727099003|261021123027099003|261022105027099003|261009223027099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|261026140227099003|921020|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
 zjucYB88pLgzmH74jWbd3vjigCOR2HpwIp0WIOppFWQH6GptZdJ5FLyaUR+tCnnml1s6iacYnpovbUa7Qah4YSc+gCXSKdcHF1u8OCexbKqY5gd/lfp7TG4cHycKUe+2hEbsPyB/fIqLyDmrcQmPqk3/UZKqkgxsFInQbEurFXdb6MlC+AwyB6a+hOcNT4SHWeVj0zYLNYn+wzUrDzhdLIiyncaRVhnEMh7kilDge9/SRN5WUZTQv8tNcAVi/K+7ROanwlqbBfyersxy0FRcQen+a0oHU/aj84mPv9Y2fa/qfl1R/Kqx9S4jwo5qbl5B2AsmlQf1cgY+ji8sKvMGA10ufIOQ89224sgA1fIcD8gVgcp1Dx45l5Dpup+ItkZJUDS8Vk/8X9+/p2vnYD836pMK6VLL8LdJUvPrRlk+lvbhWeipiWTXOtSq+JEMtx36loq/Y5aB7IQP1QzixxKLU4DSggHEAAc/U/rUtLggHBag7KpWRFHTdOrxaWR5RSGNVq4CL2wHtJxUZZfOFHnHRmOxOpDrAEgHen/laAmfhrOmv/bPa/Deggh4uUQxjgnshZVO1WtObx1PDnhcUOBnZQGac9ceGgTYfhLDPzIGZAuoiOl+iJbWS2J0/QTyM+iP/3uUx+I2Br1SCFLQSCHaeECXYNtlp/C4ZJc8NpDgNSrHZ7XGLgoJTyfg/zd30tbg/LW822pW8JdBovRaXDAYYQ==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(19092799006)(10067099003)(3023799007)(6133799003)(261028144727099003)(261021123027099003)(261022105027099003)(261009223027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(261026140227099003)(921020)(56012099006)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?UFFsaFRPLzJOUThTbFVCNU5QQmtvWFhsUTI4R2FvdDd1cExvKzdxbjI0ZVE2?=
 =?utf-8?B?d3Y2OU1hdm1UM25pOGRHR1ZvQUQ5MlM1ai9KWnJwbE4wNUt6MHFsS01WZkhx?=
 =?utf-8?B?dmpmRTN0L09DVnhWU1BySm5aOHhYSXVLcFRMWXF2cTJpV21BU2JkeVdVbEU0?=
 =?utf-8?B?b1VFMkdCOGFLUEN0ckhCRDFVeWxKdTRrYVN0bFNiZWF4Nm1GSzFDUmVXMUwv?=
 =?utf-8?B?M2ZXVFZrOW84cTNKakowNEpkVTBHU0dCNmFqNExzQXNvckphNG9SaWlXZTJn?=
 =?utf-8?B?NVZwSXBEbFRkTGQ3aGsrUkxqaFlTUHMwY21YY051L2lzZnd0aGV6enBzTDdT?=
 =?utf-8?B?Mkd3aUJpT2x2V2ZJVURmdFp5dHlydnB2aWtYSzYxWU5hanNSSC9kT1hFREox?=
 =?utf-8?B?TEl4VHFoOG5wc00rSG43UWlldWhEbUk3SGdLL0hjSlE3emY5N3VvTzRmV0xM?=
 =?utf-8?B?NHdzVDJwUGpuTEpOazlBSFBhYnd3SXRKMWpVdjB0MmZLNmZvdGkvc1I2elUw?=
 =?utf-8?B?SFp5R1JPVld6ZUNzbUc5SWluMWU5YzROQU12Ni96d0c3a1Z1MWMwOUx2M1Y3?=
 =?utf-8?B?aW9VZ1FhbUk3Q004MTNYZGNudnZPNDVWRGxsQm1FbXRRRXJneWpvazRYWmxI?=
 =?utf-8?B?bTRiY3YzaUR5SnVXQlZERS9NYjVCL3ord25TOFY5L3ZYdG13MDJMOFVHdFRN?=
 =?utf-8?B?WUZUSFhaZEdQWEhmVkNvYkpaS0s5cmZZM2w4N09RcDRDZTcxR2tIK0lHSG9t?=
 =?utf-8?B?OXhpTnloekdRQkl3RGxENVBrVFNVK0ZNbkNiS2hObVdLdUhTYUZSZlgvK1pP?=
 =?utf-8?B?bm1MQUk0ZFZKMHMyN1FlN29FUlNGZ0IxcEQxRWJ3cEMwbldHUEdMMTZES1VB?=
 =?utf-8?B?VWV6WUZKdkFhOXNSSm10Y1Z3K2RQM3dTUTZwczg4eXRmUVZXQzNVbXNXSGY1?=
 =?utf-8?B?TjI0eEFMNXFndTBEa3VQclFhak42Rkh4N01ORDFpSkpXWHNPT0NBNzg2QmZz?=
 =?utf-8?B?RHcvNm5nY2JjZGh0MGNUQkhiU1ZBaE9pTjZEbTBKN1hBQmxKRnM1RmJZVnNZ?=
 =?utf-8?B?S2xJTTlRdkl1RUtML1JNdmRpTVRmRURRS3JLZkpYQ2R6OXdIUDBRWW5oNHFO?=
 =?utf-8?B?a2xCdFJmSFZVdkdpZ2pNRlpjZWVQd1MzRk9ETjdsRXVzVWh0QVNUeUs1aWFi?=
 =?utf-8?B?c0praUMvSVg2NXoyQ2svTUI4Smw3b1hXekUveFQ4M0NkQkxRcVQwUjQ0Wk9q?=
 =?utf-8?B?UVJUVHEwRHd1K1pQU0h4T01ISVhTZjBsdjNEZzVFbGJaamx1VE9tN2JaWUhn?=
 =?utf-8?B?YnZFTDFLVWVmQVJZd0tJTnZTSlZMS25pRHhwUkZJdzI0cjJlbDZrc1ZjM21G?=
 =?utf-8?B?S1JxZTlqRm5uR0JrS04yUjdhWWNsQ3pkTm1xY1lJK1B2RGh5WFBhWVlHZnli?=
 =?utf-8?B?WFFIMTVtaUtVVmpyU1kwMTNCUzNjY1kzdE01em5wZUZrZTIzbjhCVCtxUklw?=
 =?utf-8?B?aUxkdyswcWhVbU9PZ1NVZzFRbHovUkVnbkVGektDYnNZVHhhSDN1V0pQemJR?=
 =?utf-8?B?emFKc1c5TWhkOUhFYVRodnFZZkJITFhpelpNY1N4OFIzYTJtbTFtYkg4Rlh2?=
 =?utf-8?B?aDhYdHBoWGIzQ0dJSzBBdFp6OTN5c2tVbDI3N3ZieStRUkJTdHBIMmcrblhk?=
 =?utf-8?B?NFcwWTJiRGFsbXdVWlpqem1XaldPd3hUWFJENVhaQUU2RlJ4MVJXOU0vNFI4?=
 =?utf-8?B?QkRDaG92TlBxUi9XRlBWYXE5amZkMmxvSURubUw0cHpFZkhnSzN0OHJZS0Rk?=
 =?utf-8?B?R1FsTXdhNE10TzlmQ2pOdTVGVlVlcis1SVpLY1Ezdmhid3hSTkVmdDdLWE8v?=
 =?utf-8?B?VExIOFpYV0hwZEFWSTdtWWlyTGhibnRkd3E0ay9vREhLVG1yQ01Kbml0ZzVE?=
 =?utf-8?B?bmN5M1F1Q1dhcjBhK3RFYVlUQ2M4MVJzOXpEcWxYNlRUbjBDaVZVbzdaTzZY?=
 =?utf-8?B?azQ5WFBZajVUTE1SVkxlQjVYL3AzazQ3YlNGOHhRL2w4ZEtnYkVjNjd5cTJp?=
 =?utf-8?B?UldSSHlhWGt1OVpDMGttZGlERWtuNG9mY0h3OTB5VW5OUDFWZHhwdHlTK3pl?=
 =?utf-8?B?SnNRcG5sQkowZ2NDWEpjZndxSmlHWGo1UlNoVWtrODdCbEFsSzVSTzZKOEpX?=
 =?utf-8?B?QWxwZnc1RkR6NzFBVitoSUYvNFk5aDJlVE05YjlEV3JTNXNJQVVKaTlpNDZI?=
 =?utf-8?B?d2s3VjdzeFp6cFhHZGR6c0lEMGRIN3JzZjVIcjN3YXV1aWJGaGRaSE9Td3VV?=
 =?utf-8?B?VElmTmN6Y0ZjaTRraWN0Um1lU3NCSkFJU1VVaE83YjN2dEdFUFZyUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9d72de7-74c0-4511-ed41-08df601fa6d8
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:17.1320
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MHunLjpLXG/tLeYWyv6N14Qi3IKFIragKHfAibUqjqaC7OsM5EDVo20xq8TSNscaLTb86Xv/gpjU3PwOFDpTJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10617

Add support for the UFS host controller on the NXP S32N79 SoC, built on
the Synopsys DesignWare (DWC) UFS architecture, using the UFSHCD DWC and
UFSHCD platform glue.

This controller requires S32N79-specific initialization prior to
UIC_LINKSTARTUP, including:
  - programming SCM.ONE_US_TICK and HC.HCLKDIV based on the core clock,
  - applying the vendor-defined M-PHY calibration sequence,
  - selecting the M-PHY rate series and applying the RX rate-select
    override before each switch to an HS power mode, and
  - clearing the DWC BUSTHRTL low-power gating enables (LP_PGE and
    LP_AH8_PGE) and clock gating (CGE) after each HCE enable, because
    clock and power gating are not supported on this platform.

The M-PHY supports several boot modes for loading its firmware. Only the
mode where the firmware runs from the internal ROM is supported for now.

The connection setup done after link startup follows the Synopsys
recommended sequence for this HC/M-PHY integration.

UFSHCD_QUIRK_PERFORM_LINK_STARTUP_ONCE is set because the link_startup
PRE_CHANGE hook resets, re-initializes and re-calibrates the M-PHY. A
single DME_LINKSTARTUP is sufficient on this platform, and issuing it a
second time would needlessly repeat this sequence on an already
established link.

The "core" clock has a fixed rate set by the clock provider. Pass
UFSHCD_PLTFRM_FIXED_RATE_CLKS to ufshcd_pltfrm_init() so that the UFS
core enables and gates it without an OPP table or freq-table-hz.

During system suspend the firmware removes power from the whole UFS
block, so neither the device nor the link state can be retained. Set
spm_lvl to UFS_PM_LVL_5 (device powered off, link off) so the core does a
full re-initialization on resume.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/Kconfig         |  12 +
 drivers/ufs/host/Makefile        |   1 +
 drivers/ufs/host/ufs-nxp-s32n7.c | 557 +++++++++++++++++++++++++++++++++++++++
 drivers/ufs/host/ufshcd-dwc.h    |  12 +
 drivers/ufs/host/ufshci-dwc.h    |   8 +
 5 files changed, 590 insertions(+)

diff --git a/drivers/ufs/host/Kconfig b/drivers/ufs/host/Kconfig
index ff170c0b6da0..e8ee7dd05f1a 100644
--- a/drivers/ufs/host/Kconfig
+++ b/drivers/ufs/host/Kconfig
@@ -168,3 +168,15 @@ config SCSI_UFS_AMD_VERSAL2
 
 	  Select this if you have UFS controller on AMD Versal Gen 2 SoC.
 	  If unsure, say N.
+
+config SCSI_UFS_S32N7
+	tristate "NXP S32N7 platform driver"
+	depends on SCSI_UFSHCD_PLATFORM && (ARCH_S32 || COMPILE_TEST)
+	help
+	  This selects the S32N7 specific additions on top of the UFSHCD DWC
+	  and UFSHCD platform driver. UFS host on S32N79 needs some vendor
+	  specific configurations like PHY and vendor specific register accesses
+	  before accessing the hardware.
+
+	  Select this if you have UFS controller on an S32N7 based board.
+	  If unsure, say N.
diff --git a/drivers/ufs/host/Makefile b/drivers/ufs/host/Makefile
index 7d8db67eb23c..a2f4a1d0b3ae 100644
--- a/drivers/ufs/host/Makefile
+++ b/drivers/ufs/host/Makefile
@@ -4,6 +4,7 @@ CONTEXT_ANALYSIS := y
 
 obj-$(CONFIG_SCSI_UFS_DWC_TC_PCI) += tc-dwc-g210-pci.o ufshcd-dwc.o tc-dwc-g210.o
 obj-$(CONFIG_SCSI_UFS_DWC_TC_PLATFORM) += tc-dwc-g210-pltfrm.o ufshcd-dwc.o tc-dwc-g210.o
+obj-$(CONFIG_SCSI_UFS_S32N7) += ufs-nxp-s32n7.o ufshcd-dwc.o
 obj-$(CONFIG_SCSI_UFS_CDNS_PLATFORM) += cdns-pltfrm.o
 obj-$(CONFIG_SCSI_UFS_QCOM) += ufs-qcom.o
 obj-$(CONFIG_SCSI_UFS_EXYNOS) += ufs-exynos.o
diff --git a/drivers/ufs/host/ufs-nxp-s32n7.c b/drivers/ufs/host/ufs-nxp-s32n7.c
new file mode 100644
index 000000000000..a1d4b2348e7b
--- /dev/null
+++ b/drivers/ufs/host/ufs-nxp-s32n7.c
@@ -0,0 +1,557 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/property.h>
+#include <linux/string.h>
+
+#include <ufs/ufshcd.h>
+#include <ufs/unipro.h>
+
+#include "ufshcd-pltfrm.h"
+#include "ufshcd-dwc.h"
+#include "ufshci-dwc.h"
+
+/* SCM Register Offsets. */
+#define SCM_ONE_US_TICK			0x2C
+#define SCM_STATUS			0x30
+
+/* SCM_ONE_US_TICK Register. */
+#define SCM_ONE_US_TICK_MASK		GENMASK(8, 0)
+
+/* SCM_STATUS (MPHY_RAM_CONFIG_STATUS in the RM) register fields. */
+#define SCM_STATUS_PHY_RESET_MASK		BIT(0)
+#define SCM_STATUS_SRAM_BYPASS_MASK		BIT(1)
+#define SCM_STATUS_SRAM_EXT_LD_DONE_MASK	BIT(2)
+#define SCM_STATUS_SRAM_INIT_DONE_MASK		BIT(16)
+
+#define SCM_STATUS_PHY_RESET(val)		\
+	FIELD_PREP(SCM_STATUS_PHY_RESET_MASK, val)
+
+#define SCM_STATUS_SRAM_BYPASS(val)		\
+	FIELD_PREP(SCM_STATUS_SRAM_BYPASS_MASK, val)
+
+/* Driver-defined upper bound for the M-PHY SRAM init to complete: 3 s. */
+#define CFG_MPHY_INIT_TIMEOUT_VALUE_US	3000000
+/* Driver-defined poll interval while waiting for SRAM_INIT_DONE: 1 ms. */
+#define CFG_MPHY_INIT_POLL_INTERVAL_US	1000
+
+/* Clock validation limits. */
+#define MAX_VALID_ONE_US_TICK		SCM_ONE_US_TICK_MASK
+
+/* CPort definitions */
+#define CPORT_0				0
+
+/* Driver-defined upper bound for completing a Hibern8 transition: 1 s. */
+#define HBRN8_POLL_TOUT_MS		1000
+
+/* The M-PHY sequences below program exactly two lanes per direction. */
+#define S32N7_NUM_LANES			2
+
+/**
+ * struct s32n7_phy_reg - PHY CR (config-register) write entry
+ * @reg: Register offset/address
+ * @val: Value to write
+ */
+struct s32n7_phy_reg {
+	u32 reg;
+	u32 val;
+};
+
+/**
+ * struct s32n7_soc_data - SoC-specific configuration data
+ * @vops: UFS host controller variant operations
+ * @reset_config: MPHY reset DME attributes (programmed while PHY held in reset)
+ * @reset_config_count: number of entries in @reset_config
+ * @calib_mphy_disabled: CR calibration writes performed while the MPHY is disabled
+ * @calib_mphy_disabled_count: number of entries in @calib_mphy_disabled
+ * @calib_mphy_enabled: CR calibration writes performed while the MPHY is enabled
+ * @calib_mphy_enabled_count: number of entries in @calib_mphy_enabled
+ */
+struct s32n7_soc_data {
+	struct ufs_hba_variant_ops vops;
+	const struct ufshcd_dme_attr_val *reset_config;
+	size_t reset_config_count;
+	const struct s32n7_phy_reg *calib_mphy_disabled;
+	size_t calib_mphy_disabled_count;
+	const struct s32n7_phy_reg *calib_mphy_enabled;
+	size_t calib_mphy_enabled_count;
+};
+
+/**
+ * struct s32n7_ufs - S32N7 UFS host controller data
+ * @reg_scm: SCM register base address
+ * @one_us_tick: ONE_US_TICK/HCLKDIV value derived from the core clock
+ * @soc_data: SoC-specific configuration data
+ */
+struct s32n7_ufs {
+	void __iomem *reg_scm;
+	unsigned long one_us_tick;
+	const struct s32n7_soc_data *soc_data;
+};
+
+/**
+ * ufs_s32n7_phy_write_sequence - Write a sequence of PHY registers
+ * @hba: UFS host controller instance
+ * @cfg: Array of register configurations
+ * @count: Number of entries in the array
+ *
+ * Return: 0 on success, error code on failure
+ */
+static int ufs_s32n7_phy_write_sequence(struct ufs_hba *hba,
+					const struct s32n7_phy_reg *cfg,
+					size_t count)
+{
+	int ret;
+	size_t i;
+
+	for (i = 0; i < count; i++) {
+		ret = ufshcd_dwc_phy_reg_write(hba, cfg[i].reg, cfg[i].val);
+		if (ret) {
+			dev_err(hba->dev,
+				"Failed to write PHY reg 0x%x = 0x%x (step %zu)\n",
+				cfg[i].reg, cfg[i].val, i);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+/**
+ * ufs_s32n7_get_one_us_tick - Derive ONE_US_TICK from the core clock
+ * @hba: UFS host controller instance
+ * @one_us_tick: returned ONE_US_TICK/HCLKDIV value
+ *
+ * The core reference clock is managed by the UFS core (it is listed in the
+ * DT via clock-names as a fixed rate clock and added to hba->clk_list_head).
+ * Read its rate from there to derive ONE_US_TICK/HCLKDIV.
+ *
+ * Return: 0 on success, -EINVAL if the clock is missing or its rate is out of
+ * range.
+ */
+static int ufs_s32n7_get_one_us_tick(struct ufs_hba *hba,
+				     unsigned long *one_us_tick)
+{
+	struct device *dev = hba->dev;
+	struct ufs_clk_info *clki;
+	unsigned long clk_rate = 0;
+	unsigned long tick;
+
+	list_for_each_entry(clki, &hba->clk_list_head, list) {
+		if (!IS_ERR_OR_NULL(clki->clk) &&
+		    !strcmp(clki->name, "core")) {
+			clk_rate = clk_get_rate(clki->clk);
+			break;
+		}
+	}
+
+	if (!clk_rate)
+		return dev_err_probe(dev, -EINVAL,
+				     "Failed to get valid clock rate.\n");
+
+	tick = clk_rate / USEC_PER_SEC;
+	if (tick == 0 || tick > MAX_VALID_ONE_US_TICK)
+		return dev_err_probe(dev, -EINVAL,
+				     "Invalid one_us_tick value: %lu (clk_rate: %lu Hz).\n",
+				     tick, clk_rate);
+
+	dev_dbg(dev, "Core clock rate: %lu Hz, one_us_tick = %lu.\n",
+		clk_rate, tick);
+
+	*one_us_tick = tick;
+
+	return 0;
+}
+
+/*
+ * Configure the micro-second tick rate generator based on the core clock
+ * rate validated in ufs_s32n7_init().
+ */
+static void ufs_s32n7_configure_clocks(struct ufs_hba *hba)
+{
+	struct s32n7_ufs *ufs = ufshcd_get_variant(hba);
+
+	writel(ufs->one_us_tick, ufs->reg_scm + SCM_ONE_US_TICK);
+	ufshcd_dwc_program_clk_div(hba, ufs->one_us_tick);
+}
+
+static int ufs_s32n7_hce_enable_notify(struct ufs_hba *hba,
+				       enum ufs_notify_change_status status)
+{
+	u32 reg;
+
+	if (status != POST_CHANGE)
+		return 0;
+
+	/*
+	 * Clear the DWC low-power gating (BUSTHRTL) so a doorbell write can
+	 * wake the link out of hibernate. LP_PGE (generic low-power) and
+	 * LP_AH8_PGE (Auto-Hibern8) both reset to 1.
+	 * Clock gating is not supported either, so also clear CGE (resets
+	 * to 1) to stop the core from generating ufs_idle_ind.
+	 */
+	reg = ufshcd_readl(hba, DWC_UFS_REG_BUSTHRTL);
+	reg &= ~(DWC_UFS_BUSTHRTL_CGE | DWC_UFS_BUSTHRTL_LP_PGE |
+		 DWC_UFS_BUSTHRTL_LP_AH8_PGE);
+	ufshcd_writel(hba, reg, DWC_UFS_REG_BUSTHRTL);
+
+	return 0;
+}
+
+static int ufs_s32n7_phy_initial_calib(struct ufs_hba *hba)
+{
+	struct s32n7_ufs *ufs = ufshcd_get_variant(hba);
+	int ret;
+
+	/* Calibrations that must run while the MPHY is disabled. */
+	ret = ufs_s32n7_phy_write_sequence(hba, ufs->soc_data->calib_mphy_disabled,
+					   ufs->soc_data->calib_mphy_disabled_count);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYCFGUPDT, 0), 0x1);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYDISABLE, 0), 0x0);
+	if (ret)
+		return ret;
+
+	/* Calibrations that must run while the MPHY is enabled. */
+	ret = ufs_s32n7_phy_write_sequence(hba, ufs->soc_data->calib_mphy_enabled,
+					   ufs->soc_data->calib_mphy_enabled_count);
+	if (ret)
+		return ret;
+
+	return ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYCFGUPDT, 0), 0x1);
+}
+
+static int ufs_s32n7_link_startup_pre_change(struct ufs_hba *hba)
+{
+	struct s32n7_ufs *ufs = ufshcd_get_variant(hba);
+	struct device *dev = hba->dev;
+	int ret;
+	u32 reg;
+
+	ufs_s32n7_configure_clocks(hba);
+
+	/*
+	 * Each MPHY start-up sequence must begin with the PHY held in reset.
+	 * The PHY may still be running here (host reset / error recovery), so
+	 * first restore the register to its reset value (PHY_RESET = 1) before
+	 * changing the SRAM configuration. No delay or readback is required
+	 * between the two writes.
+	 */
+	writel(SCM_STATUS_PHY_RESET(1), ufs->reg_scm + SCM_STATUS);
+
+	/*
+	 * The M-PHY firmware runs from the internal ROM:
+	 *  SCM_STATUS.SRAM_BYPASS = 1
+	 *  SCM_STATUS.SRAM_EXT_LD_DONE = 0
+	 */
+	writel(SCM_STATUS_PHY_RESET(1) | SCM_STATUS_SRAM_BYPASS(1),
+	       ufs->reg_scm + SCM_STATUS);
+
+	/* MPHY reset configuration: vendor attributes set while PHY in reset. */
+	ret = ufshcd_dwc_dme_set_attrs(hba, ufs->soc_data->reset_config,
+				       ufs->soc_data->reset_config_count);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYCFGUPDT, 0), 0x1);
+	if (ret)
+		return ret;
+
+	/* Release PHY_RESET. */
+	writel(readl(ufs->reg_scm + SCM_STATUS) & ~SCM_STATUS_PHY_RESET_MASK,
+	       ufs->reg_scm + SCM_STATUS);
+
+	/* Wait until SRAM_INIT_DONE = 1. */
+	ret = readl_poll_timeout(ufs->reg_scm + SCM_STATUS, reg,
+				 reg & SCM_STATUS_SRAM_INIT_DONE_MASK,
+				 CFG_MPHY_INIT_POLL_INTERVAL_US,
+				 CFG_MPHY_INIT_TIMEOUT_VALUE_US);
+	if (ret) {
+		dev_err(dev, "UFS MPHY init not done!\n");
+		return ret;
+	}
+
+	/* Start of initial calibration */
+	ret = ufs_s32n7_phy_initial_calib(hba);
+	if (ret) {
+		dev_err(dev, "UFS MPHY initial calibration failed!\n");
+		return ret;
+	}
+
+	/* Network layer: set Local DeviceID. */
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(N_DEVICEID, 0), 0x0);
+	if (ret)
+		return ret;
+
+	/* End of Gear1 settings */
+
+	return ufshcd_dme_check_tx_hibern8(hba, hba->lanes_per_direction,
+					   HBRN8_POLL_TOUT_MS);
+}
+
+static int ufs_s32n7_link_startup_post_change(struct ufs_hba *hba)
+{
+	static const struct ufshcd_dme_attr_val cport_setup[] = {
+		{ UIC_ARG_MIB_SEL(T_CONNECTIONSTATE, CPORT_0),
+				CPORT_IDLE, DME_LOCAL },
+		{ UIC_ARG_MIB_SEL(T_CPORTFLAGS, CPORT_0),
+				CPORT_DEF_FLAGS, DME_LOCAL },
+		{ UIC_ARG_MIB_SEL(T_CONNECTIONSTATE, CPORT_0),
+				CPORT_CONNECTED, DME_LOCAL },
+	};
+	u32 data = 0;
+	int ret;
+
+	/* Set Connection State to IDLE (it allows CPort Attributes to be set). */
+	ret = ufshcd_dwc_dme_set_attrs(hba, cport_setup, ARRAY_SIZE(cport_setup));
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(T_CONNECTIONSTATE, CPORT_0), &data);
+	if (ret)
+		return ret;
+
+	if (data != CPORT_CONNECTED) {
+		dev_err(hba->dev, "CPort 0 not connected (state %u)\n", data);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int ufs_s32n7_link_startup_notify(struct ufs_hba *hba,
+					 enum ufs_notify_change_status status)
+{
+	int err;
+
+	if (status == PRE_CHANGE)
+		return ufs_s32n7_link_startup_pre_change(hba);
+
+	/* POST_CHANGE */
+	err = ufshcd_dwc_link_is_up(hba);
+	if (err) {
+		dev_err(hba->dev, "Link is not up.\n");
+		return err;
+	}
+
+	return ufs_s32n7_link_startup_post_change(hba);
+}
+
+static int ufs_s32n7_pwr_change_pre_change(struct ufs_hba *hba,
+					   const struct ufs_pa_layer_attr *pwr)
+{
+	u32 rate;
+	int ret;
+
+	/* Rate change only applies to the HS power modes. */
+	if (!ufshcd_is_hs_mode(pwr))
+		return 0;
+
+	/*
+	 * Select the M-PHY rate (rate series) that matches the mode the core
+	 * has negotiated with the device.
+	 */
+	rate = (pwr->hs_rate == PA_HS_MODE_B) ? CB_RATE_B : CB_RATE_A;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(CBRATESEL, 0), rate);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VS_MPHYCFGUPDT, 0), 0x1);
+	if (ret)
+		return ret;
+
+	/* Apply the RX rate-select override now that the target rate is set. */
+	return ufshcd_dwc_phy_rx_ratesel(hba, S32N7_NUM_LANES);
+}
+
+static int ufs_s32n7_pwr_change_notify(struct ufs_hba *hba,
+				       enum ufs_notify_change_status status,
+				       struct ufs_pa_layer_attr *pwr)
+{
+	int err = 0;
+
+	if (status == PRE_CHANGE) {
+		err = ufs_s32n7_pwr_change_pre_change(hba, pwr);
+		if (err)
+			dev_err(hba->dev, "Power mode pre-change failed (%d).\n",
+				err);
+	}
+
+	return err;
+}
+
+static int ufs_s32n7_init(struct ufs_hba *hba)
+{
+	struct device *dev = hba->dev;
+	struct platform_device *pdev = to_platform_device(dev);
+	struct s32n7_ufs *ufs;
+	int ret;
+
+	ufs = devm_kzalloc(dev, sizeof(*ufs), GFP_KERNEL);
+	if (!ufs)
+		return -ENOMEM;
+
+	ufs->soc_data = container_of_const(hba->vops, struct s32n7_soc_data, vops);
+
+	if (hba->lanes_per_direction != S32N7_NUM_LANES)
+		return dev_err_probe(dev, -EINVAL,
+				     "unsupported lanes-per-direction %u (expected %u)\n",
+				     hba->lanes_per_direction, S32N7_NUM_LANES);
+
+	hba->quirks |= UFSHCD_QUIRK_PERFORM_LINK_STARTUP_ONCE;
+	hba->spm_lvl = UFS_PM_LVL_5;
+
+	ufs->reg_scm = devm_platform_ioremap_resource_byname(pdev, "scm");
+	if (IS_ERR(ufs->reg_scm))
+		return dev_err_probe(dev, PTR_ERR(ufs->reg_scm),
+				     "ioremap failed for SCM registers.\n");
+
+	ret = ufs_s32n7_get_one_us_tick(hba, &ufs->one_us_tick);
+	if (ret)
+		return ret;
+
+	ufshcd_set_variant(hba, ufs);
+
+	return 0;
+}
+
+/*
+ * MPHY reset configuration: vendor DME attributes programmed while the PHY is
+ * held in reset. Programs the reference-clock, RX squelch, RX Rhold and
+ * CR-parallel control attributes.
+ */
+static const struct ufshcd_dme_attr_val s32n79_reset_config[] = {
+	/*
+	 * Disable reference clock gating support and override the UniPro and
+	 * application reference clock enable inputs to 0.
+	 */
+	{ UIC_ARG_MIB_SEL(CBREFCLKCTRL2, 0),
+		CBREFREFCLK_GATE_OVR_EN | CBREFCLK_EN_UNIPRO_OVR_EN |
+		CBREFCLK_EN_APP_OVR_EN, DME_LOCAL },
+	/* RX squelch control. */
+	{ UIC_ARG_MIB_SEL(RXSQCONTROL, SELIND_LN0_RX), 0x1, DME_LOCAL },
+	{ UIC_ARG_MIB_SEL(RXSQCONTROL, SELIND_LN1_RX), 0x1, DME_LOCAL },
+	/* RX Rhold control option. */
+	{ UIC_ARG_MIB_SEL(RXRHOLDCTRLOPT, SELIND_LN0_RX), 0x2, DME_LOCAL },
+	{ UIC_ARG_MIB_SEL(RXRHOLDCTRLOPT, SELIND_LN1_RX), 0x2, DME_LOCAL },
+	/* CR parallel selection. */
+	{ UIC_ARG_MIB_SEL(CBCRCTRL, 0), 0x1, DME_LOCAL },
+};
+
+/* Calibrations that must run while the MPHY is disabled. */
+static const struct s32n7_phy_reg s32n79_calib_mphy_disabled[] = {
+	/* Bypass RX AFE calibration. */
+	{ FAST_FLAGS(0), MPHY_FAST_RX_AFE_CAL },
+	{ FAST_FLAGS(1), MPHY_FAST_RX_AFE_CAL },
+};
+
+/* Calibrations that must run while the MPHY is enabled. */
+static const struct s32n7_phy_reg s32n79_calib_mphy_enabled[] = {
+	/* Write ATT offset compensation code to internal DAC. */
+	{ RX_DAC_CTRL_OVRD(0), 0x1 },
+	{ RX_DAC_CTRL_OVRD(1), 0x1 },
+	{ RX_DAC_CTRL(0), 0x8E },
+	{ RX_DAC_CTRL(1), 0x91 },
+	{ RX_DAC_CTRL_SEL(0), 0x1 },
+	{ RX_DAC_CTRL_SEL(1), 0x1 },
+	{ RX_DAC_CTRL_EN(0), 0x1 },
+	{ RX_DAC_CTRL_EN(1), 0x1 },
+	{ RX_DAC_CTRL_OVRD(0), 0x0 },
+	{ RX_DAC_CTRL_OVRD(1), 0x0 },
+	/* Write CTLE offset compensation code to internal DAC. */
+	{ RX_DAC_CTRL_OVRD(0), 0x1 },
+	{ RX_DAC_CTRL_OVRD(1), 0x1 },
+	{ RX_DAC_CTRL(0), 0x71 },
+	{ RX_DAC_CTRL(1), 0x7F },
+	{ RX_DAC_CTRL_SEL(0), 0x2 },
+	{ RX_DAC_CTRL_SEL(1), 0x2 },
+	{ RX_DAC_CTRL_EN(0), 0x1 },
+	{ RX_DAC_CTRL_EN(1), 0x1 },
+	{ RX_DAC_CTRL_OVRD(0), 0x0 },
+	{ RX_DAC_CTRL_OVRD(1), 0x0 },
+	/* FW Calibration configuration. */
+	{ FW_CALIB_CCFG(0), MPHY_FW_CALIB_CFG_VAL },
+	{ FW_CALIB_CCFG(1), MPHY_FW_CALIB_CFG_VAL },
+};
+
+static const struct s32n7_soc_data s32n79_soc_data = {
+	.vops = {
+		.name = "s32n79",
+		.init = ufs_s32n7_init,
+		.link_startup_notify = ufs_s32n7_link_startup_notify,
+		.hce_enable_notify = ufs_s32n7_hce_enable_notify,
+		.pwr_change_notify = ufs_s32n7_pwr_change_notify,
+	},
+	.reset_config = s32n79_reset_config,
+	.reset_config_count = ARRAY_SIZE(s32n79_reset_config),
+	.calib_mphy_disabled = s32n79_calib_mphy_disabled,
+	.calib_mphy_disabled_count = ARRAY_SIZE(s32n79_calib_mphy_disabled),
+	.calib_mphy_enabled = s32n79_calib_mphy_enabled,
+	.calib_mphy_enabled_count = ARRAY_SIZE(s32n79_calib_mphy_enabled),
+};
+
+static const struct of_device_id ufs_s32n7_match[] = {
+	{
+		.compatible = "nxp,s32n79-ufshc",
+		.data = &s32n79_soc_data,
+	},
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, ufs_s32n7_match);
+
+static int ufs_s32n7_probe(struct platform_device *pdev)
+{
+	const struct s32n7_soc_data *soc_data;
+
+	soc_data = device_get_match_data(&pdev->dev);
+	if (!soc_data)
+		return -ENODEV;
+
+	return ufshcd_pltfrm_init(pdev, &soc_data->vops,
+				  UFSHCD_PLTFRM_FIXED_RATE_CLKS);
+}
+
+static const struct dev_pm_ops ufs_s32n7_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(ufshcd_system_suspend, ufshcd_system_resume)
+	RUNTIME_PM_OPS(ufshcd_runtime_suspend, ufshcd_runtime_resume, NULL)
+	.prepare	= pm_sleep_ptr(ufshcd_suspend_prepare),
+	.complete	= pm_sleep_ptr(ufshcd_resume_complete),
+};
+
+static struct platform_driver ufs_s32n7_driver = {
+	.probe = ufs_s32n7_probe,
+	.remove = ufshcd_pltfrm_remove,
+	.driver	= {
+		.name	= "ufs-s32n7",
+		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
+		.of_match_table	= ufs_s32n7_match,
+	},
+};
+
+module_platform_driver(ufs_s32n7_driver);
+
+MODULE_AUTHOR("Larisa Grigore <larisa.grigore@oss.nxp.com>");
+MODULE_DESCRIPTION("NXP S32N7 UFS Host Controller platform driver");
+MODULE_LICENSE("Dual BSD/GPL");
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 47783625d283..77c0bd76bad1 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -13,6 +13,8 @@
 #include <ufs/ufshcd.h>
 
 /* RMMI Attributes */
+#define RXSQCONTROL		0x8009
+#define RXRHOLDCTRLOPT		0x8013
 #define CBC10DIRECTCONF2	0x810E
 #define CBRATESEL		0x8114
 #define CBCREGADDRLSB		0x8116
@@ -26,8 +28,18 @@
 #define CBREFCLKCTRL2		0x8132
 
 #define CBREFREFCLK_GATE_OVR_EN		BIT(7)
+#define CBREFCLK_EN_UNIPRO_OVR_EN	BIT(3)
+#define CBREFCLK_EN_APP_OVR_EN		BIT(1)
+
+/* CBRATESEL: 0 - rate A, 1 - rate B. */
+#define CB_RATE_A		0x0
+#define CB_RATE_B		0x1
 
 /* M-PHY registers */
+#define RX_DAC_CTRL(n)		(0x10AF + ((n) * 0x100))
+#define RX_DAC_CTRL_OVRD(n)	(0x10B0 + ((n) * 0x100))
+#define RX_DAC_CTRL_SEL(n)	(0x10B1 + ((n) * 0x100))
+#define RX_DAC_CTRL_EN(n)	(0x10B8 + ((n) * 0x100))
 #define RX_OVRD_IN_1(n)		(0x3006 + ((n) * 0x100))
 #define RX_PCS_OUT(n)		(0x300F + ((n) * 0x100))
 #define FAST_FLAGS(n)		(0x401C + ((n) * 0x100))
diff --git a/drivers/ufs/host/ufshci-dwc.h b/drivers/ufs/host/ufshci-dwc.h
index 6c290e272106..a62fa56355e9 100644
--- a/drivers/ufs/host/ufshci-dwc.h
+++ b/drivers/ufs/host/ufshci-dwc.h
@@ -12,9 +12,17 @@
 
 /* DWC HC UFSHCI specific Registers */
 enum dwc_specific_registers {
+	DWC_UFS_REG_BUSTHRTL	= 0xC0,
 	DWC_UFS_REG_HCLKDIV	= 0xFC,
 };
 
+/* Clock Gating Enable: core generates the ufs_idle_ind signal. */
+#define DWC_UFS_BUSTHRTL_CGE		BIT(12)
+/* Low-Power Power Gating Enable. */
+#define DWC_UFS_BUSTHRTL_LP_PGE		BIT(16)
+/* Low Power - AH8 Power Gating Enable. */
+#define DWC_UFS_BUSTHRTL_LP_AH8_PGE	BIT(17)
+
 /* Clock Divider Values: Hex equivalent of frequency in MHz */
 enum clk_div_values {
 	DWC_UFS_REG_HCLKDIV_DIV_62_5	= 0x3e,

-- 
2.43.0

