Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973718;
	b=XrSLRSkDm/fDqsVFE8DbQudZs8oahX3hIBV+I6QfUogEIPqMA7i8CQUtx/elGsumUXl5
	 162WlwlFRpJjjAoBf+x9sFjWZB9OSpXhDmVKJJBk9wvU+vHOY6csjaI4nhcMFKBKKG9tk
	 IAk2HMuxmFh3h7W7vAgp9MP/xtxn7Uh9ePYklci3HcJz70IcvC0wLLxm2AxRASC5Rgt6k
	 Hp3cBhdW9RWmgVKQzrlknf6wsSKkCxI9Z8XzFag2ukN9F8jSmUeM5zyk/iIzDuLLiPnQt
	 NClZmpeFgWH6DBB2WQURIjPvGMR7syUFHJGCrls9KQlXtVoci9Lg92liL6KCoKJIEIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973718;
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
	bh=Wkzz97icvuvw41T4WpSWVjySzEnt7SycO7yGdKlgPLs=;
	b=4ax77F7DKC6D+De6QTt9M6zFiWFT0iTt8Lm76lRw36/AEkDhYWW4EknSCXCuqzQGRK1e
	 z8QYGNkks35xszhfbh9hXCvpQLTxu58w9hyq/+WNWSio9vk2x2N+xUimr3nIWPdVziwBx
	 DPyBmpBAGFSO7B4Ec8gF/KERoB1lA5nj+iEznjboHHKCf2mMqB2VW3QWH20U2PPD9PdyM
	 D95Vz30wLzThdgb6ponV486iPv96d83WuFV/sJi0NYocMMff9oBSh6yP3GgoX9Xh8MS1L
	 wap7xvuLOTDrw7CiadWrUf5ZCZG/w8fdYZKNWgrOwHjkNCahfgMf4D7sFq+5rSW6o9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZHbZ1T+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010012.outbound.protection.outlook.com [52.101.84.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E3E606A32E;
	Fri, 11 Dec 2026 07:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E3E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZHbZ1T+Q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BDrirg+/j9xMG9wGIrfwBlSRRl/WpPqD7rrkYiTfCLPoh2e40tbZYrqfxVisBI2oTcN+Nn3e/vEmyW1N+yrBGswLGY5t4sTqbezFLN8TSqYNA12cr3D5RhCc9dwBeusxPie75thtLG66yq14goMp3calkuLso9+ggu0o/dPkektPU/OFTQmWUfII2dSZHH1bzSHUkEouUPPNVnGeFcwrMLVc6CVHtD36XfLaSXauL1cgOXrLvHCU3mfZITpuLI7gMgUFs0SsxJ/P7MDaJ74XhnbG8OM7g9j7wp4815Y7q2Xl8BT3k81vSTAldF5Lmqn9TyTxuxpfurH26FHbYhy3yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wkzz97icvuvw41T4WpSWVjySzEnt7SycO7yGdKlgPLs=;
 b=frNGGmJj/Z4NfgbrJQ6ZpkKjbrsDnbbnJ0mEo8LknEndU+wVjE6nd1MryWQfcdyms27lCgZAFGXhBEcEPsyl1bDGKB3QhjIuxD5nItXgygPIzuRH9TZ2/DkBAp5m78mMilKOB75yNG8muD+AtSuCMoXIQUWeEj40+o5DrKUDV9qo8uGwqjb2BXlJUbqNdZ0sBNs/+hGimivBKvWWs+ZQV2sdUHgTdMiy7akMAwJ8FWBTc+APdJCMzxHbpj2oe/HIGhLdeXlyV9EER4QDcTmzuWGSVAgulrXx/03ibkKyrMjXnXf4/+WHh2pa82HVsXwVzJV8bGCbs/hgRD1ygw3PYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wkzz97icvuvw41T4WpSWVjySzEnt7SycO7yGdKlgPLs=;
 b=ZHbZ1T+Q+nBYYTsozAs7/roTh1TW84tj6Nn7i1f5fNzJ89WvUYaY9do9wMAnBhgIyGk5Uqwi0u0SWDe87fk3PRfy8DzF/kgc7tz2jh7CYM0pkxN0YLNaTZuU9jxhEjX9Ms17MptUu3/ZlZtOHybrwU27H6IrUGgNqhz79i0M7GDGpHIZf3zrL93atWPZPHKn7wr8RU2vry3z9Cxk0/f+uTtPkP6NWYGdLOx/5dHbIFI5y8NNbikRb/nJg9fohuy5f7zubkJplb3iPvAJoRNVrY8tGJ8fHrcGyVklsuGYg822MeS/kxk5aGIe8cffSZ9vXFl3kYmiXN/cxuSFxtD/Ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by GV1PR04MB517044.eurprd04.prod.outlook.com with
 HTTP via P2P; Fri, 11 Dec 2026 07:21:53 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 07:21:53 +0000
Message-ID: <5a1ab235-f073-458e-b6ae-99cd46d6fba6@oss.nxp.com>
Date: Fri, 11 Dec 2026 09:21:51 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 13/14] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, imx@lists.linux.dev,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, wsa+renesas@sang-engineering.com
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
 <20261204-b4-ufs-s32n7-v12-13-4cf32fc871a0@oss.nxp.com>
 <sashiko-outbox-249455@kernel.org>
Content-Language: en-US
From: Larisa Ileana Grigore <larisa.grigore@oss.nxp.com>
In-Reply-To: <sashiko-outbox-249455@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P191CA0003.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d5::18) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|GV1PR04MB517044:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0f5ec334-1502-470c-b332-4ec4edeb0e1c
request-id: 712586d1-19bc-4d0d-575c-08df57576e1e
X-MS-Office365-Filtering-Correlation-Id: 712586d1-19bc-4d0d-575c-08df57576e1e
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|11063799006|56012099006|4143699003|5023799004|6133799003|3023799007|22082099003|18002099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|10067099003|261021121427099003|261009223027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	He3XFRJ2hGjRrhhY+OR5GmOtXoXATerKscF5n578W8lWtM8NVa6lWuAvKJh+U+S56pvvmjH6iHzHrqqm8Xlg1M+7ES02bW/1sSKxrBlapITHW085O1kt7NeKGnRv7/iDb5qVoqCIUr1CG7iglWrRtnirK29BDIZwuyPgg7Z+HIRcbQqaKXuBL3DpqT9UlJIzFXgKNpEFJahL6te/Rc0Oubg7udAp5BUCO7ZG3O+cBj6FXJurdrJxoWHpSjp5UzO9O63xjS01EfYrC+NKpyfXsvUlgQ+9fTJn2sz+1zWYtOd5qtkCG1Wu63odUG4JhUVvXaMUw04oiZ8/883rVwQb1pCUStsIQ/knUbS1sXh7wBzBB8ESS3yzqtplAi/Fxrq3FEROwVhonPxFvdSszfiVM4yWTY1+RKNsT260nLT2vnuPWCsGJ6uUzaEjlHE7mqMp4jFQjgOtLjK4geZ55uH27Gzh9aOicmBSZJEQxsRZKvCw4ioAWEFFgae3A9OaO65CTFW02wQgRjffOhnpz3BXko4kISaJ6FUryldlKStROzPUf7s0EmHaoucMOGauv653a7hG+Uzm9vq6zGgggztpSrgcpUfn4JRapUbP94urL6X4gHU74od2JNyDImkbT30KA3Smq4uiw5nvTL0CgaUVgr2MJyxTXv1nJnCjPq40qCM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(11063799006)(56012099006)(4143699003)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(10067099003)(261021121427099003)(261009223027099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1JndEUvM0hET3MrcHVMcS9XQWdRa0J6S0tBZTczTUxDTGtRTXB4Skl2WjBJ?=
 =?utf-8?B?R21uMi92cFh0WnZhRURUbzZQT3FYbmEzZ1NxcER3S0V0Yk42RGlobHNDSnFQ?=
 =?utf-8?B?cytrNURUZDZnWFlNWlVkQ1N3bG5KYVN4RGZjSXcxVmxzOXNPTm8zNU50bmJn?=
 =?utf-8?B?eEpxd1pFaGJIRXJoQU1YVXNENW0xcjBYVG8yQTc3dTBNVEdMVHFyaVUrOXZt?=
 =?utf-8?B?Ly9xbWR4TXdkK1B1OEpJWURnUDJYdlhWN0M5Wnk3SHkxV0tmeVBHWW90eWRu?=
 =?utf-8?B?SXkzdkxqTTlFU3p3b25jVnhIdWx6NENaNm5ndUdTZW9BQmg1cnRGZnpXQjNS?=
 =?utf-8?B?Z21qVzdlYVo4cy90end4ZHRBMGx3K1cxb0pIeFJEbjhYb3RadjZZTjcweFBq?=
 =?utf-8?B?eWFDU2ZpbzhVNjFaQm5kaDhPUmJpdlVvbFlQci9nNVBWSlVDd2dTRVZpK3Ju?=
 =?utf-8?B?TGpnakJJd1FxbEdYYU9OWDNadGRDUEZFdStjQnhIREMvZjF6aXVnczJxdERs?=
 =?utf-8?B?ejE2WXFUSDJwV1J6YVZ0b0VHQzZZL01Ya1krMVBNUFZHUXJwaWw5ZWRPaUtM?=
 =?utf-8?B?MW5PdHB1WFFwc0lvV2taODU5VjFYbFlzTzUvbFMrcE0rK1F1ajFKcTdhNGJW?=
 =?utf-8?B?eWdQUVd3Sk4rS2ZTT3VoUTY2UlpldWtWOThsZzdCcjdubjlSN1ZzWGIvZmNG?=
 =?utf-8?B?bElodTJzZmlsVkVJNXF2OUtrcUxiZDhNVE9JRThneGlDZHRBS0U5aUh3R01M?=
 =?utf-8?B?KzJxZjZaN2ZILzFZeU13eTBtMEMwUTBPUU5VeEJocGs3WUlIYWZmNnhmQlp6?=
 =?utf-8?B?RWRiakw3UGF0M0xVbHM0Y1pwZzVPczdHUDNPVUtZWklCb2c3ZG5iTjZNUGFp?=
 =?utf-8?B?UEV0cXBzQTJRUVI5MnRyb3YzY1hpVFlJWGlGdkdCaWlIREJnYS83SWJhYzlB?=
 =?utf-8?B?VTEwV1JFMDBjSmYzdlIxellHVjhjL0Z6dmFWalIwRk5jbjM1Ykx1MFZIZGtC?=
 =?utf-8?B?SFVxd2JOQW1iOHZ3M1l3RGdZeFV5eWVxbVM1c2ZISUlRWUhjc3Y1QzJ4WVVh?=
 =?utf-8?B?NkFDbWJFNkFkTDBMN2xJYmMzd05tQWxVTGxYaTZlcVUyaXBpMUpIbXJWaTBR?=
 =?utf-8?B?R0I2d2J0MGc3SVhOaHJvYXFrWjR5RTNNQXQvdmhjT3hNUm9mU2lSVGplUWU2?=
 =?utf-8?B?ZjVmTTY5QnNnTi84ckVDcmNCTmxQVXk0ejdOWC9YdGR6MVJCbFA5V0grZVJD?=
 =?utf-8?B?VTJ0dGZ1ZE1GdWtLNmFyVzQxbUFnOE5uWlc0ZUpYRHVBZDhpdDlDWEZFd0E2?=
 =?utf-8?B?cWU4WG9qUGZNNCtEblpaNWtGNTkxUEhjb0gxQ2Yyem1TYmxxYXFVZDRQUCtW?=
 =?utf-8?B?QXZrUzhLZS8yTTZZRGJTTUZGSEtKbUdUY1lWYlMwTTBsRm51SkwvdnhMN0lK?=
 =?utf-8?B?V2hORmNCa3pxUVZxdFduZlo4anVIdmExdXpESVRKVS80dmdMNW1vK0xLeHBt?=
 =?utf-8?B?V2FDVVVTUExYajFBTWRKd01MTi91UEdFY0c2NTAvQzhJeTVGRTJLb2xEb3Yz?=
 =?utf-8?B?WGdlY3RqN1VUclRlUCtkQldHNGxDTVVDNGpYMnJNL3p5azRNSElITmNzR01U?=
 =?utf-8?B?OUJwcDcyNVg3eXhpenlPbnRHQ2NENXZ0Z2ljUmkrZWdSY1RjYk9iZFhKa0hY?=
 =?utf-8?B?TENnQlZsNWZuMXFaZlJSUDRIb21mc0R1OEduOEUzVGJiRWJQTmg3RWtJeG9h?=
 =?utf-8?B?SEFLRTVtbXZ4aEtUT0YvRW5mZWtNWUxNOHNMWk9vbWdtVDg0WDF0SDl1eVVj?=
 =?utf-8?B?TVNDRVJJQjlvanR0MFAxTi9RcSs4RnB5MFdhQ25ndXBYdkU4YlhMU0VaWnow?=
 =?utf-8?B?R0dlOWFZMnhRU2dvQkdkVEl2T2plU0FBdkx0bkFQdG9oVFMxN2VBT0s0YSta?=
 =?utf-8?B?bFdGdXUyaDh5SDFPMVJIa2hCZTFHTDVVaFlSZlZoMmZQR2IrSW1kbHZIRzkv?=
 =?utf-8?B?ZXh1ZDBSUVZLQ2o4K2hNMXQ2NGpKUElKMkxVVzhBRXNpS3Q4LzBIRS83UFBy?=
 =?utf-8?B?NlRpdko3a3pZSHlUNndBZ1RIcGFkTW82ejRQNFdMS0Yvc3k5cDNPMnVWVm1x?=
 =?utf-8?B?b095Szlhc0srT1FBNzB3RFE1akU5cWN5SlNXa0E2ZlRPdEJ2WGxUSGE0MWJC?=
 =?utf-8?B?cTdyTWQ0MXRRenBuWWFtaWtpcGQrL09ERUZDWFp5TnZBNFpPa0tQc1NLKytE?=
 =?utf-8?B?S3BsbTlHN2xjbnpCZUJpU2VMaXJIMG5vRTYzNTBSazRPRmtXenJlZEpiZFJu?=
 =?utf-8?B?RktFVFliNzJYNXZLYklMMjBUZU1BdTU3cnh5R0FrbVkwMUk2VUpsQT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 712586d1-19bc-4d0d-575c-08df57576e1e
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:21:53.2590
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MeQPzqP0PcG4ONHXBXl7Iv9mgnxJfIkTYqOrTjBxsfSpAlodMvtLjpG5QCkULm5N2UKb9Z33zuXerjA3vUZQVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB517044

On 12/4/2026 11:03 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ufs: s32n7: core clock validation deferred to ignored
>    PRE_CHANGE callback
> - [Medium] ufs: s32n7: missing rx_ack handshake poll and RMW on M-PHY CR
>    registers
> --
> 
> commit 71fbee8676eb46720c3c097be12d5179f583c74a
> Author: Larisa Grigore <larisa.grigore@oss.nxp.com>
> 
> ufs: s32n7: Add NXP S32N79 UFS host controller driver
> 
> This patch adds a platform UFS host controller driver for the NXP S32N79
> SoC built on top of the UFSHCD DWC and platform glue.
> 
>> diff --git a/drivers/ufs/host/ufs-nxp-s32n7.c b/drivers/ufs/host/ufs-nxp-s32n7.c
>> new file mode 100644
>> index 0000000000000..8d73a7179d992
>> --- /dev/null
>> +++ b/drivers/ufs/host/ufs-nxp-s32n7.c
>> @@ -0,0 +1,546 @@
> 
> [ ... ]
> 
>> +static int ufs_s32n7_configure_clocks(struct ufs_hba *hba)
>> +{
>> +	struct s32n7_ufs *ufs = ufshcd_get_variant(hba);
>> +	struct device *dev = hba->dev;
>> +	struct ufs_clk_info *clki;
>> +	unsigned long clk_rate = 0;
>> +	unsigned long one_us_tick;
>> +
>> +	/*
>> +	 * The core reference clock is managed by the UFS core (it is listed in
>> +	 * the DT via clock-names as a fixed rate clock and added to
>> +	 * hba->clk_list_head). Read its rate from there to derive
>> +	 * ONE_US_TICK/HCLKDIV.
>> +	 */
>> +	list_for_each_entry(clki, &hba->clk_list_head, list) {
>> +		if (!IS_ERR_OR_NULL(clki->clk) &&
>> +		    !strcmp(clki->name, "core")) {
>> +			clk_rate = clk_get_rate(clki->clk);
>> +			break;
>> +		}
>> +	}
>> +
>> +	if (!clk_rate) {
>> +		dev_err(dev, "Failed to get valid clock rate.\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	one_us_tick = clk_rate / USEC_PER_SEC;
>> +	if (one_us_tick == 0 || one_us_tick > MAX_VALID_ONE_US_TICK) {
>> +		dev_err(dev, "Invalid one_us_tick value: %lu (clk_rate: %lu Hz).\n",
>> +			one_us_tick, clk_rate);
>> +		return -EINVAL;
>> +	}
> 
> [Severity: Medium]
> Can an invalid or missing "core" clock slip past probe when validated here?
> 
> ufs_s32n7_configure_clocks() only runs from
> ufs_s32n7_link_startup_pre_change(), and ufshcd_link_startup() ignores the
> return value of ufshcd_vops_link_startup_notify(hba, PRE_CHANGE) before
> calling ufshcd_dme_link_startup().
> 
> If the DT omits the "core" clock or reports an out-of-range rate, returning
> -EINVAL skips SCM_ONE_US_TICK, DWC_UFS_REG_HCLKDIV, PHY reset, and M-PHY
> calibration, yet link startup still runs and can silently succeed if
> firmware left the PHY active.
> 
> Validating and caching one_us_tick in ufs_s32n7_init() (whose return value
> aborts probe in ufshcd_hba_init()) while keeping the register writes in
> ufs_s32n7_link_startup_pre_change() would reject bad clock setups cleanly.
> 

Agree, will be moved in ufs_s32n7_init() in v13.

> [ ... ]
> 
>> +static int ufs_s32n7_pwr_change_pre_change(struct ufs_hba *hba,
>> +					   const struct ufs_pa_layer_attr *pwr)
>> +{
>> +	/*
>> +	 * RX rate-select override sequence: assert the override, then deassert
>> +	 * the value, then drop the override enable so normal operation resumes.
>> +	 */
>> +	static const struct s32n7_phy_reg pwr_change_phy_regs[] = {
>> +		{ RX_OVRD_IN_1(0), MPHY_RX_OVRD_EN | MPHY_RX_OVRD_VAL },
>> +		{ RX_OVRD_IN_1(1), MPHY_RX_OVRD_EN | MPHY_RX_OVRD_VAL },
>> +		{ RX_OVRD_IN_1(0), MPHY_RX_OVRD_EN },
>> +		{ RX_OVRD_IN_1(1), MPHY_RX_OVRD_EN },
>> +		{ RX_OVRD_IN_1(0), 0x0 },
>> +		{ RX_OVRD_IN_1(1), 0x0 },
>> +	};
> 
> [Severity: Medium]
> Can writing RX_OVRD_IN_1 back-to-back without polling RX_PCS_OUT break the
> RX rate-select handshake during HS power mode changes?
> 
> If the M-PHY RX PCS has not asserted rx_ack (MPHY_RX_ACK_MASK in
> RX_PCS_OUT) before MPHY_RX_OVRD_VAL is cleared, or deasserted it before
> MPHY_RX_OVRD_EN is dropped, the 4-phase rx_req/rx_ack handshake is
> violated and the HS rate change can fail or leave RX PCS wedged.
> 
> In drivers/ufs/host/ufs-amd-versal2.c, ufs_versal2_phy_ratesel() operates
> on the same shared RX_OVRD_IN_1 and RX_PCS_OUT registers using
> read-modify-write and polling MPHY_RX_ACK_MASK for 1 and then 0.
> 

I will move ufs_versal2_phy_ratesel() into ufshcd-dwc and use it in the 
S32N7 driver.

> Raw writes to RX_OVRD_IN_1 here, FAST_FLAGS in s32n79_calib_mphy_disabled[],
> and FW_CALIB_CCFG in s32n79_calib_mphy_enabled[] also clear all other bits
> in those 16-bit CR registers instead of preserving reset or ROM defaults
> with read-modify-write as ufs_versal2_setup_phy() does.
> 

FAST_FLAGS and the RX_DAC_CTRL* registers are programmed with the full 
values mandated by the S32N79 M-PHY integration sequence, so a full 
write is intended there.
RAWAONLANEN_DIG_FW_CALIB_CONFIG is likewise documented in the S32N79 
reference manual as a single FW_CALIB[15:0] field ("Generic FW 
Calibration configurations") with no individually defined bits, so the 
driver programs the complete 0x0100 value from the validated NXP M-PHY 
initialization sequence.

Best regards,
Larisa
