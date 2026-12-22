Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939300;
	b=LS1j16xjTVkQXEVwYxzTOMDicT5EHV6dctV6Bw1x6cA6IXNPicwL9Lh+IusxlMzTN2Q4
	 jXqVi7KZiBJT3zxgAorRjBltvfg7rsT4/WwXRPWyGHw2r3hKmodMgwtjqt4UWE7RxwvIV
	 trTNawR9Z7euzVbX+qkTmfqD2Quu74nDhSb/Ehd/K8emY9mQyJvSAcyjruK3gvbhD1VKK
	 0z/YW0E1PQMOrRSsbnRewol5vFPQYdYndgNtJeafI/ri/DUmVJ57qvq4Y/LY5YKEmv66C
	 xY0ZL8LGkCGlq3S/YfKG3tWbYSV2sJabWHjeai7ufrZMfjqUxmUagmspyr9Kildpegw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939300;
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
	bh=lNUMfvpMO9lZOCSJjWnWnNV8zJ5CKnYKtrRNZ4KZ8D8=;
	b=H2Lykff9sXdP7djp7gwm8293BdrapOLVkNYWc/yzl/kgpjMbmIJP7PrfSD0mkjogx3i8
	 ZTQcQ0NOZhnQHiS9MVXAYXMOyO+vZftHSJSeiffMThK6bhGkHlaVal/MOi0z+4/S+ONBj
	 y9bcU2pcANf4K3N1xwiGSB2yb4EbGopyxtnF5KQrOh/IkIFK6hDBfvx6PnhunK1FYjmMR
	 YUfFUL9t9YfPW7B6QIj4K2tVnNDD+bzGgL2q5Qzhxv5/CoUXPMvqgG4dnLVrD4+GK84ah
	 QioITMwmRmDjmWDg658EKgtqiu8aoj2evC7UqjSfKLsTIRte/6kwLdkypvaCTkBiSUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LEOUtcp7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.13
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013013.outbound.protection.outlook.com [52.101.72.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E414606A68C;
	Tue, 22 Dec 2026 11:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E414606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LEOUtcp7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P46Biu2YUv2BlZlLG+lN4qOG1iWrYdYlzLPqACJ0tmrmpMPdPBFBd4+bzTR2mwcbMvQ6VOcrMSVEpwuZ02Zvlxc+yPv7a6eme4XuxBz7ByEBglZ3xHEEqPgoZ4AW+3u1UdeZbcuwCMm80ihJB2yqAk2V8cLGlQMT2ZupeIWzaeEeIi1Xo0N0J9OnBHWRvfOLw1rZcILVOf8GfHYBbTKIcGRzIoonFg5bfvQcI85Kf0+dZT7gP+bdBldsJAoTMIGz6roa3OsAAqzn7EHPAiT7BT8+7aeLQ1wvLtwfbgybplQzAALWxgI5SK6d5wGtYcd4jEur5nJpjgIGO5JitZS0fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lNUMfvpMO9lZOCSJjWnWnNV8zJ5CKnYKtrRNZ4KZ8D8=;
 b=Xb1msB2kfgWI3oOpLl4UtSVVhjf43Bl6iCfj3bX6T8wGx5FpZsiEAFbrhJ1XqSqIjBVRrWysd6Ktfj1p2Ek81pscX/RbYDFfV1mytprqrGA4W6Vh3+1HnmhuDWky4LqZkox9Hn/U64mfsFl60Fb48wIlsq7SThRiS8FvFYJDqQxfBc9sWJeVubHdztiD9zlBcnI8PJXGv0emVcZnSDqlN2El7Kit0zaPKX+u1dAzsSmRzuHer2rtjUWHb8IN7gpHoVwoVzIToh5yEyDOuDozNaeBHGCKhHcLjRngRnYrJxFhkIbqGmAQ+HZHGtwK0A9LzggH/lkarFpifL/2jbSaDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lNUMfvpMO9lZOCSJjWnWnNV8zJ5CKnYKtrRNZ4KZ8D8=;
 b=LEOUtcp7fmUN+RQ4IFQ+ZzqY/U8RtF7TjnbOjOsHpqAhs/hYtmxuq5iPEVfxv7DdoipVN4SQH1IgfXI61ssvjV0tup3c5wtGUVL5Oxo4ry2ibNLFYAz5+jZ9NDa34YQcXWo30Bc+mpmXlEFAgrgFdlsVAIwQucTMaAkQSDwJe5+1FZzGHoNKnQNNC8H3v848NE1X5sKe38A4tFaU1vNn43mhxsPrJqA/XX88gIjJfR7Bocdn63uoydDxTrRgBe0AnmRM8VygR0K1b1zih0HPwzbt/34NVxTpzOF8Ti96iI3JW41pE+muVs5MFN6Txego/fKocLvtAJNGjaKGxVsrzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by GVXPR04MB10756.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:34:53 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:34:53 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:54 +0100
Subject: [PATCH v14 04/15] ufs: unipro: Add TX/RX FSM state attributes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-4-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939275; l=5955;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=I5xlIiT7Sa5wKMqKovRNEhMGOsP3SF9omJtlqfmP8HE=;
 b=g2geU1LWky8uwSN6vXu5e0DindVrBNwLIgfrsIfr+x90G+QgDO5izcYI1pXTN7PBKm5IMTnB6
 ybNaDlAg8j/ABToXoUKCv1ogpdGqJUEQRWD8BARLNgZwq3uI6uPrPPA
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P190CA0042.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d1::19) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|GVXPR04MB10756:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7abb07a3-feb5-4efe-893f-422370b3d820
request-id: 8112017a-ed19-41d7-a9be-08df601f98e1
X-MS-Office365-Filtering-Correlation-Id: 8112017a-ed19-41d7-a9be-08df601f98e1
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|19092799006|366016|23010399003|18002099003|22082099003|921020|261028144727099003|10067099003|261021121427099003|260925021311599003|260925021911599003|260925022911599003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|261022075727099003|261102123227099003|261026140227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
 A3RgTmab+luxVhtsmxr7D3VsdBBkiwd0wxLV1kOU/y87VlDKYe/cMtTyQ1wun/teo2+XbjwBm6/WKZzKRMH+z0bYs4283PvzF20Ub+yN1s0LLqWrx9qznilIda3dpDfAKSUYC4gj7dgX76MeP4WlUTUPkikkWkgC7S75WGtpox4t7SXR9cREPmgDU7nCo03+lTyLFplOWSM8y6wnawpfX2f1xNTOqv1z7rCpVitmAU+x3WamYFlghOjj8hFFD0OFzwbwW6w9EhTAOUNoV7ygQMGwsUMtQltl/sVPtiy3RStFODLqBuYRnjUamvPR0atvNv6YFlFOWFbvSP3XKMbfVunh1m6R+MQflwu06yq823HpwuP5LEH2folLXfCZUFunRLotl1XQv3yPZya1qT7CVaPNxPQPiubugEli0WmEFTGZxdo3DqqOGQKGwtfilOh2BXgesSAtdnUfXa7iBjf197XM6Mmpao85rVuiEs51dT2ZHezuuM1SA0rLuxn3M/3NIcQC5y4kI/z09lu2xQ+PPtdvTxf+Tt+kiXIa4y6OiXYUlk6ek9by7k1ZuZUzs14EJrgUXcjG498nUf8nVfCYhnco1ZNA3+tUL9T2ExZg3eLreGkDbkRZiwUQiF8WiNfrXQETDr+1DHwCSqx5+fRgflH7E858CO4mNhBw6IaJzGFAcuAPtLdLlclz0xTooWDwRNwsfysnTcg0sjx7zF8oiw==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(19092799006)(366016)(23010399003)(18002099003)(22082099003)(921020)(261028144727099003)(10067099003)(261021121427099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026140227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?RG9QcGQ1MGRNQ1hKSzZWNGppdkUvVFNleW1iZnpHMDNXVjZSaytvY1R6UkQ4?=
 =?utf-8?B?STViT3ZDVlZmb211azNjZEJBVnBsQ1JUQU1xamYyUUF6RFl0WW9aUktYNnlU?=
 =?utf-8?B?MnFXN2JxSzBUc0V3NlJXNm1QMkRCOTlKMnVoMWFJQXJrRjNKbE05TjkxYkZK?=
 =?utf-8?B?NHNtT3U0NFMxcFRSZnhKdEF1STI5QTRLaFJSeC9BSXRmU0xOeDZ5cm9wQ1Vn?=
 =?utf-8?B?Wk81WWRjbFlNNnAzYnFlL3kxV3RvY1VYRXNoOTFRNW1nMEF5UUZSdmt3dndl?=
 =?utf-8?B?cURNUHZ4Ti9QUFlTcmxyN0xURGhJMHlRVHRFckkydVZVVS9HMVFveTUxNElG?=
 =?utf-8?B?YlBtMU1CSHd6Q3llb2QrR3lGWElaM1o0UHUzYy9nWFhTVVd5UEQ5MHV3NmQ5?=
 =?utf-8?B?czdzczZGVDhjOEFHbTBSZVVlcmJlaEpzMkJmbFgvOGVML1pPYklucXVFZ2Nh?=
 =?utf-8?B?NlNWRnhQSmVQbFk4Z1NuanBWZXJDTjhKMDZtMFJIRnhQV2hSa3QwOXdDdFNi?=
 =?utf-8?B?ZXp3SWRqOE1MRmhKblhCdkxpenMrL2gweEczNTdzd3MvU2ZqU1pDSFpCNGRX?=
 =?utf-8?B?WVJWUU96TW95ODJPd1BXcFBWbHBxNmMxaW1WbmpLVXl0MUJZN3lHUGlxdnRn?=
 =?utf-8?B?Rkw1Y2FTaUtUWlZJZTdTOERwOW5YZncyVVh6R1dJNG5rV2Fybllvd0R4L3VM?=
 =?utf-8?B?MGhQVnFDdTFJNVlLaURiN2NJN3ZsR2EyNzJkVTVaRWZ2MS9aZWlqWCtEd0Q1?=
 =?utf-8?B?OTlUaU9Ja3lvalpGakhNTGY1Y2l6UCtEUGIzZ2l1aHBORnVZR2xmRTBVQjFY?=
 =?utf-8?B?ZW40eTh3c3QwSmxzaEVoeFkvbS9JQUN3U01vSjYvYVZjYlEyamhqUUNKTFIy?=
 =?utf-8?B?bGFGY0Zyd0lITXE5ZlkxbEwwaTZVK2xPL0dZYVh4MENRY2FaTUxKQ1NFRXh6?=
 =?utf-8?B?QTMzMUxRU0JlVGJVU0ZrS3ZhZDFraEdHU3NKQjhUV0NWYU0vQU9JQ043MDVK?=
 =?utf-8?B?bmFiekYrNGY2ZThIUVNDZitSek9ZQjlFY0xxUG5kYS8rS3RTR1czNGNuZFpK?=
 =?utf-8?B?Q0FzM3NZM3VPZHdzZ29CbFhSQ1JodGZvL0FYTWJSZUNjOVMzWFQ1K1U5aDFB?=
 =?utf-8?B?K0tIK1ZxQS9ySldTalpPeWxHQ0lXWlFHK1FnMFFtNkZhSU11RWQ5Y3RDRU5y?=
 =?utf-8?B?akx1aVUwbDNHczRhdWZEZngyUU96S2NiSDBZUFYyRks4SklXRk94cnZOK21E?=
 =?utf-8?B?b2RVSVErWGI3TU1ueWVQMnpQL0JHVlNiN1phYWdTUnJRUVR5ZUtWTDhOOEFn?=
 =?utf-8?B?TnlWdHZqZFhrbWpDdDJBOXd4WWJEL3Iwd0F3LzF2S2p0MGJKZHJ0a0JyN0c4?=
 =?utf-8?B?Si9ndXBXZXRTS1daSXlLUFVjMFpjWXlQeFpudWVmRHZ6NU5reGNGUllTZXlU?=
 =?utf-8?B?Ukg0M3lIOTloSG9yZklFMlVqTU5wdXJocENUeE9FaG9iajgxZHpIdk5iRXdN?=
 =?utf-8?B?SUxuZzFPV3dhRUFvcEZoTXZyNUhwV3YrajY1Sm1HSWo0anorQkZYekloMmk5?=
 =?utf-8?B?UUVmazJlVlZMVmN3SWFRQWs3SWwyUmNOcncrWUJZMHFWMWlrZHllMWtjTlVZ?=
 =?utf-8?B?b0J2N2pqVEljN2xkM0tKaDF1OERaSHU5amxUNTArUUhmdURWbFhZb0dJb24r?=
 =?utf-8?B?UmNxbnBzaXdJUy9NZHUwd1FrNzhnV0pJd1RGdmIyNzM1TTA3VnRWcWNTMjl2?=
 =?utf-8?B?TTE5ZG5JU1ZXTDRrTUxEanY1azdpQmFTWWcvN01wcWlDOHRnbis1ZTRWQzdB?=
 =?utf-8?B?TFVBTzViME10Y0hQYlk0cW50UExPV3B2NWhmQWdBSXFKc2JGWHlvZzZ3Skpy?=
 =?utf-8?B?bWpJcWxoOEdnOUpLcWU0eEJpQnZRaGZQYXZUZU5rNG1idDdLQmJSTzY5WWJI?=
 =?utf-8?B?aitVVklCQ0JmWWloeVl0NzdOYlVzUWl4bzZPUzBLQkRITXdCNU9KYWw3Nllo?=
 =?utf-8?B?NXNuQ1c1cHYxNHBEZkFmaWhmdE5JdTNKY3cvb1o2Zm0xQWQ3ZFBMV2pBcTdK?=
 =?utf-8?B?T1ZMSVhIMks5TU5lM05TR2EzcXlmZUJtN2E2V3RwMnhVQkNNbzRjcDhtTkJu?=
 =?utf-8?B?eUxBdFc1Q1NtQ0UyMzVNbXJSbGFCUmh1NmZacnBEY3IvdG9mcVM0OEptOWVQ?=
 =?utf-8?B?MWZGRWtBbW10VFI5R3ZlekVZR3ArZmRUc1JLMXlvT2pHaWpkaUJzUUxybmdY?=
 =?utf-8?B?eDk4QVJFcWw3d214TDFGM3FiOXRvU1Q4Z1g3Tzk5ZUVJVUt1dzVHY3hVWlRo?=
 =?utf-8?B?WEh0L2tpaXkvbWVtS2Q4bTk1MjJRcS9JN3BiT0ZmU3ZwTGJ6Q2FGUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8112017a-ed19-41d7-a9be-08df601f98e1
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:34:53.6111
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /huy65PnFcFudcsluPPuc9mSkvulU+NcUIto/0TkUMynUL6Lgtk4E40FCD3+uat0FhwQAj3Wf/JnBuy12fKsuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10756

Add TX_FSM_STATE and RX_FSM_STATE to include/ufs/unipro.h, as these are
UniPro M-PHY attribute definitions rather than host controller specific
ones.

Remove the duplicated local definitions from the HiSilicon, Qualcomm and
DesignWare UFS headers, and update the HiSilicon, Qualcomm and AMD Versal2
users accordingly.

This also prepares for using these definitions in a subsequent commit.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
 drivers/ufs/host/ufs-amd-versal2.c | 4 ++--
 drivers/ufs/host/ufs-hisi.c        | 8 ++++----
 drivers/ufs/host/ufs-hisi.h        | 5 -----
 drivers/ufs/host/ufs-qcom.c        | 4 ++--
 drivers/ufs/host/ufs-qcom.h        | 1 -
 drivers/ufs/host/ufshcd-dwc.h      | 4 ----
 include/ufs/unipro.h               | 2 ++
 7 files changed, 10 insertions(+), 18 deletions(-)

diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index 3469e49df133..45403c2a9b05 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -112,7 +112,7 @@ static int ufs_versal2_enable_phy(struct ufs_hba *hba)
 		u32 time_left, mibsel;
 
 		time_left = TIMEOUT_MICROSEC;
-		mibsel = UIC_ARG_MIB_SEL(MTX_FSM_STATE, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(offset));
+		mibsel = UIC_ARG_MIB_SEL(TX_FSM_STATE, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(offset));
 		do {
 			ret = ufshcd_dme_get(hba, mibsel, &reg);
 			if (ret)
@@ -132,7 +132,7 @@ static int ufs_versal2_enable_phy(struct ufs_hba *hba)
 		}
 
 		time_left = TIMEOUT_MICROSEC;
-		mibsel = UIC_ARG_MIB_SEL(MRX_FSM_STATE, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(offset));
+		mibsel = UIC_ARG_MIB_SEL(RX_FSM_STATE, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(offset));
 		do {
 			ret = ufshcd_dme_get(hba, mibsel, &reg);
 			if (ret)
diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index d3fd340f2dd1..3e3d44ee0c14 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -30,10 +30,10 @@ static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
 	unsigned long timeout = jiffies + msecs_to_jiffies(HBRN8_POLL_TOUT_MS);
 
 	do {
-		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 0),
+		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(TX_FSM_STATE, 0),
 				      &tx_fsm_val_0);
 		err |= ufshcd_dme_get(hba,
-		    UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 1), &tx_fsm_val_1);
+		    UIC_ARG_MIB_SEL(TX_FSM_STATE, 1), &tx_fsm_val_1);
 		if (err || (tx_fsm_val_0 == UFS_TX_STATE_HIBERN8 &&
 			tx_fsm_val_1 == UFS_TX_STATE_HIBERN8))
 			break;
@@ -47,10 +47,10 @@ static int ufs_hisi_check_hibern8(struct ufs_hba *hba)
 	 * check the state again.
 	 */
 	if (time_after(jiffies, timeout)) {
-		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 0),
+		err = ufshcd_dme_get(hba, UIC_ARG_MIB_SEL(TX_FSM_STATE, 0),
 				     &tx_fsm_val_0);
 		err |= ufshcd_dme_get(hba,
-		 UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE, 1), &tx_fsm_val_1);
+		 UIC_ARG_MIB_SEL(TX_FSM_STATE, 1), &tx_fsm_val_1);
 	}
 
 	if (err) {
diff --git a/drivers/ufs/host/ufs-hisi.h b/drivers/ufs/host/ufs-hisi.h
index 6af6a268458d..08dccfbec404 100644
--- a/drivers/ufs/host/ufs-hisi.h
+++ b/drivers/ufs/host/ufs-hisi.h
@@ -39,11 +39,6 @@
 #define MASK_UFS_DEVICE_RESET		(0x1 << 16)
 #define BIT_UFS_DEVICE_RESET		(0x1)
 
-/*
- * M-TX Configuration Attributes for Hixxxx
- */
-#define MPHY_TX_FSM_STATE	0x41
-
 /*
  * Hixxxx UFS HC specific Registers
  */
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 4b4b89fd761c..339209e43e13 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -421,7 +421,7 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
 
 	do {
 		err = ufshcd_dme_get(hba,
-				UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE,
+				UIC_ARG_MIB_SEL(TX_FSM_STATE,
 					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
 				&tx_fsm_val);
 		if (err || tx_fsm_val == UFS_TX_STATE_HIBERN8)
@@ -437,7 +437,7 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
 	 */
 	if (time_after(jiffies, timeout))
 		err = ufshcd_dme_get(hba,
-				UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE,
+				UIC_ARG_MIB_SEL(TX_FSM_STATE,
 					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
 				&tx_fsm_val);
 
diff --git a/drivers/ufs/host/ufs-qcom.h b/drivers/ufs/host/ufs-qcom.h
index a9a0b88a2e3b..a2853150556f 100644
--- a/drivers/ufs/host/ufs-qcom.h
+++ b/drivers/ufs/host/ufs-qcom.h
@@ -11,7 +11,6 @@
 #include <soc/qcom/ice.h>
 #include <ufs/ufshcd.h>
 
-#define MPHY_TX_FSM_STATE       0x41
 #define HBRN8_POLL_TOUT_MS      100
 #define DEFAULT_CLK_RATE_HZ     1000000
 #define MAX_SUPP_MAC		64
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index a5e40e7604a1..0406f2bb576b 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -27,10 +27,6 @@
 
 #define CBREFREFCLK_GATE_OVR_EN		BIT(7)
 
-/* M-PHY Attributes */
-#define MTX_FSM_STATE		0x41
-#define MRX_FSM_STATE		0xC1
-
 /* M-PHY registers */
 #define RX_OVRD_IN_1(n)		(0x3006 + ((n) * 0x100))
 #define RX_PCS_OUT(n)		(0x300F + ((n) * 0x100))
diff --git a/include/ufs/unipro.h b/include/ufs/unipro.h
index 16b2051f7241..7adba11f4700 100644
--- a/include/ufs/unipro.h
+++ b/include/ufs/unipro.h
@@ -34,6 +34,7 @@
 #define TX_PWM_G6_G7_SYNC_LENGTH		0x0034
 #define TX_HS_DEEMPHASIS_SETTING		0x0037
 #define TX_HS_PRESHOOT_SETTING			0x003B
+#define TX_FSM_STATE				0x0041
 #define TX_REFCLKFREQ				0x00EB
 #define TX_CFGCLKFREQVAL			0x00EC
 #define	CFGEXTRATTR				0x00F0
@@ -72,6 +73,7 @@
 #define CFGRXCDR8				0x00BA
 #define CFGRXOVR8				0x00BD
 #define CFGRXOVR6				0x00BF
+#define RX_FSM_STATE				0x00C1
 #define RX_FOM					0x00C2
 #define RXDIRECTCTRL2				0x00C7
 #define CFGRXOVR4				0x00E9

-- 
2.43.0

