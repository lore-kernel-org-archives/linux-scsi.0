Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939357;
	b=oe3iT8V2trgnCZf2fppxnugdilC1WPhmmBaPUeWkQpBinDO5DMjViq+1IQLzeh8inXMv
	 xNEn3VGhHHjqbkoN65ydlQ3lBNvyIhADp0ZWZMWaI9Fx+s4ObaycrSlsX3qKN1jKC34m7
	 SJobtqneJo6yGEUT9gKbkLJWYlHPyxMnhvtBGQkpbQc8Go4EaT8+umdkP5VXX0hISoCPj
	 qBif59xxdaAKXPPUvS+VYx/lbF67beALDYdiwdaZ/2NYvHQOurwAmIZatYWd+Yj9fvmFJ
	 agXVbxK0a861wWZtN++sHgULDK6igY5mwtYfm/JhGjIwlqTW+wzm7qO9MZ7Y0qOFrvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939357;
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
	bh=yWFM1GfQskQyyQHiiBVAA8wsC6wKKWTH2iKu5F++YUg=;
	b=T1oL5D611LEABOJD6lYvuL4sCKp3Nx1uYNx8npB7inoP1LYo+EBmLoOCBUfzdnpPxEdj
	 /MFitjzoMc3ytX24uCNhZidG+da5staRjxszO5LFGHdIRWVfyXDXY+QQfGf0LRH2i4ztm
	 vWHEJaVw7neT6M7eqNRxXWzSgyqmwdI66SflwY1IfDfVAKfbUhsrl5yw9bHwIo0EYv8vb
	 WPwJHG4/yNrxdKB/rYdN02EhTbcgrF8grufxYvqmucyIOjvjaYRv0tjNhFJXmJqsrgerA
	 cpa7G4eD8eal4O3QXwuomeanMpJsg0ZHt8/bilmgXWIcbZQGiNzyWcimheb6qvkjbhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="w1k7/UmF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013037.outbound.protection.outlook.com [40.107.162.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44692606A683
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 11:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44692606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=w1k7/UmF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CineSDXBadfPLE//nphMmxMjzXbsmHoej9doBU0IcsG/5xeYpKlU17zPi3JDDCwd+h1U5zo+s8pfHCzxhXh8Q2tsWBxDVkvxn721LHORUBUlKxgRtF/96W1DERsqhtzyhYrHqbNpf2h9wybXRPw8CtH9rHgZJpXigo98HRR2KnUKOASvnWKYbSHi7OWsflxGbOJdcSQtQd7/BXYxVqOYmwGunPcpgv9XwqvwtvzY4Bxs8y+IBWo66wC5mhW/dp0nlcw9kE0j/oKVuvz0VlYItEVwbFfqI1ZRRJb5JvWDCb1wIE77/aufCPrch3ofISJyyhWTmx5S0mtoG4/uwXucpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yWFM1GfQskQyyQHiiBVAA8wsC6wKKWTH2iKu5F++YUg=;
 b=mC4cT3dAIAkEzsRheB5dSK+mzgOXIWrgb6FsjKbrJZVsfUvS9ghPTetfxn6D/WrQcp/K9l6shIqPpmuYC+jmVk7s+uk+3nl65qUp0hNkEm7EJzpNjQB+qAJi4ad8436wZcdCbLq3gvjS0oW/c57jcGL9g0drurWiznQ5XojZAiTiymXCirlUs7XCF0MJTlWxyqgmOxWtDLrYdPuWoqZffB0DcJqntpNbw4O43G/SGBAgYqG7jrRl3PpIsMGRdwhJ4KMQrPiFO+W+igRSAcPn//KgOZHjY7xfNmHbT4tVAC7QZoMoHMBLNY0Ms4Da+USsucXZ/7UgKbWKaigHxvVMGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yWFM1GfQskQyyQHiiBVAA8wsC6wKKWTH2iKu5F++YUg=;
 b=w1k7/UmFPr6Msn8XNorA4BGqMuOdMk0umneqrbqa0k12VSBU6wCXiHQ0tbGD4VDoE7XWD5N5lbRVFjc4s2uzLWLXLrbNCARXO0YOkYDWqfE53I0IYMGQe2RRTJDvhtQfi3z3s5nEPggFXSbzdxBFNU3XuNSXkpAfrAf5ASiDjTljC8rwlOXTo3AFPWWlGvEL7ZJqjNZIc40znKLPecHQPNiSJc8FMXPo6i4hW7GM19zyADibQyx5o8bAXJyPPvKZK/cAtmDhhomJrw5pEIJMrLkCpA2jDjymtDRT1M32fLo/iLoxM3by4sRJn5XHzqTj3V8aGZn10lbsUAgNz9Qr4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by PR3PR04MB7274.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:53 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:53 +0000
Message-ID: <28b5eddd-8713-43c9-ae97-683425357a0a@oss.nxp.com>
Date: Tue, 22 Dec 2026 13:35:51 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 00/15] Add S32N79RDB UFS support
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-scsi@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
 <59964ba4-8bf8-4e2e-ab7d-c0ce78516d40@acm.org>
Content-Language: en-US
From: Larisa Ileana Grigore <larisa.grigore@oss.nxp.com>
In-Reply-To: <59964ba4-8bf8-4e2e-ab7d-c0ce78516d40@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P189CA0055.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:659::22) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|PR3PR04MB7274:EE_
X-MS-PublicTrafficType: Email
client-request-id: 762403f7-5eec-4a81-83b5-0be2a19fc7b9
request-id: 284f0071-d20f-4c72-4122-08df601fbc94
X-MS-Office365-Filtering-Correlation-Id: 284f0071-d20f-4c72-4122-08df601fbc94
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|19092799006|22082099003|18002099003|10067099003|261022105027099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261009223027099003|261021121427099003|6133799003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	oxMGLOSz8Ca3FJWKcNtBJOglQE77rPErFJemT1wE1UoCVUDM2aetUEYWaE6iD51UOm1lAESpePI+EpIe9VukUN8kV+QgJCtdJo6Gbcf8/ElQOoiBJCLQteQa9O3M3yCXVOynnmYljNSqyVlWj8gCOfyqGFZsgDds4vDpOUcVFjWgk4FKLFSe0kK6HYpQM2vdKP0fzF29wJ+35rwzQXflwMW0KgCDVEJbB1mt3zMgLvkCZCTlazhSbUrc66UOJ1l0VlqkvMLhaqN+EO/8Nx6yQyBmrpywnMy6cWGBaFTn8hxOihBA8a7eQUoaizlirwvWQ6BfKBWjb6qpWqRKewt4nLhFiFrvhag7eWAWLefno2b0l1mA6OXwqJRTxl03OKBrsFAXz887JjVpEehNlgC3YrZEIafghshZ0GaoIQX+vM2BjYekG4W1Wum1SgX7cANuh7M9Rgx4xA4+ce7zt3/tmjZOt6sr+r4jEwuoFY7SNja/FnYxShqIO1tc1t4m0FUworJbFezbhW57RSOj5lrh+8rgZGvmLgCfILRLfsS6uBOtjJuNYNszP8LV0k4VOfV5eVdgyXBh8vjJbD3wIbjeABbhqXYUgFhvaCnreJ0MiI+mAEmWvKqmRNqRc20c8KnGN6YedfDHOQs3dqLSYdOkhU3XP1iVI2QSK3b/KgfAlmE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261009223027099003)(261021121427099003)(6133799003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V2p3R092SHpJeDlSOSt6MnJqYWdycmFnUngxQllURXNnVDYzbjhnZ3pRYUUw?=
 =?utf-8?B?Mzl4c2t0MTBmT0JQV3o1UE4xVmpZK1lKcVJyOGUwN04vNTBFdWV5NGVBMVZR?=
 =?utf-8?B?WkpSUG5ZN1ZxVmc4U0FULzA1c3lybk5HUk1OZXBzeGdZRHJpcXVxcUpZMkxN?=
 =?utf-8?B?UVQxRlkyRVJydWhPaVVWVFdsTWdYb0JkNzVCc1hXMTRPRWVPTDRra1B4L3kx?=
 =?utf-8?B?ZmFKUElQdThQMlVjYW9kNDRyN3IxdkhmaUp4WWJVR3JzSHN4alV2azA5ZlV6?=
 =?utf-8?B?N3JheDlaUnR1dmN6a1pjVGJGVlZiR2VXUTA5RExWZ3BRTEtSV2RiVzZMeVdk?=
 =?utf-8?B?bG96Z09tczJkcDlkN0EvL2JpRWRodERwMzBWa3pYQjhwMUtNeFBtTkdCWmdh?=
 =?utf-8?B?djdlWWtldHFCUUtNbDBNUTdsYS9wTWlzcVlYYUoyUWpqejlqRDhKeFRDeFV3?=
 =?utf-8?B?R2hLaDhuM2U2U0ZobVBKdS8zZkdEbUFwYjNDOGJFdWwyRHg3alZSUGpndTRX?=
 =?utf-8?B?MnJRWUdMNDVTYnpGMDVmQ2o4djlOTzU2K2R2RmNhOHpUNG5qeU1idXU3UjVt?=
 =?utf-8?B?dmxZVXF6R1NaS1BkaUpJclM2Y0c0djcxWFhnY1dUcXU5KzI5UHFpZDZLZmZF?=
 =?utf-8?B?b0tScUJPaUprSzFrOThjOU9WRVZPTXliNnY2djcrZ0QySVZXN0hDVWd6Y3Jl?=
 =?utf-8?B?RjZsMHpVQzRmYmozVG5aUXF0K2FsRG15WTBMYzJiSVpWNEJyTkFDQTAxSG5G?=
 =?utf-8?B?bTlNNXZKbUVwQVVQeEdRUVdJbCtLNjFwRXdMR0FMRENCVmFDdk0vZ1JCdVQ4?=
 =?utf-8?B?em1mSUNoOEFMVUhGVmVIRCt0bVVlMVhBS1pncjdza25IYVEySFJJNlI5NzRm?=
 =?utf-8?B?Q3NaQzliTHFpeEZMNThDYzFNbU5pWVNvck5UYUl1cHR5NlgrRDBEb0NtS2hV?=
 =?utf-8?B?OEhQdHlnQXdUdVBQUjcwOWtlRS9NaWlmVmRRNnJ3N0VZY21DSVRCNDg4VnhS?=
 =?utf-8?B?ZXZMVEJQZnRzYS9EandwWUxweXJyQlFyTkcrL3VwSW1NZHBQZVI2K2JKWkgw?=
 =?utf-8?B?dnZXRS8vQmtLRDFkSndoWGNyWnZQeElISUhtejRTTUxnZzc0Q0lYTDJwbUtG?=
 =?utf-8?B?SUhuMHNSNDhoZi9nVmpUTCtsYzBHVnBuS2JaQ2pwL0RNV21zbVk3WXJ4S1hq?=
 =?utf-8?B?K0hMZTVIYjFzWk5USFRDREQ0UGZPUXhxN3FqaHZOaEszSXpOWjE5T2wybXhT?=
 =?utf-8?B?b2hiQzlydnJYdDFsMUFLUXJHNzcrQVlHTFc3Qms3MVU3b3MrSmtpSGdNTCtu?=
 =?utf-8?B?aEdxSzVJTGRibHQ3aWNYYmhXalJSNmhUTjI2ckxydzdRQnlFeHQzanV3bG81?=
 =?utf-8?B?NGViTnJYUmw1bnBqUlQ3NG1pTTdoUjNjbEx5bjk5T2lJMUF5bDRPSndsV3o2?=
 =?utf-8?B?ZllpUk1mYU1KVlI1Qi9PNWg3MVNtVE9lMGRHOFBNMGFreEgyUFVYVUswVzR3?=
 =?utf-8?B?bElDcFlRR3hZQ21PS2pNaWZ2Y3BPaTI4RXdSUitNMHhmV3B5V1NMWkplMEYw?=
 =?utf-8?B?TUxQSjZkRDdHdEt0ZXVQeDdPWlVZZ3JBRlVlLzhoOXp4S21QdXR2bUEzL0xa?=
 =?utf-8?B?ZVlGVmNZTi9WaGtpZ1AwdEdTcmFGeFg4T0ErR1BpVVJQQ1REdmhqWVlUb1lT?=
 =?utf-8?B?MjZFYlRhclplY00zNlEvSGQvbnQ3QU5mRkZnZi9WK2lVdUIzTUw1eUdzYTY3?=
 =?utf-8?B?MmY4bkllQi9pOVdxdGhMQkJHTUdMajZNWCsva2toMm01Y3RFL1BuSXJUT1dy?=
 =?utf-8?B?TUJPeDlWYmVXZXl5T1ZxUzczbHZ5a1B5a2czTGNPemZYb1E2a2QycTVGSENw?=
 =?utf-8?B?ZjZxMm01UlpHWlpZam5DaWJZUit1a0dnT1dUa0Q2WnRRNCsrU0dTUkF6cFBV?=
 =?utf-8?B?QlF0NVFRY1pOZUJoamRLa2s4YTlLOEpnUnE2US9ZOUJTMCtoRGpPWGlUL2xj?=
 =?utf-8?B?bmtjbW1sb2NsNDVMQ09EZHRQM3dNSi9KWHRZZll0M25WRGhhNko3K1h1QXFl?=
 =?utf-8?B?eDBHYjhlL2NnZmo3WjZZNVRCdXZWL01LL1Rucy9QWDlyazBBWjI0QmpCTFFp?=
 =?utf-8?B?ZWxLZEExZ09SZS9QZ0FHTzNtS2pXQXVrTS9IMm4xdCtDc0hLbWFWZTJoZFdC?=
 =?utf-8?B?REdURXByZ09qOWhpMlF0c3Q4RDdYSGNaRjFVeHpzOG9hVVA0SVZhUEVTcG5C?=
 =?utf-8?B?SnRYTXBDSEVYdTRYOTM0K1B5K0MyMk1halkrUXVJcFpPeVhEb2Jocmc3M0pq?=
 =?utf-8?B?UTFjU3A5WUVhQ1hxYjFyWThFeEhoOWFyZUtyK0ZaOFVqREhUbldPdz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 284f0071-d20f-4c72-4122-08df601fbc94
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:53.4983
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Daexn/mfW5UYgpBn8ecfycFVkIMM0mrLNC9eBqUsnqLt8JxXMmMbOgOcaXF/MdCawffgyp00m3pjiL9CwA5rrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7274

On 12/11/2026 7:56 PM, Bart Van Assche wrote:
> 
> On 12/11/26 1:41 AM, Larisa Grigore wrote:
>> This series adds support for the UFS host controller found on the NXP 
>> S32N79
>> platform. The controller is based on the Synopsys DesignWare (DWC) UFS 
>> host
>> architecture and requires S32N79-specific M-PHY initialization/ 
>> calibration
>> sequence. It is compliant with JESD-223D "Universal Flash Storage Host
>> Controller Interface" v3.0, and supports up to HS-Gear 4 speed grade. 
>> It is
>> compatible with UFS 2.1, 3.0 and 3.1 devices. The MIPI UniPro is 
>> compliant with
>> "MIPI Alliance Specification for Unified Protocol", v1.8. The MIPI M- 
>> PHY is
>> compliant to version 4.1.
> I haven't received patches 10, 13, 14 and 15 in my mailbox. Anyway, here
> is my feedback for these patches:
> 
> For patch 10/15:
> 
>  > Assisted-by: LLM
> 
> scripts/checkpatch.pl --strict fails on "Assisted-by: LLM" with:
>    WARNING: Non-standard signature: Assisted-by:
>    ERROR: Unrecognized email address: 'LLM'
> 
>  > +static int ufshcd_dwc_phy_rx_req(struct ufs_hba *hba, u32 lanes, u32 
> rx_req)
>  > +{
>  > +    u32 reg, lane;
>  > +    int ret, ack;
>  > +
>  > +    for (lane = 0; lane < lanes; lane++) {
>  > +        ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
>  > +        if (ret)
>  > +            return ret;
> 
> ufshcd_dwc_phy_rx_ack() translates positive UIC result codes
> from ufshcd_dwc_phy_reg_read() to -EIO, whereas the direct calls to
> ufshcd_dwc_phy_reg_read() and ufshcd_dwc_phy_reg_write() here and in
> ufshcd_dwc_phy_rx_ratesel() propagate positive UIC result codes as-is.
> If ufshcd_dwc_phy_reg_read() and ufshcd_dwc_phy_reg_write() normalize
> positive values to -EIO in patch 6, then ufshcd_dwc_phy_rx_ack() can
> simply return ret, and ufshcd_dwc_phy_rx_ratesel() will consistently
> return negative errnos.
> 
> For patch 11/15, 12/15 and 14/15: please remove the Assisted-by tag.
> 
> For patch 12/15:
> 
> When UFSHCD_PLTFRM_FIXED_RATE_CLKS is set, `sz <= 0` also matches
> `0`, `-ENODATA`, or `-EOVERFLOW` (an empty or malformed `freq-table-hz`
> property), not just `-EINVAL` (property absent). Should fixed-rate fallback
> only trigger when `sz == -EINVAL`, so invalid `freq-table-hz` properties
> still fall into the error / warning path?
> 
> In patch 14/15: please include <linux/array_size.h>, <linux/ 
> container_of.h>,
> <linux/err.h>, <linux/io.h>, <linux/mod_devicetable.h>,
> <linux/property.h>, <linux/string.h>, <ufs/ufshcd.h>, <ufs/unipro.h>
> instead of <linux/kernel.h>.
> 
> Thanks,
> 
> Bart.

Thank you. Addressed in v14.
