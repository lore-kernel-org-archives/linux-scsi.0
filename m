Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982118;
	b=VanO7xbzx+uT/ZWHC/MAY8SvSCNuW6wj+TPn+4uPgh+4tRXV9xZeIFnUUnbwO06ognER
	 JhRVtac3rAModRsID9DwlsnV2XWMhhN8nM07dNawoeFBdqzl0VYDrsJrOVYkdWL7yt1oO
	 vaimiHfRh/McRvNKkL7J+XjRXtdUTj2AGTFprW/Z5sbsyrq9Pppn6aLbv5lDIyodP3+vL
	 U4xtk5rYO23Q3gWfjNpQnztIP4Ygi1x0gTesjCJNRMzQ+XFf6g6imJb8PgHOc/Sy4QISn
	 32VdXbj81d/zVO+YP57ClpwXFcGftsb2Z2hsEwAX+9ExGhkyPBjWsff1X/gigymQPNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982118;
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
	bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=;
	b=hvtRbXGGf8uweVBfvIvqL2q253G+s5OqqXejV7bnFvijAwMjFTUfabLaCN5l96qQ9LR0
	 xjK6dKfvGEWSlBaMG8sOWPVZJAWXtMwaq9tGCBpm8nGHyD9CzpJpN54FrHFue7CP6PGco
	 /FCXMlUkYBdyQedjqqw4ywBr8+602U82093bOqGMHB2GKO6ZB9QfxsxJ8BffwvXy2o8JQ
	 h3+es+Fq6eCVkCQyPQQtIOfbWp+VuDm9g9qLIHHgu45z+wFaKYIy3X6VzR5QewweH7jbw
	 jQDOoXQYfY7vN2cno3vIFacMAk9rRgDgP15bL8fIDSdCs1VWMCmKWfs6AJ4BdPmwUnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d99Bzdci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.65
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011065.outbound.protection.outlook.com [52.101.65.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1989C60A2602;
	Fri, 11 Dec 2026 09:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1989C60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d99Bzdci
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RviNRUzfZpErNJ4dwETo39p9UPjDLibAdbDdyKF4WpudkohzynKLJfSJ1BX1FnXjnBIy0o4MRzGUufxwwXjB+wkblk3SdT0Xo8bow0+gJUbborKVkKHBRQYe/Bo0cWh/6txLGxdm2vPPKAfknQF4bj2bZNBup1yrGC0xJ1nd1ha9HrYqRTVs17MDpxIMVqTiJs+tjxffKAZvhXdbD0bTlVzenxRT4sN6cGgGcS84dY36VGLYBVNOIpC6PVLjc5yrnsgEKxbnorz82LuOLAJ5Au6bQxhhXvJAN0c6xy4tQ8MkpD0Zie4nvFY6S5K3G+INbe/TZf7v0F3K6tUhBGdOCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=;
 b=hxAKyiQ7s5sGTEuiMBaa6zxn9d8pj8YGCYXZiuSGl25/NwrSG021VLqQI2h/jm/2bXGSKVM0MbRjhE4Tnmw0wz3uamKDeqmYV3zheTLUPnruzN7UVM1lXKPRnhBVghsVbovoRBvsbYAe1xSU0ydzBrLcoHHd4Zi54g0eImu4eIfwfHrdHl1cNmSHfL2eSIAZ9TuiHltLopJKbKgOLLkWr1blrINGFoPsNWw9rYinw1AlgPSS6fsFTdUlNr08/7cW+khoZvV/+p2nRoPKbtrkTSaN45t6zPCrsvrgXmBpeHQxoRJIRFtsJZ8ss0TUxCro9IcVYnHbeJphudOEc+sNRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a0fV6U6NJGg+fG6yQngijh6GkhZ77PM0lOgdV2Sc9EE=;
 b=d99BzdciZWO0+Wy+2OCTzern6l94Ty2lKiqsbzUDvOYoHADDr8VFev0v8VcNBwdmE9n6ifwy8Gnq2eT5iznDjfoL3QkCJS2xNklizpMDV1Qn0bPSuNzEfqwohHzI48qQQoViLPD0QXqp5PzbY30TusZJr3jBBm2Vx1IapVQU+F5LQcaJgGcaHDfjrQ9LqDtjzTm/W1d+g/udY/r9d5CoAn3pqT5zww081sI1niyUnj6EEGLOGyvMTtOAaBMt7Y//ZIiqew2+vgArq1+aakybXt2iE3vE0EUUNpQCP39HJzj1KHryCP3L4qIfvpWOa6TPwyYWn/DfgctZdnCns2m3MA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by AS4PR04MB9434.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:49 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:49 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:23 +0100
Subject: [PATCH v13 13/15] dt-bindings: ufs: Add NXP S32N79 UFS host
 controller
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-13-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=1945;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=QIvSLy77wHkf8gl64cCWY013jDD3caLhapZjNq0hoEQ=;
 b=j+IHWJr6C+YsD+ViswVaS9oLAF6y8H4+oERYJSLX4n8cq5v7ArUMI/BS7qeMwbvwx23ABCQSY
 P/7DqwPjB3MApPgCulCzLHPwDZw4EGNj2FUAbvIkO3F60tXDCp3CpnY
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AM6PR10CA0076.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::28) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|AS4PR04MB9434:EE_
X-MS-PublicTrafficType: Email
client-request-id: 22de9246-0d42-4aa0-bba9-7101afcb00d3
request-id: cf362955-309d-4dd8-e3ee-08df576afac3
X-MS-Office365-Filtering-Correlation-Id: cf362955-309d-4dd8-e3ee-08df576afac3
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|366016|23010399003|19092799006|22082099003|18002099003|921020|10067099003|261022075727099003|261009223027099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	+8Kuc2HM+4uMEvDQdaN1RZssKOMxNORqAL9Pq0mfQsKNikldu8L+vZTP7ICCF5E2WS2ITI2300kU1rmSss2yfZnuxcb8T9uODYH29RJwHbzliNT6Yh9dMW4hMQvvfqpRRYIT+ItmtGZNS1jDr5LzS0MktnJtkcEYjlcihBYqgXMgIHgID/YH+/Ex+uTH9yNBOwl2sLqfcdMHuGg8hu1QBelMMlS5BJ6F7sfVxt5OmvVmDPe5HpeuSR//qD7DqbS2v+KHR1dGArC5B5BB2pXIlgKbmlKbz7eb9KRPBdX/g04cdAOAhSUiwnr8LT4dhu0odchJ18WtP/moUo9E5XZ/fFQ/7Q8mZ2M7ZbYsCN1QGwovB9gEvOR9npQ81PeZuqf4gFPmvxFh+QMbcbF+oBzLS61R9o2Tl2y1be1VWM7BMjTQ5/F108IBspt35rDlwHSSXD40nT+a1XXh5Ni/MgQeGoQUYgcMUX8wasLW18+RkSQlP+YEoesnd8jeVm/ONJA4qqd9KSDHkBgWkYlKqZpef7J7AZZl+5AZpVraozfLFVPB9bT2djxyGkRs3RWKgCWFF7OxJ3hVsAp5bcHuOlAUavbwpGXCyffBPi2lN/aCNOauyw+ypXBCKVzq/1WvqzI49tnLTl41RMgfvhk9jGZp8XRJ8PPudVKWJvpSvJAkUPg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(366016)(23010399003)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y1psd2o0eW9RQ0ZNdEpSTXFPak5OU3JmbnQ5Zk9JcHpVS2RJZmo4SzYzVnpu?=
 =?utf-8?B?SFZQNHdvVW5ycnNRQVdNUThBdHplUWxzcGZXQmZpUUdvOExDVTJvanFSSkhj?=
 =?utf-8?B?VWxPTGpoRjRUaWJ0aHlUbnRTTzdUTG1UOE8vWDkwUHdnM041SGdJbU9yL3Bp?=
 =?utf-8?B?QkxIdDB4SmRsbW4zem1JNVRCS01DN0ZkL3Z5Q2d3WG9yZFVpZDFkTU5CT1hC?=
 =?utf-8?B?RzlUajAxV2xJTm01cm04dENNd1JHNmVmL25wVTlyZzdCNXZJL1FWLzZFaGVM?=
 =?utf-8?B?Z3BGV0llMVhSWUErRHN6amhjUHVNaXMyN3NmNFJmT0RrK2k0NXBJdGxibWlw?=
 =?utf-8?B?UVlJL1U5SzdUVjhnOHNSWHRreWhtOGVVSU1Cd2p2bGJlY0orZGo1SGs2YjFr?=
 =?utf-8?B?dWVCMGZrR2RxSDdLQ1lWQ1hYZWtQTGpycjlySWtkYkhqbnJHTVhBd1BFTjR6?=
 =?utf-8?B?RDBNcjNSNTEzaEE3SExLaDViZWM5SFNBUVkweVpjSWIyUzAzNUtXRUxqdk9B?=
 =?utf-8?B?U25GTDQ0bnNzVnRBSFhiM1pYN3MvNWtDWm5wNHU5SW5PdHRFdWUxQVQ1Mld2?=
 =?utf-8?B?VkRSS0dPYldUQVVuVi9qb3dVeVl0bVJycFJYZFhoOTdiazA0VXFJb0hZNVNQ?=
 =?utf-8?B?SE9hSDlmZitxVFVJRk8zZ3hTRm8rU2dtdW9XaVVWWk1RRlNHM2c2aTRWTjhi?=
 =?utf-8?B?ZlRxakNCRFdKMUFoTnphR1YyblZObytjSW1IejQxeWlsVWpaR3lGN0JpallD?=
 =?utf-8?B?WE01N09pL0lISVhXL1FWeE1tMDI5NFh2SmRQRFZKRFpDNmZqeXZOcG5TS2tU?=
 =?utf-8?B?d0lvMktnY3Qrb3VPcEQrSUUzWGRlYmxPYmg2bjFoMEhkZEJhc2k1RE4wVWd1?=
 =?utf-8?B?YU5aSmYvQmV0d1BPTUhmRzZRbUdWL013dFpVZ2ZKZHgwcUZWWkxUWWZDMzZW?=
 =?utf-8?B?S2J6TkJ4NUlJa3Z3SFl1K3Jub2h1QUp4cTNWWlhnS3g4Z3pEOHRiMm5VODdy?=
 =?utf-8?B?QWdNUks5R3JGR0ZMb3NCTjVVMWdCVGFraWVTWXluRW9XbWRWUllET3BmeXJN?=
 =?utf-8?B?ODNpdE5hTDQrTmU1a2NTWmJRZldSbStzWXZ6M3FWNytuYnVlbmdYcW9pcU94?=
 =?utf-8?B?UmUwQUNvQW9UL2hHa1pTUWVNMEJISEpndThqbGhIYXRtZ1ZabUtuT0ZRN2ZT?=
 =?utf-8?B?eCtranh6bTFWV0JQRnFXdDdTREFXRnBISU55WEloNnUxQndidk1wdW5vL0FR?=
 =?utf-8?B?eWQ1L0tlYXFhdW5rWjl1WXBrUFR3ejgyZHJvbm1oelRzcHdYZWNzaGJSd0VU?=
 =?utf-8?B?MENUSlhmUFk5bkt4SHdPYVl0WlJGMGFkVGphTldTbGZnNjlxMkRoWnZsK0gx?=
 =?utf-8?B?UWRMMkRsYXFDUDgrbzdhUDdDVmpaZVpmY0RLT3JrTitQSVJ0TlhUNEtKejVS?=
 =?utf-8?B?am1jNW1UVytPOEZ5djY0R053U1JnRTJ1Q3BXcGI3aGdIbUR0eHNXOGxCbEE3?=
 =?utf-8?B?cGx6R2tyZForV2x2UGZ0TjM3UmNTYTh0Y1BUb09McmlOaDA0YUU4ZG9yQnFH?=
 =?utf-8?B?R0p3dlRGdDk4b2sxUUFLQzdiMjVCQ2NPTjU2ajZxc045UElDUStvVHVvdWtj?=
 =?utf-8?B?WExDcC80b3RxN3Zqd3FiUmZhKzZ0Q3Q0bTRGOXRpWUM0cHVEaklSRCtuaGdD?=
 =?utf-8?B?UmowZyszTTY1YXFMKzR2QXJoTFJycHZsTnVOTWcrQ2UwSWhzMUM2a1l4bWcx?=
 =?utf-8?B?RGVNU1liNStBZUc4bnBGc1daY2J3WXM3WkJBS3c1N3dlMEFZRnhjOVBPdlJl?=
 =?utf-8?B?MVJKRDgrQnBjb29rSUdnUkI3SzFMSyt6bmxENUdjdVd6a3U0ZlQxQlNQWGtQ?=
 =?utf-8?B?OG5UaU8vS3BXVVVzMTRDNUxVcmVYZFZhQWczU1labUVlUHZPRVFVNWJsVnNH?=
 =?utf-8?B?MEZLMGV6MjlvN00va3J3R2UzSjIwK1FLS3hIbit3clh6ekVtVmlINkhjWkVy?=
 =?utf-8?B?WGZOS2RVbkJUV2VwUUcxWHRBTVRZeEZUUFI3aXIvQ21URGM4c2Q0NStUalBl?=
 =?utf-8?B?a1NENk50amlJRkFPeEd0a1pXNEI5Z3VjRkxLZWJQMTVtUFBGdGVBM1pvT0pv?=
 =?utf-8?B?R0YwcXFaN0lkZ0ZkNGFDUjJ1QXJYTVNzQmlvL1ZITDh0NlhDZVlXMmV3Q1hD?=
 =?utf-8?B?aEg2bkxzTVhvZDI5Znp2cmNOYUxIcCsyTVZaMGRGUFd4Um52SWY5UXNaTjgw?=
 =?utf-8?B?T0NRTGJyZmxBbzlhN0lIMEpKTWF4Z3JrQ1gwMUw1S0tiOFNwZ0QwWHlIVEN1?=
 =?utf-8?B?SE8ycDd4VmptQ1JHdEN3UkFWaUcxajBnZ2QxaUl4TXQ0T1BCdC9sSWx4a0gz?=
 =?utf-8?Q?TO9WVvN2MkZB218w=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf362955-309d-4dd8-e3ee-08df576afac3
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:49.5874
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zeufPARFXt9vn8H6Wha9ytKJ2cNgxBTHVfu/C1djgDi1b6XGf/LYfY0eYJ5ojA3yFk/7K+hN6/3ocppwx5PgHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9434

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

