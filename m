Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373352;
	b=4fdo89GMWJfygmikMHIkkpf+W09/EFKgxSlZ+qEv02XsPkqqpzXQAk56OKw0PixfkAO+
	 Q5ku7W+oi+XgllK0WRojZ9uuLaxY2RJYdavXFtbltNt6+mUoqh9lgrfV1X9nWljO51bC/
	 I231ztmUMVKdNBmElnjSmZyfu4+rtlLN3KAbMc3e6zYqlbGfP6tazkPKQVD3as654/Qkk
	 vnlNXqUS5+PKz6jSslnO0Z6a8jiihxhxFnqzGqido4yIJnHaQB42fYmuLNDMMRyisAjcG
	 pxYCIJssWWe2sfg3TuOFwfEdrlpyaZA+Yhd9j09T+OoSw6o1I77TCdMYRSjbqYSVqAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373352;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=lp79PyTlN6ly3yiJb8actsEt/E3LciHwrY5HAotTb5A=;
	b=aha1S8vEh2Ke8qpkeNSdpsuFVSkRhax+y+lHwKs9QEquhWH2ojoGXpOhjGv/hGpMsLoO
	 xpPNhyA3h2c9gIHzkTPOHwSGoeC/raeCHof0HVOJ4KSwHhOCo+1Df54P4430vbDlUv5fw
	 6RGKC7U725uRqAwBw1S8YsTynLmyGA3I0ubSFMXXsAxi1IS9j2cvNklVpDLT9DmANv1mH
	 RZHnSNsxJc4QhgpmaUgKgNgxpymqYNGGdc71gATiXL3ul0OpxAlj2aYNEGjbGzLXIuK4e
	 PD6vqxwMCjfvOonbUuJzt7okOrW9K6/0bEN8zmrLA9mu8jpMsSzL3w0df3XKK4gKPAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cgCRG9Ql;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013064.outbound.protection.outlook.com [40.107.159.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1660D606A696;
	Fri,  4 Dec 2026 08:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1660D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cgCRG9Ql
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RzzF/LDPrCunjEa6TRCsNH/2E7kVcW+193/09EgVbDzMzJL1Wur49MRcV7+UliDQRGmbu4USRBSXIVCaVurGSuPLiigyWMZHyG51ZRZKJFG35usuHxplvB3fUJfOBud1Wqil7bckTC4FK2xKrXiselFCMFbOFIpShC3xqsUTX4TXXyDzxLGUAqAuQV4mupuZQGEmMUi6zisYU92HsP6GHaJmRhHB4S8dE5QnQGoIAQgrLQ/4rnnTlzyE2Ni3fPs64h4+147m/UFtbveHii7h0m2M8ID0NZNUhNSUpSU3rC4CUo/aLuiLqFHMm76jQHKyJ9z7S4aed1KKobLvoB84uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lp79PyTlN6ly3yiJb8actsEt/E3LciHwrY5HAotTb5A=;
 b=h3T+9tvkTmMsBuV10AWQ4uEmBVGzxUBDwCZUA7oJOJ/JAGy/xH4byDM9q8BTdGhNZL4ZYDzgmwQO25QhaTNjnvRhutk1VganpGLm6z530pEPCq1aMT93Zru4IIHrSBgVcJQ+hCP664bi/6mu+VMzXjapZUT8P+miIp58RYhegeEg4iC6FZK5+9+dE0Q5lEeeWLuqVHDpi5Pc+ZmY7sIz1OLj6pygoyG98jZhA2YC7zOPCIZvZ3bQWtxrR53i87P1PvIWyyDld913iYauGmeft3TpIt6d7ndQ3yH+66mjhM6d5SQD9FNT/XFs2djJUuIy+aYf7ga83PY11aeN76itBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lp79PyTlN6ly3yiJb8actsEt/E3LciHwrY5HAotTb5A=;
 b=cgCRG9QlDOvIMj7MPI/NO600uaQ55XvimGXfuBnhnCf09pcJihMsNFulAkB+OVZwj2imr7cFggeZ73f6pgA+42DBTNwFTuD0n4ye9nR11Wgvh/xEMsSkRJudvEnXSlix98UB/eNdYVTLRfZzEbExEAj433wlFtMH70omwI05nkAky56QFDOBhLCqQme7FapRQvHtG5iadfVE1z2m68e144fMAAbC5yIFSMnX2kRWf9x4PAIvo9BUQtNvrLA8Jhn6bWKT1iKPyYJsmZyw8Lc3ce0W/Vy3R6p5bUa+v5XDBUGvX9+4w5hZvR2WKxzBQzIVxEC5MKbEZz8VY23VL5QS2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by DU0PR04MB9670.eurprd04.prod.outlook.com
 (2603:10a6:10:31e::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:35:49 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:49 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:11 +0100
Subject: [PATCH v12 02/14] ufs: dwc: Return a negative error if the link is
 down
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-2-4cf32fc871a0@oss.nxp.com>
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
In-Reply-To: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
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
 aruizrui@redhat.com, echanude@redhat.com, clizzi@redhat.com, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373340; l=1730;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=3iqhyDqtSmMHTy7iRVwvJKugbIlnKe/5rACzitf/+kM=;
 b=f+M9/10oL2HzMuZuSCR7YjarVOIctdrxDRqe9lk/VFnaUR4ppCDnANjiOsT8YuEHbZa45e2gf
 nHUkOz5nV2dBrjIQ2kfHxCYeR1gBadWIIYmQfLD9Ra0otmbcTj30/wl
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0034.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::13) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|DU0PR04MB9670:EE_
X-MS-Office365-Filtering-Correlation-Id: 85fcd33b-ae65-4858-b3ec-08df51e19913
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|7416014|18002099003|22082099003|921020|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
 4uxggjXTRemUnRDA5llVhLcjm5B3Ibyy0VnXWRuaB05rnn+MyyWc9RVzEykhLI7KO6knh8WdZWqJEIWrMM0+5Jw4azSaRHbSELyFU6+OezsiOJL95vWDYbrimuxh/c0RxVGGUB6FTJL1KkyogHvamJS1OOgrtB16PH8U5xNMliyKHE3XIBnTfjpJmfqtgyNhuculvpTmAR1+f5Wf1SZIw1HUHpaSssHKngahaVW5rd9x4A85VPhMLcgPFKSfu96WxgdLOS1nQTq8yDpnDLfWnbZpxjfaQe6Mnw/fePxEzVMR39fnnVae5LXtrM1SAlcWX+zTroudAAwysqmzbO2+RLM7LiQej2B3n3Zt2k9WHRgzb4JQLD5r2nYpuaYQ+7HbEqxOUx2gx1W+9XDRVcfK854XDZ2gZPage77I6sCoyqhA/ahAhx5J3SLFuhugjSMfQonjMIPmUSfvemD27E4QYRZPg+zl5QTl56JfJt456v3kxBnXdiLQLL+ScC2Qr3zAlB1UIxGmrCI3TV2X1olNDYHo9zLY+4pXL2NdWU5m5qna4FCRsCpHflJdDBuhSxCUKhhlDgfXXWLE1DVBvzR6YyEnDNGs3/TA0WO3uWJbIM4Dg4VKZexyFPgnpWqocUB3XHjc5vilX7WsohslWPIUit3pkpwpQEhYR+xX1WGQSZ6VHUP5+5IakReDnM5/NZBGkuE303aWOfn7aIB+3FgfMA==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2PR04MB12558.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?dmtyejV2Zi9vU2pZOFlqY0FZVmVaNW1HRGFqQW42WnVPS1NxbmFKZFJsbHQz?=
 =?utf-8?B?Y05YYlhSY3VSV0srTHFEUjFVYjFGWDVsTmtwcTNiS3czYXBjRzhjTDJWa2pm?=
 =?utf-8?B?S1JmNjUyRTlEaldqOVcxcDdJR1F5Q3ltbFFOS2JVbUR4aFA0RjA4ay84MERZ?=
 =?utf-8?B?ZEcyNCsxclBDWnBLMFRZK25ZdC9XanpCMndBU2swL2tjN0VNUGJKZW9Ua0Z5?=
 =?utf-8?B?cVZpUnlsVlNKMXVyMmRoc2tWSU1HenlMK0hmb0Zhd2VON3JIbDloSUsyTFZL?=
 =?utf-8?B?RHdXbWlQSDhZaEVBcU9EMVNCYzRQbGJkcS9pdlFsdStkaG51REtPNUQyb3Bi?=
 =?utf-8?B?Yi9YU1N2UEVFZFZGYm5MbmtEWFNTY3BibTluNlBUZkZaa3hLSS9qb1BWd1Ev?=
 =?utf-8?B?UWo1MFMzdFVRbXF0R2I5OXNiOUdGUFJvZ1Z0eFVua1M0TG9reGQ3RkhCTjdC?=
 =?utf-8?B?ZmxaWEpkWE9iQ0dxeWt6QTBFRkNreVI3Q2Zybnp4S1pZYUtjV0lIN3YrdW9k?=
 =?utf-8?B?RHJrZW90cWgwK252T1dXNHhLWXZSa09aNzZLWUxmY2VYUWtnMHgrTVhGYmNm?=
 =?utf-8?B?cCtMdFkwZk5QU3N3NHhhRkhPQ1pXL1R0MVpVZzNnSjNxT205YkhLY3l1QWI0?=
 =?utf-8?B?Q243MFVVeUNydW9wR0lTWG1pZGorUnBTSkw2SHk1Z1VJeEs1RlBKK3U3S0lu?=
 =?utf-8?B?N2wxZDU4dkRDbGIzeDU1UE4raXYxMTg0MFlmMU04bXNmc3YzeEQwUEtYUGh0?=
 =?utf-8?B?OU1TZW5sK21Sd1ZiMEFTNlZWb0ZDUnNHWG0zaFQzY1RFZ3piMmVLditoNVp1?=
 =?utf-8?B?R21vbjlyM0ZhYU5uNzlja3QwV25HQ0lVUXN5ZlNzVjFIQnd6ejgzMk5uTlhh?=
 =?utf-8?B?N2lzdG1nbVhEQWZMRkp4eWxKR3I3eFFjdDJhU1RhQjJUM2JqTnIzQ1FVY2NT?=
 =?utf-8?B?dERZV202UStSdlJhY1BaS3BrUUt2elNNWklWR3BaWlFnVyt3cDk3TUtUY00y?=
 =?utf-8?B?ODBEMVlDdmVsRUpJbU5uekJvOGJTOStVMS9HTEhsWk9zSEJJUlowdGtiS2g5?=
 =?utf-8?B?cVNtSkx3MTFMdFBBYksxcHVIcWVDQUc5Q1dXZzBWT0hsc3Z6Vyt3ckUxNGxR?=
 =?utf-8?B?RWpoTHBNb0JYYmM2TGgzbnppT0JHZTBNSWZIK0NJRVpJSjhsMGJ6cmhKUmV4?=
 =?utf-8?B?c0ZQWjVJMThlR21vWlIydnFCVTk1a3hQdmlIZFNrVkZ5MjBBeWI5YTdOb0dQ?=
 =?utf-8?B?SnNTYjVjeURGTkYxYk8xWG5HWnlSNzRDTGxNRXBpcS9CSFhrbnRJMGo1aXRS?=
 =?utf-8?B?MXNQTzhDajJmTzBaSEVWWE9TZDBPU3JuSjRGUXExRXY1dks2aExTUXJGcC9j?=
 =?utf-8?B?dlUvcjBOM1NXaHJFY2RzWVQ0aVBMcDJIejV2cUJCUXpGS3Z4akdJUkwwSzZI?=
 =?utf-8?B?Sk5TbnpEWUlOWSt6NzN1SjNwN3ArRnlLSVpVYlMzeGpzaGw4ZHZWNXZNYVlW?=
 =?utf-8?B?OVphdEo3TnhScG5xQ3pHQUQ0OGVTQXZsNVBxNjIzcFVXRXhqUy9BaEd3SXBv?=
 =?utf-8?B?a2ZHM1FKREtHdkJXdjJrWHE2VDBCNmROdVQyQ2ZSUDIvM3d3U3Fua1FZSTlt?=
 =?utf-8?B?SDkvenVsNFpUVFl1U2VDNXpSMG1yeSszWU9ZaHIyUms0d1ROT1d3Y3dkcmM1?=
 =?utf-8?B?SDc4aityY1pyOFVOVWo3VEhOQWt2Q1lXNFVJK28raVZrV3E2dGFLb1dib09j?=
 =?utf-8?B?NEJzRUV5Z1p3Z25PbmFtOHRhNEVmaENxMjVVdzkzeXZoSHNlQXVWdkhnVVVn?=
 =?utf-8?B?SFlNcmJrZ0NUK0VVRXVXK2dlYmdSTFRNRCtueERsMTY0TTIvMVMxTWg4YjZP?=
 =?utf-8?B?b29iTVp0NnRoemxNb2pZcm9rQzN3c2x5dHRBLy9OVVVvY0svWGFIVGcrOUFV?=
 =?utf-8?B?OU1DUHdUdDBsanp5dEN1d1FlUEIwN3FqeFo1aFRpMXRhOVRqMmtwcFlkWmVh?=
 =?utf-8?B?aWNZTVFyQ016aVptUUxWVjVtU3I5UllKYVBJaUs4VGgreHFuNm8vUElJQ3VP?=
 =?utf-8?B?THN6VUt2dnk2OEVjS3NubUl2YVFTcUlwcDFXZ3dYQVllS2E1Q2dNL1pFNTQv?=
 =?utf-8?B?dmZpd1hLb2VuREMwdUdDR2F1a2NsZ05FWGQ0R0Z1NW5UWUM3TWJ0V3Q1TzBN?=
 =?utf-8?B?cjNTVWJ5ZHpDb2p2eGdwSmNGVHVXckhWZjBNak5sSmh5bHNUU3FXMktGOVAy?=
 =?utf-8?B?WlU0cnhOMDlWWVBYMUxUZDIvaU44UlJMT3lNb1gvQ1JaYjZ1eW5GbmtVR0RQ?=
 =?utf-8?B?ZTN3Qkkzd3NFRjRPdWEySEh0NGE5cFhVNm5LaWhpYUt4NkkwSktjb3FnNmo3?=
 =?utf-8?Q?Ypmcq2g4TXec9zrU=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85fcd33b-ae65-4858-b3ec-08df51e19913
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:48.8463
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h+W62arSy5UrqZ7p5dFDGIYVFDhj0f3clqizZ+8GL5jHNHGRF8p94g3b180685nnSNvXNUylwPm86dX2G2myAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9670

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

