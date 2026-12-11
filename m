Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982102;
	b=CIVf/NkHr2LjqUekNUoz+M9ZKOeQFMLKRFaYLcmaau8ZbEAvdcEvNGrJ7ZdEeqP/3WIj
	 BigJOiTmE/Xwm5DLDs4hN6GSobMxV/eAgTlpXeuOdGGRTPcnOj3sUflvVQUjZiuQIprAJ
	 sDFrMVyvg1iXXSn8pjoaVG4ikeYVAIgV32BrQ7uDWka6hdsuZQvYH2DU12Mb4D+frJqUA
	 rAHhYYEbNWrCkIfI02wIgJZH4hoASqPRZUpsFAI7eGhYYfbfFLQt1vytBN4g7/lKztx2I
	 jCAWhnU46wQbP2b/PpganCKHmP6/g/iyjOef7gO8bNo3rxDDMa/8QV5x2FdQDTB3Xbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982102;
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
	bh=OFU30If5C7Hr1JyihAFlPKNKDSnlB3blV3DgMfF/0YE=;
	b=R4E5Y+pCt/Sd0HOx0LM7RRO9KDUZ2jIW5rolBOq0Vh6/w/uOjf4QXn0xcHmZTQQvyNit
	 NehUQreyHj8Xq+m/8ckgJFJTrCCRVwgMqD8wM6d11wUiIXvgMia7g/wz33k15Jq0owTBg
	 Ljmhq3pOHp3FioM7uCTYC8HhtVSAolnvbDzaE86+dKRw13W7AolSXCPXyqZpN4htQ5Q/V
	 GWS5aDlLW7QOyoKlTiVkN3W3D0kSkHCqitmXCQ3aYPfFKHxM0L+EfsNre+xXM1mEf5oD3
	 dBmznEFiXVBuP7zg/y5b5R4bRfcrHjXJs42770bBFGWsO2eRrYp60zDtZvyMXjtqsDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="ha76t/F4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.25
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011025.outbound.protection.outlook.com [40.107.130.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB119606A330;
	Fri, 11 Dec 2026 09:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB119606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ha76t/F4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z4p/H58KQSBNpKPhpzFgaFomaYmq6aqk+rGl2rlX8n9UFAxnDVinhr7HEtH8ygLHakXCdY2ykBCc5kx5+le2oL7mZQ0uUl8lUcm1Gum0KKC+BTS+RsK3qjQzuxsubrMUpJJrWz+yd3VrYVFKWxM1QFxD8q/UxyfMY9skfwck4E4H3Ho8jTkSj/3x/wpzXydiOQzJaQ+eEl5Npw8eDs3jYDzrd1+scpUGENoJ17OyaWCA3/sIXaSYNoRiLWh8uDSBFHV4Rex9AfNblUPMZUsaNFyf/k4lJIsFWBapIY1mnigHj26vzJ1/dOwS6r/cB8y2JdGLWPf9ovydPLgXWneJuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OFU30If5C7Hr1JyihAFlPKNKDSnlB3blV3DgMfF/0YE=;
 b=JL0XmiEKp3BNQXmZA8IU7PIkcc5UzeoE8/RnR3WYYoWIY5KapFowyW4DgYNU/kIrWMvqVKK8YWxTC4EykiLPbVMP9qytf4H2KSwrTw2MCpF3HVf7iSY8f+qld+bIkk0L+Y6n6jQwqevvWTavfl++yTIW1khGvI9OiedqwhxlAzR2LgMNB6I87JF8YDp/8u0tL3RGB6Hc7w4vb3IU/KDedGEEeRor+wDbpjuLl8X24Vwc06/fczm5fDAu+HWHt4Tvh64/K8wiVSO6sBqj84UwrHSFt86jG7q8OJupRjC1qfHWXIbbxmHNWLlyMR9NLKONCHF6NT3xS7tjL3yAa7TJZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OFU30If5C7Hr1JyihAFlPKNKDSnlB3blV3DgMfF/0YE=;
 b=ha76t/F4s/zL++NKMWEQ7soopIsREDGz1L04GUPKihn5aqaR6G/NoB7Vbgrf13K/HWmVdd9sRCGk5SqOXl5nDjtyUsA9hE/eTHRPKOYuU8jCAukNSOMUhUCRJoAHdPLyik5PasEXoMMembJwmKLd+kXoQ6eQwGsxjEnHdPdzzQvgzuw+wpKuQFB/vf2Cm2EHIUytw5pTCbxMjcJA+nd9Q+usR4Ia8qVp61mfNFn5310vfaiTQcQ6hov8VFmnin7e1H/vBBgrvMkMt8PQjPyw8mSC9PhfR066hQqFY1WnABCIujx12BIy5kO3UVlpqqhnrSjny5SWlJclze7C5eIqQQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by DBBPR04MB7996.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:34 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:34 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:14 +0100
Subject: [PATCH v13 04/15] ufs: unipro: Add TX/RX FSM state attributes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-4-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=5904;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=x3NcW+sQuw5+Gm7LeminpJrqFiEgV5WbA4igx4NjHGQ=;
 b=8L5nbmdOBaBYKrbQFDhZ9rgVWu6NRsAux7PbgX49S6Xe+B/yefszDGxyf3ec801L9vsNeMCKQ
 YGqH/ttP1ZEDkB0BUhTW01a/YeWJm5scIWV5bLZ8XigAJxbQDa9of3f
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P189CA0044.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::13) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|DBBPR04MB7996:EE_
X-MS-PublicTrafficType: Email
client-request-id: d957596c-c15d-4346-908c-4e61eb858f71
request-id: ff5dfda5-8e08-46d6-01cd-08df576af1e2
X-MS-Office365-Filtering-Correlation-Id: ff5dfda5-8e08-46d6-01cd-08df576af1e2
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|19092799006|18002099003|921020|22082099003|260925021911599003|260925022911599003|10067099003|260925021311599003|261021123027099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	u/e/Q93Tw1f0C7aKrYb3L0RVgXIgC/mfUxkYvaXp1eFCoDtj3sdimWb/rndfcB/fOLf3/K7CPujzTfoPsr3XXDiggzP6GrH77P7xGOX0IbkAeIJoDhXsnobMZ6nAnj+X6Xg5HVHZUxcfeBVLRgKa3id7iiexemsg1APc6cpMYVKIimWBxr3T3PkNwUeRhv93gaOV728DRfMkf8qsfQD1fCTZsY/scY5O4XSiWsooErOj1ry57/4sQ+3ynfB1PBOZ1vQPjQPSiCZo2Bb+TKgtho6fxb712X0a23ajxEFzwyua1U7LuoimALoWVL+Q6oRSn8DbIAWRllWY2rl9/bGWW4R/mCKazdU0FZbEZR3W4ykULv0PbCFX4XMW8P1mI7LIMvKDFJC5W73kUtOBlRiS+mfkXQB/FN+K6/U6FAeVpTYYVV58T+c0eayeADSHL3JVX2OcerSCfBDgR4j7N4hR1Ao7UQW5YRSxaUp0xZWamy15Eq/yq/MauAIjiDT0Ryj0s3AO/GAHzVCjLm6zucdn3JWokdxVjzGx+CsIaUIQoyMQwhcsFhBuWsBqg3TXqUa1TV9OKoBP/4V89nA5y4HCER4n1q8qhgXN1djLJJv5GcjPBnpoLdCWv9z/YEfU013OlWgV4Etad59sozesVm+M2fCV17mBHr9DtkGHKPUAJSO1a5KBPSEFe8Q16h/r6K4iDVz8VG3C9ZnYgS8vBJ2gEQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(19092799006)(18002099003)(921020)(22082099003)(260925021911599003)(260925022911599003)(10067099003)(260925021311599003)(261021123027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WUJBVDNoVzUyeGljZS9oNHNIV3plK1VSNEhUV3VURWg1STlHL2pnSVFHTkhV?=
 =?utf-8?B?eGhGMG16TFlTRjNFYlM1QUFicWZCWGt5RXRuSzloRmQyNG9TZFN0WUwyTjRw?=
 =?utf-8?B?c3hwYUh6aXF2cEdESHlQWlRMNk55aGNtbVBtUk43Tk50b0YzajZzcVlBWDhr?=
 =?utf-8?B?dmRBNzY4QWNWOG5FOVBPU0xCeUoxRnhMd3RsNGQ5RG82MUdVWGZjSGU1R3Nr?=
 =?utf-8?B?dU5zWEZiSWlyblRhRm10QVlPNnNrd3Y1SG5UejVXQjdMRUc2RWNCcCtQV2ND?=
 =?utf-8?B?ZTNJVXZoREtmeVdWYW1CekQzeVVRMi9peTd3ak9IV2x5aVlvRE1iZmRaVENC?=
 =?utf-8?B?aE1YNGJjaWpFZC8rMXRhTW15ckdjQWtXeWYvN2NiTHp2b1pmYjgwVUQ1THlR?=
 =?utf-8?B?eVBYUk5kRXVOY0hHQmVYMjMvYXhyZmFKYldoS1dCeUlxNE4vdTBXaEQralov?=
 =?utf-8?B?T3htMXVEd25QMlFhTVBRMjNTT3MrYWxwL1pwaVpCNEpyU3hjemloZ216WHRS?=
 =?utf-8?B?VDBCaWw0YUdmREhSNkhnNXBsQkJwWWJ0SXQvODVXWWp5ZVRndGxCR0xWYlBW?=
 =?utf-8?B?VFZiV2lpZ0pBbVd1KzhObjVBeHppL1JCNWlKNEtUSFlFSHJ5VWdzVkk5VTZQ?=
 =?utf-8?B?bTQ5RmMvVFI0YTJ2aEZLL0wrY0MyVmEyZU5pNGRyekE0Q2h5U2craTlXVC9i?=
 =?utf-8?B?bFh2Uy9lVUlFdjhzSlYzbWc3RXFlWTI0L3pzNFFPc21pK3dBWXMvVmh2ZVdp?=
 =?utf-8?B?UENmdVdOYlcrQ0hWRGg1OHhIdzZud21PQ1c4MzB2d1k5N2N5MC9xUy9BV0Rl?=
 =?utf-8?B?bExiWFhLZytETFhjQmhLSGhpNjhESTYxNDJnRGVXUWEveVFCb0Rwbmg1ZVdX?=
 =?utf-8?B?bzNMZEZ3aW9ud0tvREhobG1qRUJ0THNMdUlTWVJac2dEbVFEOVpOcHNTZGo0?=
 =?utf-8?B?UnNYQ2x1ZDFWNGpVYU1MeEtJdC81cWxNQWJNVTd4L1pPZXJldDRmRlcrY3JV?=
 =?utf-8?B?Y0hoMXdlSWZ6MWZCVUQyWWhmdFJyVlh6UkNMai9xMVhPa0FVVmxkbGVCdHNE?=
 =?utf-8?B?NTlvcmxiazYzejBXVWY3VmdJejF0c2pBMDlWNEs4VnJQME9VMWVBVWEzYXRL?=
 =?utf-8?B?WFllS0owa0NWV01JdW51bUM1dFVreGkrQWhkQThVMTErZHFaTFgzaks2RzU5?=
 =?utf-8?B?dHJlWThrcnl1cHh6eTkzQ2xXTEFKTm53QS9LYm1yeTdGZnU4ZFoxWXNMQUVZ?=
 =?utf-8?B?VFBiWGdoRHpXbzBHYkVUMGtMUVI1OE96WlNMekNzWWoxcnBzODBaUlRjdXBs?=
 =?utf-8?B?eDlEZjdpbENOVFpLSC9Na2pMY3VqeE0zYUlDTDlrWjBIY0xLVi9zLzhIZUtJ?=
 =?utf-8?B?RUVNVWJsVTRXUU9jWFVFeHlPYkl3alMyVmZpWGwvTTFob3V5U28zVFlIVzhq?=
 =?utf-8?B?L3BhK2FUZlUzajduZlA5dzlwcTRvMy9zcnJOWFdmeUNTMmxsYjFuWGpmNWFZ?=
 =?utf-8?B?U29haTF4a1hoRFhTSHU0Z2xwUVBQb0lPTkZxRU9HZkd5Tk01L1ZQNnVzdVNT?=
 =?utf-8?B?aUh3MWkvS0lwTlRRY1JOTEtJeE9rRS9xcEl3SmlQYXhpMkRrV2w0ajFFWFBy?=
 =?utf-8?B?bUVxZm1hMjByZDlFWFJySEFjZ0dnd0NNSXZUOHJFK3NRM0VnWXptd1lDUEJu?=
 =?utf-8?B?V21pMUtNS013MDJNOGpsNWRlUjAzb2sxTERvN3RxRG4rbGdTNkZtZ1FWMjhU?=
 =?utf-8?B?MTh0VmFyUzhRajZCTzlZUmZGNWIxZ0xQWSttKzFhK0NRVGJTRjN3bzNTNS8x?=
 =?utf-8?B?emJ1aFZhYXlERVViSUsvdUZRUVp1dWphRUpKU3U0YlJPZzF0bEV2NE4rV2hh?=
 =?utf-8?B?TXM0SnloY1hmOWFDSVhUUm1TTjVEWTdiNmdjSzZwZFMweDFoQWcreVFrc1Er?=
 =?utf-8?B?K2cxaURCS3JtbWpPTk9hMkRLeFlQQ3YzOERCVEZNSDRGcStFd01TK3hUMlVB?=
 =?utf-8?B?K0I2c2RWdDZIQ1UvMlYweUNoVzJFMkNoYkl3NTkzZmZlbkhibjQ3Y3dCUzlO?=
 =?utf-8?B?bW9XU0g5bVRZY0FzWmgvbStkdzdzZDR0OGZBajNEenBuclVQb3BDMnhKN2o2?=
 =?utf-8?B?bkhvRzhONkhCeG01MU05UHZIcVljeVFNbG4zOVViWGFhczVhKzJ6Lzl2NGUx?=
 =?utf-8?B?cUZLNnQ0dXpGem02WWl3NEw0OU1Mb1VoOHBJdTV1anlYSlRpMEhZZlZPUitF?=
 =?utf-8?B?amtHTUJ3M1FZd21pd2syeEJvL0tVL3dzbFloMHFjdmVvL1F1OE9YOTExU2FN?=
 =?utf-8?B?TG1vcmdhZDV5aEFyS0xQeXlSR084ai8rbnBMVGp6T1NCQ2lia0ExUERhenJH?=
 =?utf-8?Q?2erxwfbZab2MxeIA=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff5dfda5-8e08-46d6-01cd-08df576af1e2
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:34.6739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: brRBUZFsiHMz9oJKHzWUE2JN3aFJCYl7Xbt6d9UWemhIcTckXY3QDE3ulFUd+jwKnpcID4ROXc0ruXAStpL4ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7996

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

