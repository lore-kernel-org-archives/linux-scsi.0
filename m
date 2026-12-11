Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973311;
	b=EyHWbRtOMv0q7sPH+VLMOi1udsaJGRuCbnObI4YXWI8KZJi84iRmbaj/5XUBSx43xt30
	 RWLvuLUukfOUwcPLCYyQUwOqDim3q1oM2OgrrKXUQ5whcGpyc0YdA2L48gqEKdgqK3+3B
	 qW60qP+CnHHK9Zkv8KT4Jl2z6UhBGDxHmfFt/8mAwDOWDHoQ2Vcu4RU3cfFyUW1XNyZks
	 56FQEM5ADP22/JKzmJ8EenGqzByre7t+toAtaJy130deHOUfPbGS039sGxc95cKz4XpUB
	 X9Pp1vgotSuFytP9D/q1g9WBXDgGyAV3kD0UcGOgpKJm4fqvBBJBHcqVQ7WgHG+iWRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973311;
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
	bh=XNm+Gqv1dw63PuhbJKhra9Ta/EdbPQI9SkwgnSq7IXo=;
	b=Hzq0Y6wJ/eta4g6GtAUopXaw0uVf70PKHkO9Yf28CL9+tBWu1/0pi41aJkPsOQmDm6SO
	 Ht6nRduD0EObeV6ue+737DONE/SZ5fM9NA/Ws/SSK4zmzRhkqud4Un9M0yt0oUDLNYPlJ
	 K3iIquw9RMcyLaOcNcs5q8wQlcPWUlVmdcIB5u4OR2p3FCHbPfoxwRmxCoU8oiTpvv5GI
	 5ZMbRz0TmNloo4cnnC2d0ASuhpCMi3iyG3mnncjhYlGGZol6ciQjx3nVtwisCS/pqlkCS
	 WlnguF3pvZbS49c3Qw13dcj10nTQUSTRWiOHkfu9PacPGjSastS9OLdRGgJMWd6E/7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VHhMsGHk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.0
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010000.outbound.protection.outlook.com [52.101.84.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB020606A32D;
	Fri, 11 Dec 2026 07:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB020606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VHhMsGHk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VUmKfAjA0b37jvR5+85W/rOtHvlWYyAM/9g1MVmF4Jua4+QmBkNlO4tyU8UuZ1ajmq/ODz7TopeUbwU6KlylUFZO3YOZ2DMI/GqU3B3O8p4V+Px9gsUpPY1oLNKidaQuP2pnz8Q+nZxjllFwIeQU+WfGk5DEt5tbli41WribeWXVg1kIJI1bYNwYmBl+6IlBgwgh4rHxngU9obIvzDcEHnWBrX9iGcgTKCAHbLcATH1m1sqIgBtjf5yv3c+YKP0GnYVNc31g6RnDA9+nkAy6Xu2XHeNaT9mSAC+j/ZByPq5EgZwLa47dZ9iIgeb47f+ZYmeGpyPxWPjEvV9UHEBkUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XNm+Gqv1dw63PuhbJKhra9Ta/EdbPQI9SkwgnSq7IXo=;
 b=X8VsU2LxuRoNy2glcyWXZl7wqZN92DDNGsIikDgPegABEUwignFF62LP7H387OFR//6YI3t6DkyfgTUPj0MEeI5GjSJ366QVZguwqRv7l82S1YUV3lF75jv56e1U57Jy5LOWgXEJPuQffgWAwcqLp2TuJ+snZfEsyaJb237/QOmvwyCq3xnYzd+9l0KQJ+EdVaAaEddGrjiHmK7cEzcCbhLoeg8sjf3jtYfqxPkFouiI2WTaIO3iAy96G01laa71/bA4q21yIszGM7Sm+UlSJwHbSXPAgoRYor8ExsVStCyJ80rJy5EsM7VZF9+SYvWPk6HIKUqY73Nhi7zKDTFhEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XNm+Gqv1dw63PuhbJKhra9Ta/EdbPQI9SkwgnSq7IXo=;
 b=VHhMsGHksdbHfIwk5Aq2TaayPpddfqX6wkiyQvcsKyybmxPY/kAI/dmwx1qu7r/KPzL4iRV2zlowUQbBCLh7fGObGGciQRmFPzBP5YSIL4eE6jkDJ9muwAwq9NBRIoV700mc+4zK7c90Ra8JBzPP6y0j6/xXzoFFxLbnIXontVEJeXyj/VGd2nigwFiMuYdoYLUDq3mTzU1PJSEBxxWuHEvKNxtL1BDZ9Yf9LDKram914sN4vyspNACbh1PB26tQAzjJt8sSGRlIKHU7VWjD/2IWW5RGzlChKFPFQYECoVyfKG0uS+K1ru0fcSJgskzMZBPcRLLXLkY/3ubQ31m9YA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by PAWPR04MB9742.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 11 Dec 2026 07:15:06 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 07:15:06 +0000
Message-ID: <5cce0ae8-e6a5-4f28-8ff7-2f11ec73135c@oss.nxp.com>
Date: Fri, 11 Dec 2026 09:15:04 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 05/14] ufs: core: Add common Hibern8 TX FSM polling
 helper
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, imx@lists.linux.dev,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, wsa+renesas@sang-engineering.com
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
 <20261204-b4-ufs-s32n7-v12-5-4cf32fc871a0@oss.nxp.com>
 <sashiko-outbox-249427@kernel.org>
Content-Language: en-US
From: Larisa Ileana Grigore <larisa.grigore@oss.nxp.com>
In-Reply-To: <sashiko-outbox-249427@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P250CA0017.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:5e3::6) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|PAWPR04MB9742:EE_
X-MS-PublicTrafficType: Email
client-request-id: e5bf668e-672b-4614-8d94-42f7972473d1
request-id: c9b8cd66-89e5-4a54-a2af-08df57567b96
X-MS-Office365-Filtering-Correlation-Id: c9b8cd66-89e5-4a54-a2af-08df57567b96
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|18002099003|22082099003|261026121527099003|261028144727099003|10067099003|261026140227099003|261009223027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	JsElm7uL3O132oTvOD43H0TOpoS6OGbOgmgpUkvADX6UHR2qn1TP91OtttbcB/9GHWw2b0aOEbhuTBJnSmGs+IoURK/bdPr7vexskVbIeKx+XKveLZuwduHAh1kDrDyhh7TSd5hg2MOi6wlMzcfiaqQVfZhLqhwCJJi9AAw2NxVlp9aWITHUflYGkuwLd/O2G1UlRmom3Yh5wYUBSLRtr12Wo7vjx00JdyO1/XNXPyZ/vzAhOIxdOT4AGdjnc3zpOWPzY/OcMb14f8t3pX++IzQregZnGIJd9JpQNYk1Glz5polRoKjWkzOMF9SnYWIp+bQ7gkrKEqiPwJS9YZqGuoXM1CFzsrmFA7PLDZYApNkUe+bXN0ys7ZZ8A809AzRFX27ZQl3M2R8KAcSItEpJgw3Xm/ksSAeh72PITlBo2Y434OyrSS0QqckZ4L0MHcYsQhQK8Oy+VjIu/TCy9gMBoS3NbJI5kPgvdwYH1/qkQy2kZzpkxV/wuZ01PA0szy7fl8tbDANmXzG15hVvtwfpe+AjLdKn9L/BF8Z/ARFgPTZATkIZye4FeYSVGwpyhQdm4fPC1Rbts0SkENvmXEHz/8zwpxi+fMqxBY09INcP8vHGHZDOQW9Bg6W3VkuTHiHM
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(10067099003)(261026140227099003)(261009223027099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YXJHam5rbWpsREVyb3pWZmxjTzEzWlppZlB5ZDU1YjZnMld6ZUVzd0t2S2cz?=
 =?utf-8?B?M0tiWEplU0lvUUFsUUZjVjlJbDdJdUlXRlFOZHByMWRoaDRDL2hEeEduZG5G?=
 =?utf-8?B?Vi93UStVYXg4UVV2M0k4Z2p1VDN0dnpyMGNJMmErNzVUbENmc01IaDZwYTF0?=
 =?utf-8?B?S1F0K0dyeFZqNFlYb2YzZnBaaXB0TTdYNlNWRGxqRUZETENvSk54ZmwxYXdq?=
 =?utf-8?B?dzlzcGxidCt3b3pTU1RLV280TGZzKzBKalVwYTNLMVVXeGJhZ0I4MUF1Rldj?=
 =?utf-8?B?bzRhNWV2RkM2QlN4eHZCWDVxNEFiaUQ1Y3FuaEhjUEhrQWlJZG13S3dPWjlE?=
 =?utf-8?B?SXVNcWZzMVhrdzgzV24raG04dHhoU1hoNCt3SEc3RjlhcngxMVZWK054MnM3?=
 =?utf-8?B?MENvNFVsaEY3cG5UbEdaN2pnSnR3YWJZSzVuVmM5bkl5VjlkS3lsakVVd3ZF?=
 =?utf-8?B?V2VnakpBYlJPSFhpZmc3ZmRaUHVWSkRGQTdTeEp4d1hBR1Fhb1JTL2lBY3FP?=
 =?utf-8?B?a0pCMWFnRTQzNnNpTEk0eStHM2d3OE1TaUJ1Y0tDVm1SNVBVWlFMbm1nMjM3?=
 =?utf-8?B?T1FXYXdRU3dUMnhwRkZjTWR0bC9yRXFrREVBSFpnQTFlRUt0TUxqYjJYdGx0?=
 =?utf-8?B?NFJqaS9ka3JnKzFOanZ4bzUyelQwTWNIUFhRcE9IMTFUdnJnaDlaclZtUEto?=
 =?utf-8?B?dHluTDNENmtReHZLMnZUeXl6Sk5sL1FXQko3L0VDSlM5eXpvSjNsRkV3Q2hB?=
 =?utf-8?B?SjBwbkRuTWtvd2ZRdVh0R25Dc2MveWRjOXd2NzhDdk5HdkVhY25ZMmoyYUpq?=
 =?utf-8?B?LzNZOHBPcnc4V1JvbldCd2dJdHAwc0haMjMxa0FFdWFGdys5TCtvTnVOOENX?=
 =?utf-8?B?TEVUZG81ZHBKZGFCZFN5VFNDS1kzUFpER0VGU1cvakJkcEtucW4wZXBHcVJE?=
 =?utf-8?B?aHdENDFWK0JydW8wYWxuazd3T2xzZ0ZwWnRUbGlWNHRrb0tXYTFJb1dQcGtJ?=
 =?utf-8?B?N1ZlekVLQXNjZGNZVXFBYUlGa3pLOGtrYkgreWh1dlY3dHNoUUtGNjhUZ2x6?=
 =?utf-8?B?WDNhQ3FnclY0Mlc4alRjU3ZMMk8zc0pvaEtWZDVpY1RGaXZmR2ZrbmdTSmVX?=
 =?utf-8?B?aGN0NUlPUmorSGZYaTRCN3lQZXVjVlNKQ00raWFFSGhMOGZ6cFQ5ZUovVzNM?=
 =?utf-8?B?U3RKdml5YTBpOERwMytaelF3aFFDWjhKcnoyejhkRmdydkVlam94M2lOa1M0?=
 =?utf-8?B?emdHZWpOM1hGYitNeWFwWjNldDVNQjlXRm9uUHV6Z29lSHFTVVQ5QzRKRHRs?=
 =?utf-8?B?WHFUb2RoMEtYZHVKZ1VBaUp6RUpHdkFnY2hPYmNzN0hCTlAzTVpPYUQ1Q2Rz?=
 =?utf-8?B?TmlteTZ3cEM2QU9BMzlXNUtrM09DRFZEOXNSY1VOWjRQRVZ6QVhCVytjSHQw?=
 =?utf-8?B?NlJLRGhzWUFSWk91U1ZnYlcrektGMHA4YWhKWnZoZXhtamRmalFIc1BQWHN0?=
 =?utf-8?B?bGlHZHFuZjUwaWd2anROaHcrTXZSMmx1akk0b1YxbHROVi9FbnVlTGgvTTlm?=
 =?utf-8?B?REVOcndVbWx1NkRXa2RHbjFhVVdtVjRyTi9mSXc5cFQ2d2dLS20rN0swQzRi?=
 =?utf-8?B?K1pJNndZdlBXYmFCeVB6T25iWncrK3lNdW5KYXkzNDdUcHdtM1VreVBVM3RO?=
 =?utf-8?B?dWxNR0lvdEduNFBmZTVsM2M0VXJjZmQzbGp2UGdlamh2Q1FmTTJ0ZHJSUmR3?=
 =?utf-8?B?WEZPdW0rZGYxRzlVYkp4WVNoOThiRi83Ry8ycG9FVGlDVGZnLzlSZXVEU1lP?=
 =?utf-8?B?eDJMc1IrMnB6YU5DYU40LzNrR1FnRHd6V1dXMU5QYW1KQnh2ZGFyeUttQnpn?=
 =?utf-8?B?YVJ2VWhPRTB5dDZ1SjRwUHJETnlNcGwrakIzNlVxUGNDMFVqaVZ2dndCUTln?=
 =?utf-8?B?b0RnaGh1MXMvMlYxeC9SVmJqNzZkWHNXMlBVdVJKZ2JqdEQ5OTlKTnpuRjN5?=
 =?utf-8?B?REtnUUtZL0FkN1pNV2ZoRjZDYVF2S3V6aG9zdWQyWGk4M1krbTBpbkdHcmtJ?=
 =?utf-8?B?SVdDSUNSR2dEdFI2S1o0TGo5THFla2JReit4VS90TW1zdE9xbVlmSVgvNHEr?=
 =?utf-8?B?RjBCYnVhcEIrMDdDSSsrQVhCajJQaWd6OUE2VW1GVWVSZ0M3NGlzZU5DdHlR?=
 =?utf-8?B?ZjFEamVOQmdVaVk1bUdxUVhlcStsQTdnTjY2ekNBbkVQVXlUWnc5bjRieXJz?=
 =?utf-8?B?aWl3OGRVeHJqUSt6TEs1Q1BydEI5ODBFaG1INms2ajdIZEVYT3hIeFlpV290?=
 =?utf-8?B?eTBvd1pLWUU3WDJJVnJZVFJybFhJSEhxWU43OFNZOXpFeXN2ZVlGUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9b8cd66-89e5-4a54-a2af-08df57567b96
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:15:06.4703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gSUm+6R9vmkbto2yaz9I4EL2AmQ5SYeNOG7HwIZ9lTplF+MoeZ3gX/q2xGLLKaco0Vf6z4qH7FT2uJk7+QfUhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9742

On 12/4/2026 10:45 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ufs: duplicated TX_FSM_STATE read loop in
>    ufshcd_dme_check_tx_hibern8()
> --
> 
> commit 35f7d43025bd68ab336cf438a36fd36afca394df
> Author: Larisa Grigore <larisa.grigore@oss.nxp.com>
> 
> ufs: core: Add common Hibern8 TX FSM polling helper
> 
> This commit factors out the Hibern8 TX_FSM_STATE polling logic into a common
> ufshcd_dme_check_tx_hibern8() helper and switches the HiSilicon and Qualcomm
> UFS drivers to use it.
> 

Will address in v13.

>> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
>> index a6817e4bd1f83..9b893e4ada191 100644
>> --- a/drivers/ufs/core/ufshcd.c
>> +++ b/drivers/ufs/core/ufshcd.c
>> @@ -4494,6 +4494,103 @@ int ufshcd_dme_get_attr(struct ufs_hba *hba, u32 attr_sel,
> 
> [ ... ]
> 
>> +static int ufshcd_tx_lanes_in_hibern8(struct ufs_hba *hba,
>> +				      unsigned int num_lanes)
>> +{
>> +	u32 tx_fsm_val = 0;
>> +	unsigned int i;
>> +	int err;
>> +
>> +	for (i = 0; i < num_lanes; i++) {
>> +		err = ufshcd_dme_get(hba,
>> +				     UIC_ARG_MIB_SEL(TX_FSM_STATE,
>> +						     UIC_ARG_MPHY_TX_GEN_SEL_INDEX(i)),
>> +				     &tx_fsm_val);
>> +		if (err) {
>> +			dev_err(hba->dev,
>> +				"%s: unable to get TX_FSM_STATE for lane %u, err %d\n",
>> +				__func__, i, err);
>> +			/* A positive value is a UIC result code, not an errno. */
>> +			return err > 0 ? -EIO : err;
>> +		}
>> +
>> +		if (tx_fsm_val != UFS_TX_STATE_HIBERN8)
>> +			return -EAGAIN;
>> +	}
>> +
>> +	return 0;
>> +}
> 
> [ ... ]
> 
>> +	ret = 0;
>> +	for (i = 0; i < num_lanes; i++) {
>> +		err = ufshcd_dme_get(hba,
>> +				     UIC_ARG_MIB_SEL(TX_FSM_STATE,
>> +						     UIC_ARG_MPHY_TX_GEN_SEL_INDEX(i)),
>> +				     &state);
>> +		if (err) {
>> +			dev_err(hba->dev,
>> +				"%s: unable to get TX_FSM_STATE for lane %u, err %d\n",
>> +				__func__, i, err);
>> +			/* A positive value is a UIC result code, not an errno. */
>> +			return err > 0 ? -EIO : err;
>> +		}
>> +		if (state != UFS_TX_STATE_HIBERN8) {
>> +			dev_err(hba->dev,
>> +				"%s: TX lane %u stuck in TX_FSM_STATE %u\n",
>> +				__func__, i, state);
>> +			ret = -ETIMEDOUT;
>> +		}
>> +	}
> 
> [Severity: Low]
> As reported by Bart Van Assche on v1 [1], the per-lane TX_FSM_STATE DME
> read, error logging, and positive UIC result to -EIO translation are
> duplicated between ufshcd_tx_lanes_in_hibern8() and the timeout path of
> ufshcd_dme_check_tx_hibern8().  Could this be shared via a small helper
> or a parameter to ufshcd_tx_lanes_in_hibern8() (for example, to log
> stuck lanes on timeout)?
> 
> [1] https://lore.kernel.org/r/4af1df20-f6e4-4559-9cc0-e4db05597090@acm.org
> 

