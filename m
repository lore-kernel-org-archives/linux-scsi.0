Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939311;
	b=kEAPY6DAbZ63AJejnsBg0Za/V3vILRaNhjB1hLdtZFsC1EaBZSqWrsqstKlG+Ei8x0X3
	 JEKxoAT6zRpo3PR716tUxgJBoR8lkqFpAi2B9sjvBtCcYQ+jM0AhDuvLmOwYije/4dNMc
	 ht/6CNn006E23RiqREaaW4qkJlGtaihhL1H8xkVqraTTPvvRxk/E9xjUH7hfGeYgr3+Wm
	 qgSlMMZceMrLxH6EV4zIEzvSA+3PirDVuxiWJ2lrMRBvs0DZ5HCZ0AVcrIHdEK5hVBqod
	 qjfwbKCRQNV9r3kT89YqYmV1yyaovV49CXFWYVMxUVyWJTP72hfE2lDLFkSUojnutHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939311;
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
	bh=d2UT5X9KxFetuKyIZIuJSTGeaV5e3p/JoxLTsRV7aYg=;
	b=WPUeydPnI+yj1JgIEzzAWWROi8opxt7UjQYHp/ZWcgWlRXsGnHtTBJn2SsmeAiVVhnC3
	 lBf6erEcBc/mXx6YHMX0UezKIEzacdJAUqIaEvGY0Gg3LS8nLcAozYgtMSfGs+t6SQinB
	 ZI9bDr7YHhmstElSSdYUuPtYUoll4W3LjnOoCqdmTDSk9yfvjH5eKtevgOMeC5mLyNyh2
	 3v69GROn+oNwnCVGx+nfV31T1wqqGe5JRMGtOuoB0WEK1gZBNgy7qD/ZMn/e6VcFrTwUz
	 /20oNzjWjRKyt9F5vVpybNJVr7R8T+txtzg91dZkgrOYYHHjRrLwWs5xfoVmkQ/s0lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NUPy5+nc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013019.outbound.protection.outlook.com [40.107.159.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB5E606A333;
	Tue, 22 Dec 2026 11:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB5E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NUPy5+nc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jTTrvAe6/zVeTaR03SZC855Jqfa8VVf9Au1JQXE7H9+XZttdW3f823OOvbA4dda8O5LUtQIscfBU0ZowviKGpkapbrppR0ulwV8MuP7G6grJYtgBSKcKHyYXC56nnInFmaQE1PBrWHnAfruG9Aud+QA+hceTaQ1x/UYu5IUGIJIpfUdRWUBUFFe7k0UdAO4Z3ZiyoKVsGucG2LqdBlR2Vv8nmmdSWr0FL+bMB75qgCzsJU6N8+Ujs1caBI2CJN4vZrkfli08U9RIrbEUwTk2UtvPpHaOMLUJG6/nXSdhyTtNqCGnEgaBdhq1lUQZEjF7RmomgnMHaxkmXxI3A22hUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d2UT5X9KxFetuKyIZIuJSTGeaV5e3p/JoxLTsRV7aYg=;
 b=G0dcg4ACAwN7VfcyuEHdNIyFeHKSMbIdzwC6CYGDHMN5GhsL4KEoL2zCY9GBFOKNahUBpCXzRYQMpBWeqerDkfJCpAvudyfWyNtKKLGiPI7xKYLX2Lg+q0LsVGrm4UkIp7DLwPAn9vDteFDkYEaqY4KVeVt5uhdsXID0qnNHPztu+hv16KhL7rkfkPF1wIzuo19I3T3ftfYS3sQzUfBS9vL6UdIepEz/a5SGfUHr45+qeLHWG4k4hguoG6LKi9AeKHB5qgJzP4exIGBYSs4AjLrb+MJHHqDZWH3GSyw0yqwkowJ22x9e9S2E/98zy9UQb/C4L54KC7345sywxLek/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d2UT5X9KxFetuKyIZIuJSTGeaV5e3p/JoxLTsRV7aYg=;
 b=NUPy5+ncauSm1TnKrTvcAZ7qx6bay3cDtLA1hC99o3KkSs9492fFz2fajWCS+xtMP6xujQ8EzLiWXPCq6x4DzKpTO1uS7CuQ6CZxqz9HXKFy16TrWKDPRp3qHYJAN0BY9+BIst7oVJVXjTh2JlpIxTFVmb0sR1VF+hLVGAX3DkLxfsqe0Hb0xi4JU3+SijSMUEo9IxjGJwRoT5AyzelGdCCgjCIMtsNOY3fJx4Buh2iD2wBZIrluYFBIErMxmqsOUpIBY70ITGjZR1H8gFrlhxyMOZJTRkEb6SZ1vxs4+2SCNHn0Px6EfqENZVWg/4FFdV6gw5APdRY+evYhEbgXng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by AM7PR04MB6917.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:05 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:05 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:58 +0100
Subject: [PATCH v14 08/15] ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by
 offset
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-8-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939276; l=1211;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=A+8jB8Z3FGKJcy0nR8AYepy28x5jm+bxfjvMWEdGtRY=;
 b=o8wkgZkFpjI5Zm0qf2ndpJkCYUTa8fqSfmcUByF5VY6oMB1Z5wMiODwZ6BkRE5OivqwKcpR/6
 iHXnNqcLpbhAsmVOHjtq2v5TwMxXMJqWm6QTupoOzlhCkZXlAKWETPV
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P191CA0032.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:657::21) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|AM7PR04MB6917:EE_
X-MS-PublicTrafficType: Email
client-request-id: c0026aaa-8c00-4ec2-865f-d3e95799f2d3
request-id: c34cf330-aad3-4c46-b337-08df601fa01f
X-MS-Office365-Filtering-Correlation-Id: c34cf330-aad3-4c46-b337-08df601fa01f
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|366016|1800799024|376014|7416014|23010399003|56012099006|11063799006|921020|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
 9z1n3XU9I6JP/xs+YSwM+RXh5OPyDc5RY8voygkaB//TaM3ip+2f8pjaO0i435GccBLOCztls5fsHuoC6f5dBJD+RrmZag9HAj858VKF7Nn31zyfwNEtmJTu0EpFPXnUOMk3O7C56rlT71v3SJC++ClEFh2IM8c48sQ5BwVu4gUiICUv5b0RD68clYdUwWeF5vt+BIMEWorfAt0xMX/qAkxa54vKSy8+czC1E6puxnQXRZjWxfaoYTmhjzlcMD9GwgSvDBP7ZhHvUt4kMmnz7njbtmB/0CfXqTbx11NAO53M+UHXXZXkEtfDZhPguL/8l8s0bVGmDjGni8yZbHw0GQ9TqeDnDcYc69bHG4XXv6FzonMsdq+JZcoiTZP3ZNKeexHapgtM99If6aoWL3qK/seVZUqls2RGqauDNHRER2aqkZOZ5ZXZEGbfZBgk4QWi9KE5jZnY6F94OgpntMB36CN3SLC9IxlbRpS3DfzQomHyRb4F+wJz2b1vqouJrzF9BP3shANf5RaArFSqetmcrfB7JVaqJr+YPKY61SP/+36jnofUDKMCFCdW76RZWk1CfnuV/wcedsfkrUR6X769KOTSz0oQIkEwkv4W56iTHGyiYtJYRkVo9pGNSF4msMmE9Q12ropW3KoefPcr+PYmFGylY8KnGq5TX+VQ+oiUhfHx5CRBA1+a/mi2lEUChfKkpKiwpKF4bhssxss401qWVg==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(376014)(7416014)(23010399003)(56012099006)(11063799006)(921020)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZHB3QTJITVdCUFVneDRlZ09haVFVSlhaZTY5OWlWNHR3TTBqOVFFb2xqWHVk?=
 =?utf-8?B?ZU1GSFdxejAvZGpJMGJyRDNOUDdpTEpRRDd5NkVGRUM2cFpNUFMxOTRvUFFK?=
 =?utf-8?B?WktKTHNZS2kycUdjT2VORWlESlBCQUNuTGs5ZGViM3NMNFZUWTYvZWhjUlJ6?=
 =?utf-8?B?cms3OEV0VlFYQnB6R1dNSU9lcXF4NTJmQjUwK2Y3b1l3V2dQU2dGVFB0Q3Jt?=
 =?utf-8?B?SjdxZS9IMHhGZjFGZjZmSkJBVDdsbmlVaW0wbkM2ZnlXalgraTBwd3VTbVhU?=
 =?utf-8?B?Q1ZOdHgrSzc4SFdjOEpEV3ZuMWI1ak1QeXBVVjhJQzBDaE1zSXVla2p3ZTgx?=
 =?utf-8?B?ZmJ5US9kZWpxbEEwTy9Od0JTTEtad2pxbTZBZmhGSEpuTDlBcFpqdk9qNC9q?=
 =?utf-8?B?bnE2OWt4bmhGUk53Vng2OERSQm0wMThCWTFoRlcrK0s2TlNldXdLcWkzUlJM?=
 =?utf-8?B?Q3JPN0JnTkxkZU5CcVJOWjhRa0N0aDNLdFBBeU5saEFvSDRVYmhHV0RyYkJh?=
 =?utf-8?B?dHFnL01iZ1lVUzd2VE9SZ0lkV24vcWpvU2ZJbXZReC9GU1d4YWdVditNL1Y4?=
 =?utf-8?B?TTN3akVMZElPZFpubE9kbUF0Z3FidG5oby91emczVUQ1YzhTM2MveGh2S29Q?=
 =?utf-8?B?QmRNVTViTFVHWGpOc0pnYWhaSG1PN0pqNFhxd2xWckFhSGlUS3VwOEJjSDVp?=
 =?utf-8?B?QTBBb3pGWHNxbUovOGpJNEU1d3hjZVAwNDU5cGJQYVJqRXRDSVRBOStXT3JF?=
 =?utf-8?B?aGZIb1NHMGkwRmdmcXZIckQwOVpzOVlSY0hpUzNDdW1VWkhUQ292K3duR0hU?=
 =?utf-8?B?anpuQzAzZEFOajJvUVdtaERCdGpUVTUrQXpGZjJSYW9pUEpvOHRWOU40Nm4x?=
 =?utf-8?B?Z05BaUwwVmFIYi9zSDJCYWxlOUVpQ0dUY3JDcU11c2pGWDNISnhHODJkOHYx?=
 =?utf-8?B?bGVSKzZUVFZ6SnJTR0U5VFRiWDBLYTZ1WGR4eDRPeml2Tnc5Mm4yUUFpTWZr?=
 =?utf-8?B?QUZpMU9uUHNYN0lacUJkU1pwdHpCdFlmb3didVU3RUxBaEt1TjhQMUk0UEEz?=
 =?utf-8?B?eTV0T0d2Q0kzYkhoN0lIdTRKK2sxN3A4VWF0SW9ESGZWb1V1YVVnaSt5TEV1?=
 =?utf-8?B?SVU3TmgyNk9GMW90TnZvL2g4bE02T296eS9EbGpwbit2WmxLSnFoK2dEWjNS?=
 =?utf-8?B?ME9yTkxRVllUK0U0eEZrbytHa1kzeHZPdCtlL2ZTVXNNeUlLSklYTDVncWdQ?=
 =?utf-8?B?UnhIVXhxSjZSdGFHeFM0THVnWm94dDhpUStpZWtSWUQrUnN3eEV4T2NFS2M3?=
 =?utf-8?B?RmFVVHY5NHRuMFczNTdkYVdBNkRDQXlOVFlVWERMTTlKYUo3M0sxVmhtNTRK?=
 =?utf-8?B?VWtHelMvNmdOeDY2V1NqcUJIVjluVDM2UEEzK1I5TlNxYkg2ajJvaXVZYkpV?=
 =?utf-8?B?VnR2Z2VFS0xQeXJvWWZzY1JMRmlZVnFLQjkrUzBUdHpyUEJGeUw1dVBNWlUx?=
 =?utf-8?B?ZHpDbEFSOVMrYnQxdmViQmZsSlVOZVhqUmFvTXl0bEV6MjlzMWRzK29EZ0dK?=
 =?utf-8?B?cVFCNkVtWE1hZDJXQTFEd0xBbzlHMmoyRDVYcXJTUzBUYW9sQ2VXWHVibWZQ?=
 =?utf-8?B?djc4NmtGNTFWZmhzTDZuVUxBZG5JdTVBUmZkeWNBOWtyQ2tPT3IwbHB6WjN4?=
 =?utf-8?B?OWMxUmFhMm0xelNWL3NCRWdKaFRDMVU4R0N5Y0tkYnNCL09qcG8zWTA4cWRr?=
 =?utf-8?B?WTNIb3RrV25XVGRUeU5samU4N1dUcjRCdkRKZFg4bSt1bnNjZkNXeFlMVmNZ?=
 =?utf-8?B?a2RRdEt1RTdUN1NRQzRYYko0N2pVcW8yM3pDZnNadCtoUHhpMWFQZkFlTjR1?=
 =?utf-8?B?TWFNM2tkTFlCVVhrMzkyL05kaXZPM3RVM2tnUnRQSVpSd0JnV0NuWjBtR0dm?=
 =?utf-8?B?WmlhVWRiZEYvaG4rTVZEZW02TXlzRWpMQmpJTllidURiRm90SGFMSjU2U2sw?=
 =?utf-8?B?Q21LVVdjWUdZQ3BiNDZCSWlkWllVNmNHelozdFV5WU9BT1NJUHdxRUs2QlFP?=
 =?utf-8?B?a05FcDZkNVpLcnN2L3lhSElXTzk2cXF3WW9ZVlNkaDBjMFY5RUJxd0xhWEdl?=
 =?utf-8?B?bk5FVDJZWnZFOW9sMTk2ODFqZC9RRHVFbFVwUjkzZzdneUtqUGZGVDc1azdF?=
 =?utf-8?B?Y2RMbW56ZEg3cGk2ZWNJSmtWSGNQNmFoSVJtaFVVSjMyQTZiRjJKSGc3OXFz?=
 =?utf-8?B?TGFzd0xkSTdFWE5Ca3BHOFFjU3FxL1pKQ2h1anF0bVoxSUxVR3NqTXBhYW5K?=
 =?utf-8?B?cE1vdzJMWE53a0J3Z3RRclBqMWJUeE9teGF4NlJtK095SUp6Nzl1UT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c34cf330-aad3-4c46-b337-08df601fa01f
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:05.7449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IwEhE8P0kE3Mt6LGPmF4rXTH0F640onjZBLhPOdLa5u939ZkiqMaP3Tv7nMAAN3ED2VYMJIky9rF0ur3Bm3z9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB6917

The RMMI attribute defines in ufshcd-dwc.h are otherwise listed in
ascending register-offset order, but CBREFCLKCTRL2 (0x8132) and
CBCRCTRL (0x811F) were placed at the top out of order. Move them down
into their sorted position next to the other CBCREG* attributes.

Pure cleanup, no functional change.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/ufs/host/ufshcd-dwc.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 53b523ef59df..1abf2b1deac4 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -13,8 +13,6 @@
 #include <ufs/ufshcd.h>
 
 /* RMMI Attributes */
-#define CBREFCLKCTRL2		0x8132
-#define CBCRCTRL		0x811F
 #define CBC10DIRECTCONF2	0x810E
 #define CBRATESEL		0x8114
 #define CBCREGADDRLSB		0x8116
@@ -24,6 +22,8 @@
 #define CBCREGRDLSB		0x811A
 #define CBCREGRDMSB		0x811B
 #define CBCREGRDWRSEL		0x811C
+#define CBCRCTRL		0x811F
+#define CBREFCLKCTRL2		0x8132
 
 #define CBREFREFCLK_GATE_OVR_EN		BIT(7)
 

-- 
2.43.0

