Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939318;
	b=Eqx5MuZjVhMePN/GXPt1ZrboJpsr6ZTUSD+wF/vviCA0QI5b6dA7YTaJ/RUwk8bReGv5
	 YsaUYkZhZUM0ebAy/ZGKh8Ple1P1yjHo/9VUfwGUB1qcMUKf0erJjtBqkTEgkTOod7+Fg
	 JS0PN3sjrMFH1hrVUA+6Ze/M0kLIkkxTXAvSYGQhtOXSQD53305RcJqzstv1sHyX3pMny
	 6qvRr1z2cYQlyTshX0agEBHMN7HKzv0FVApYGQvDAeb8qTL19Hq6pFWWwkUG9ofPsM3ct
	 quDyXDKmnY48ziam0dPgRneI4ijjEtrlC79qftjcac4gaFgaJRqllNn9y6LCOLVbVgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939318;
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
	bh=N59VhIVfx+GI0x1KHcLou1M0oT0yH3n6EwniZpYKDyA=;
	b=XfgyFHf5HBfZ7W0zbX6T5aTOpAeEpqeBYt8e43EXwe0BZ5cHAiKtX8XcGL18tnKV2rHy
	 tlbKJnZDAPNrYEccc0iKLaal457WBgT3t7qq1ozmfA+iCvTZERU9NZIuG8OzvTTNgg7uf
	 S3W2jCtaRfBcUvKeLqcTlP+7ZwzmaWneCd90DFumDQjeELoHY/1gbO/Wigx6tNMJ+Gma+
	 37newho7uhTtDcfUmzNHzNibj34K1FlB/WqT+ICl57exqVb3gofqK0VK5QrBWAqopyYVW
	 G4BP96mmmKOy/9ZUnLnVHZNQwQDA2uaHwN3nycXnORYUCrr9+RzV9Lu49+Ly+7/TWeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WHeV1yYM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.51
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010051.outbound.protection.outlook.com [52.101.69.51])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85BD606A334;
	Tue, 22 Dec 2026 11:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85BD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WHeV1yYM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G3GVant9NA4sFk+wcMd0OId7EBqmcPkapfK4yUzY7rsIe1uq8ODizXxoOusZjuuZ/Q1FLW319OHnzk6ElP9+1GEB5zm53nhKmTOtphHXe5RRCbqAaDxzCy5eZNoug2mECpsWbXN78LCPra/o+ieQEmbmKguV7atUQPtwkehVQdCp2oYfr2VjTlbjSQ149HiMAsvXJeUNXkKZz9FQGC9yjJCDvH9qeOkgLJ5il7JTPmFvl4uzlyOJsmoOhPwsU7/6QQi3HKdb/flugm62qkKLtqDnrDAybSJcGaEzB2eyOH1FMFBa44FHAzCzV9DeRRiHOmx51PkRkipAZJUEQvZ5Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N59VhIVfx+GI0x1KHcLou1M0oT0yH3n6EwniZpYKDyA=;
 b=U0PkRRJpYZdFYzxldvtj4vV5LAtrenPMAahgjOtmPgZjiEANeyBTKnERZN6FKKKGcEhy3M7czKRnlP/7GDtDr8/fLRUjR+m75+GOA32IJf1MCFtTbAsezhG1F6IV/ZwJd5XeopZZLC8+GBwaXW6huMBINLAkYw9paP13MJBXErD+blQ8fu+5NQ+XsZxl0Lu8H8Ty0OjbXeCBW1MSqzT2K84M9x2oVHjPhyv+5MSnqUC7lqzI7G/FTzRKgY/DaOUr8x7TwN5zF5A0+P5gf2HDha+oYxN9ugKFRwyP1QNHtAukRegivTcWx0eKGjAdtYIlt0FYs7uR7gSyutFL0gNkFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N59VhIVfx+GI0x1KHcLou1M0oT0yH3n6EwniZpYKDyA=;
 b=WHeV1yYMfO6HKBC7aDUav6Ol8S+eubDXQMER4JUUnK22KJGJchdxviddeRiGjTW+wJF7giff+9eDyAuXR0c4GpKJ+yAQF2PydjJJae5s6/ItJroUQpEYBSQjeIE9yaulQji1zgW3yKKX1xxIvrQ1oPlwkvLyhqFSoNwfzYCeOpvCan7BTlWRmIcm/AnKy44lHTG2z+Yb+WVQguXsqz1cEjL8inX2INpHhDqZGFMUoji5+9kI8AgqsaBi97uoeYtsrICDeC5zibGT2WFjb+N0oCsz+LrHtIaStdRWnkKHwTFCKa9fq/3tLUm9SjRVV6DQ3CSJW777UDLDWCd0LLquow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by VI0PR04MB10494.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:13 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:13 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:34:02 +0100
Subject: [PATCH v14 12/15] ufs: pltfrm: Add a flag to manage fixed rate
 clocks
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-12-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939277; l=6097;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=uFB3xIIVpKrVSUYM4iumDLJzJtBUQxlQ5dt+boLVz7E=;
 b=XFjSFdxrFkcLalS6TDnDM4hJbfGGF7b4GiZZS68Extr6XVRcYo4vGCRPCyGvzunFjRLJR3IED
 etNFYzS0+WcC48dRM+Q3W7v5avM0NIt+x5ATqd6trUqy9+sHOWR+7tL
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P191CA0051.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:657::23) To GV2PR04MB12558.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|VI0PR04MB10494:EE_
X-MS-PublicTrafficType: Email
client-request-id: d9b0a1f9-c2c0-425c-88a5-703fe3e8a56c
request-id: 556e784f-e955-409e-b5cc-08df601fa48c
X-MS-Office365-Filtering-Correlation-Id: 556e784f-e955-409e-b5cc-08df601fa48c
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|19092799006|366016|7416014|376014|10067099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003|11063799006|5023799004|56012099006|261102123227099003|261026140227099003|261028144727099003|921020|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
 vwKJBPVu81n4DQe2tfONWed7gzA7uRskD8ejsH1IkilQymGIfGRwRleCvOfK+lTesCX51pGuS5QqxX6UVdW3IjF+63kVFDi0I7h/4Qgc6rnMEF+8/ahShoqkoro4TbVjdxL4/swFOm5yCwIgnhcCxC21JsdoFxKgDPoUsaBT+NOPVlgHULVTYF+5l3MufnHlsTdedm0ZR7WHuKREMzOh/q2KEPql4D1kekMbNPBjGp9UuzIxHnIVNC5AMpOsoBgchVMtz9MmCHhqFvVBD4wNCt4/R+0VclkUosKMZE35WmXv+bEwqK9HjIKJIsKG7iPfnY5igo6VW+yY8lUEI21lu4geaKji+30jSFPcPhUsWtgmIkH/TiTucxzKlH8NqKs/5WiGdZK8+U43Jg4gTHd2oK+Qf7y3hnL/et/6rLZynizD77Jp+k6yD626Kbu3wP09OAh/BDxtv87eRUJh7tDlpSkohIHgkaUDsVEadU3QZ2Rh56qPShlJG17OSeG4WpAuAN53oJlCBOWILFhzsdiN0B8mwKHRfk8UZjitj/p1klwMAP95MhbPkui0sGff1+5sK0SEZvsZg5yNT3+nOWOJsfE3y13RoTj+V2IQSDFT0sX5bwnpz31OpvZPxPHSPz+rDOuGhwsvh6v88RxySLSM5KiLQ2GlmSXRnhZd73gcvfh70JUwvsv8W4AC6vIXHo03XHXJ6RvqDk8Wg3dPi/wX6Q==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(19092799006)(366016)(7416014)(376014)(10067099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(11063799006)(5023799004)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(921020)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?VUJReGE2cnNiUlgxM211eHFRK0tRUjBoTHpoSVUrdmNncUFRYnBaaWlGdVpS?=
 =?utf-8?B?YXJCZTYzSitxcUdkaHhYVStXZytKZFdGNElhVUJpNHhyMGw1UDBmMVFNbkRs?=
 =?utf-8?B?NEhuV3lXUFcyS3E5RWRWTFlHU2o2WWVIbXNrNkNyVjJpL1F3WlY5aXE5YXJm?=
 =?utf-8?B?a3ZFY20wTk1qYitWejZrNXBPR1JybldKL0Q5RE1kTzhhOGtMWjFiYmsxbllP?=
 =?utf-8?B?dVl6SnF1Z3hxQStTQkUvSG82amsybkhTMTdKK3pzQUV6Z2JSMFlsbEFIZ3FM?=
 =?utf-8?B?a0FSNzU2YUwwNVJwQWVoaVRTNk1PM3BFZXJrZ3QwZXNOeHVyQXJDZ1dVQzAz?=
 =?utf-8?B?ZzRnQmxvb1NseEswcEw3bjlzVVJVMFhhRG9ocDdZYXJXNHFGM3dtd3Q5SGVS?=
 =?utf-8?B?RGhpaGp2dDlLQWZBaEIzcGhZYXRESWx0V1VaWmgvUk5rK0NUVngxU2dXQStH?=
 =?utf-8?B?bnpiMHZUdTFiODZPSlc5M2xmaXJoN0Y2V0NZb0lGRVQvNElyaThpZXV4Q1pC?=
 =?utf-8?B?RGhIZ1RDVmkvZWZoNlBnSS9oc0JtSWRNS2hhc3lRck1HQmpkZ2NpcnZEMXpj?=
 =?utf-8?B?WnpJQkhuZVlxbDB1MXVTWnYyZG8xb3JFZkQzYlhmMnErUy9uMGp5VlZwL1My?=
 =?utf-8?B?VHdBZ3ZWTXFtTUxYazhqZU1kYWNRNkVuMWx3c1ZqTmV3Y3JFREZzWURnSE9B?=
 =?utf-8?B?QW1LWi9TWCtuOGF6Z3VYWGZMWHY2TjF6QWk5K00zWHRGV2NSOXFJZGFQWWZm?=
 =?utf-8?B?eG9BYkwzMmdaVTZJay9SeWlZWHU3cWVHcmVCdUZ5U2NUQmdsNjdWRUpYeWZ0?=
 =?utf-8?B?dTRyQ2JvUHlZU1l0bVNXWmpIRGtUYzY1TmtSalQ2UG1WRFdrLytsak5URjVY?=
 =?utf-8?B?cXVoTkNkdHlRK004SmlzVE9pUHdVRHFIYXc0VzVIeU4xNVFNQVRyUFBNTTNn?=
 =?utf-8?B?cEZvSy9zVEhSUUp6Z2MyZ3dXNXNEY2RiVkFJYUJJMWY1ODkwREZhME9YRzk1?=
 =?utf-8?B?bHc2YkExWEZoZXNvd2I4L1BFVE5BQzJJNlErUGc1ZlJTMDVjcHJTWWtVekxS?=
 =?utf-8?B?NFZVSWpVNTFkK0ZZcVBjRlVNaVI4a1J5R0pqUWhUc2R5WHdVK3FCbk1GQlh4?=
 =?utf-8?B?aCtHOW1taW9SQ1JpL3Ywa0VqaUs2Qmx3QWFINW9IM1NEaEJCQnN4ckY1WGJY?=
 =?utf-8?B?ZWpSck5XNWVLUllVYlpPSWZmMjRyd213TEtHangxeFdIY0tUdFNYUCtEUUpv?=
 =?utf-8?B?ekVqdU54L2tpSE44eDZTNnBvK3Q1WGFIaWR1YkFaTFdxaGVncUZTZ0YvVlJG?=
 =?utf-8?B?OU9jYjI0OEp1WDRncmF5aWthbEJUczQ5TjlTTUdOWG15Yis5WHc2RzhGYUx2?=
 =?utf-8?B?eC9RNDFyYzg3T1lDRG5nSFFqdXMwMWlTODlsUU1kTm5KbXZ2eDU4UGdGYUdn?=
 =?utf-8?B?dnNxWGdCNXcweG9oS0FET0Nzb3dRSlhscnp0Q2pCMCtzaU5YcGlXZUQ4eVd3?=
 =?utf-8?B?bXlTNFZraWswbytGNVpmdFZVNzlNTVBwK1hkaldjNW9obFdCYnVBcnBOUFNw?=
 =?utf-8?B?N0s0WCtLSE5ITzM0cWxDQ1RqWVhRZjlJQlIyVUNnSGpuaDZnaHluM2o5WDZu?=
 =?utf-8?B?KytxTTZ4V052cXpnY00yTXZhUGtEVDF3MGJ1VmxrRGoraFNxUlpUWTdCUHNw?=
 =?utf-8?B?dTJPK28yejJkVVFQVzVRbVJQeWlDUEIxa3VtTG1RTjl6WEF3NlhUU05LRHJL?=
 =?utf-8?B?L3gyQ20weHBuemt0VlRtUlRaSkQ4cWYrUCt4NlpyQTk2cTNKd3FBUlpQeE5M?=
 =?utf-8?B?MDdyQzA5Wmd2T2xGOHNwVXI2R0kzaktYRVRrSDZjc0ZsRFFhMi9Famh6TFds?=
 =?utf-8?B?WnJVZElvcndReEYraWEwVmY2UEk3QWRhSytjQWE5UXQ1RTFiRFFrV1dnb2k2?=
 =?utf-8?B?UkNTRTFlWlJpVWgycGZpUGMwakZKVGRnTFV1MjVHdE05ZTVUcGdnMmQzTUsv?=
 =?utf-8?B?TWYrQXF5eUZvQU1IcnkzYVZnZmZFc2R2N2JLWWc2T1JqaXljRGxHRXZZYzF2?=
 =?utf-8?B?Y3pVUTFsQnh5MWFvWEp5aytjSElVRHllZ3pPbmlkSlNkcVFaTUE2b29mRU9x?=
 =?utf-8?B?ODhqZlVoL0JmZ1ArOGJMVEF4T3VJN1djZ2ZUb3N0NE5wbHJrVFBzYU15NXRN?=
 =?utf-8?B?enF6RTFTMS9hUW5RNWZPKys2ZUFKTnFOM2M4WDhOTjhicE1CcGJ3Y05qb0tq?=
 =?utf-8?B?UTl1OXE3clV0bEhMMWUvNWdpV3I0alhtSmZ2RllnTnJZM05qaWxEYm9pMUUz?=
 =?utf-8?B?djJ5ZkwycUFTU25UTWhndGVzTWRtQUdBL2hhRkoxOXpiQnkyS0psZz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 556e784f-e955-409e-b5cc-08df601fa48c
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:13.1727
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BMlbDq6dhh+Q4f/7Z1SeSkXrU32o/ThdkoszWslhf15/TgyC6mixtYb7O3MXnIf5J9qv51fJdCE29b+Cls1v4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10494

Some UFS host controllers have clocks whose rate is set by the clock
provider and is never scaled. ufshcd_parse_clock_info() registers the
clocks listed in clock-names only when freq-table-hz is present, and
ufshcd_parse_operating_points() only when operating-points-v2 is
present. On such platforms the UFS core therefore neither enables the
clocks at probe nor gates them on idle and on suspend.

Describing these clocks with a dummy operating-points-v2 table, or with
the deprecated freq-table-hz property, only to make the core manage
them is not desirable.

Registering the clocks unconditionally is not possible either: some
glue drivers list clocks without a frequency table and manage them
themselves (e.g. ufs-rockchip on rk3576), and the core would then start
to enable, gate and possibly scale the same clocks.

Add UFSHCD_PLTFRM_FIXED_RATE_CLKS. When a glue driver passes it to
ufshcd_pltfrm_init() and neither freq-table-hz nor operating-points-v2
is present, register the clocks from clock-names with min_freq and
max_freq set to 0. ufshcd_init_clocks() then leaves their rate
unchanged, and the UFS core enables and gates them like any other
clock. The flag is not meant to be combined with
UFSHCD_CAP_CLK_SCALING.

Only fall back to fixed rate clocks when freq-table-hz is absent. An
empty or malformed freq-table-hz is reported with a warning and is
not treated as a request for fixed rate clocks.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/ufshcd-pltfrm.c | 62 ++++++++++++++++++++++++++--------------
 drivers/ufs/host/ufshcd-pltfrm.h |  9 ++++++
 2 files changed, 49 insertions(+), 22 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-pltfrm.c b/drivers/ufs/host/ufshcd-pltfrm.c
index f8b2d64b6b4b..0655d84f0cc9 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.c
+++ b/drivers/ufs/host/ufshcd-pltfrm.c
@@ -21,7 +21,7 @@
 
 #define UFSHCD_DEFAULT_LANES_PER_DIRECTION		2
 
-static int ufshcd_parse_clock_info(struct ufs_hba *hba)
+static int ufshcd_parse_clock_info(struct ufs_hba *hba, unsigned int flags)
 {
 	int ret = 0;
 	int cnt;
@@ -51,32 +51,48 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 
 	sz = of_property_count_u32_elems(np, "freq-table-hz");
 	if (sz <= 0) {
-		dev_info(dev, "freq-table-hz property not specified\n");
-		goto out;
-	}
+		if (of_property_present(np, "freq-table-hz")) {
+			dev_warn(dev, "invalid freq-table-hz property\n");
+			goto out;
+		}
+
+		/*
+		 * Without a frequency table the clocks are either registered by
+		 * ufshcd_parse_operating_points() or managed by the glue driver,
+		 * unless the glue driver asked for fixed rate clocks.
+		 */
+		if (!(flags & UFSHCD_PLTFRM_FIXED_RATE_CLKS) ||
+		    of_property_present(np, "operating-points-v2")) {
+			dev_info(dev, "freq-table-hz property not specified\n");
+			goto out;
+		}
 
-	if (sz != 2 * cnt) {
+		dev_dbg(dev, "no frequency table, using fixed rate clocks\n");
+		sz = 0;
+	} else if (sz != 2 * cnt) {
 		dev_err(dev, "%s len mismatch\n", "freq-table-hz");
 		ret = -EINVAL;
 		goto out;
 	}
 
-	clkfreq = devm_kzalloc_objs(dev, *clkfreq, sz);
-	if (!clkfreq) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (sz) {
+		clkfreq = devm_kzalloc_objs(dev, *clkfreq, sz);
+		if (!clkfreq) {
+			ret = -ENOMEM;
+			goto out;
+		}
 
-	ret = of_property_read_u32_array(np, "freq-table-hz",
-			clkfreq, sz);
-	if (ret && (ret != -EINVAL)) {
-		dev_err(dev, "%s: error reading array %d\n",
+		ret = of_property_read_u32_array(np, "freq-table-hz",
+						 clkfreq, sz);
+		if (ret && (ret != -EINVAL)) {
+			dev_err(dev, "%s: error reading array %d\n",
 				"freq-table-hz", ret);
-		return ret;
+			return ret;
+		}
 	}
 
-	for (i = 0; i < sz; i += 2) {
-		ret = of_property_read_string_index(np,	"clock-names", i/2,
+	for (i = 0; i < cnt; i++) {
+		ret = of_property_read_string_index(np,	"clock-names", i,
 						    &name);
 		if (ret)
 			goto out;
@@ -87,8 +103,10 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 			goto out;
 		}
 
-		clki->min_freq = clkfreq[i];
-		clki->max_freq = clkfreq[i+1];
+		if (clkfreq) {
+			clki->min_freq = clkfreq[2 * i];
+			clki->max_freq = clkfreq[2 * i + 1];
+		}
 		clki->name = devm_kstrdup(dev, name, GFP_KERNEL);
 		if (!clki->name) {
 			ret = -ENOMEM;
@@ -97,8 +115,8 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 
 		if (!strcmp(name, "ref_clk"))
 			clki->keep_link_active = true;
-		dev_dbg(dev, "%s: min %u max %u name %s\n", "freq-table-hz",
-				clki->min_freq, clki->max_freq, clki->name);
+		dev_dbg(dev, "%s: min %u max %u name %s\n", __func__,
+			clki->min_freq, clki->max_freq, clki->name);
 		list_add_tail(&clki->list, &hba->clk_list_head);
 	}
 out:
@@ -670,7 +688,7 @@ int ufshcd_pltfrm_init(struct platform_device *pdev,
 
 	hba->vops = vops;
 
-	err = ufshcd_parse_clock_info(hba);
+	err = ufshcd_parse_clock_info(hba, flags);
 	if (err) {
 		dev_err(dev, "%s: clock parse failed %d\n",
 				__func__, err);
diff --git a/drivers/ufs/host/ufshcd-pltfrm.h b/drivers/ufs/host/ufshcd-pltfrm.h
index 0dc48c8d89d5..1f612734507c 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.h
+++ b/drivers/ufs/host/ufshcd-pltfrm.h
@@ -5,6 +5,7 @@
 #ifndef UFSHCD_PLTFRM_H_
 #define UFSHCD_PLTFRM_H_
 
+#include <linux/bits.h>
 #include <ufs/ufshcd.h>
 
 #define UFS_PWM_MODE 1
@@ -25,6 +26,14 @@ struct ufs_host_params {
 	u32 desired_working_mode;
 };
 
+/*
+ * Register the clocks listed in clock-names even when neither freq-table-hz
+ * nor operating-points-v2 is present. Their rate is set by the clock provider
+ * and is not scaled, but the UFS core enables and gates them. Not meant to be
+ * combined with UFSHCD_CAP_CLK_SCALING, as there is nothing to scale.
+ */
+#define UFSHCD_PLTFRM_FIXED_RATE_CLKS	BIT(0)
+
 int ufshcd_negotiate_pwr_params(const struct ufs_host_params *host_params,
 				const struct ufs_pa_layer_attr *dev_max,
 				struct ufs_pa_layer_attr *agreed_pwr);

-- 
2.43.0

