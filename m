Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982112;
	b=rljFDAnNhrVteD6KcsxXeHSjikGrK7gLHF8RVB6nLW9Woi8BWhqwOUKVwvxzCYYicnII
	 cVSgJb0LuFlTV7Ttt3QrW9/XM/fn7qjrJsMHUpM/zLORlvVa/PTsgMrHfimlQVpRPodXk
	 ZgEOUe4FxrZ7hhWYXVjYyDTa2F4IelG2U8CpSBubaAakE2hmVc2bv1ioqj70hHGtdVsVj
	 e5+iJBp9wnf6VzNCoN4IIl5eYJU50r1/DSwsY6kIULUgPEmzCdTonjfWjbkLxP4ELMn7+
	 +U3SZ21ZJmh2XLclhcDe8YfUzT7RZyWT0mHz9QxSptv9uP3NUhE4/shMNm0M7FjquIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982112;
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
	bh=biopbrZSG+Qb3D+5WG9r44apOS0PipattoqrUgTks68=;
	b=xKQPzedPLCH/eLI1/GH6qLI06jOazqP0tl45+GAGmbJJ6XMZEi7AKcYuMgvg6dfrpOdX
	 sruxHyRwj2JjMDmIMJKwBUyrB3YIQzz7aCzNTFz7rjC/SCvj1tqjT53QHrwTs1kVkscV6
	 FiM4nEIhnZJC/PAyGnd+iEDH9BrGT/Mgt6aT0NNOA5dbszHIaf43kziaZ1/u3vPDFlj0n
	 BzSBFAbb4nJm3kceYgv0bVkPM+WWee283u+HCeNFZy0xsL2WPuCKLWQWWZik7Uv+xXvJc
	 sd8UkkERX/X91qR0GtNVNx1FtkfRiWbs5RXC7Y4c5Bwn9d7AYCBjV9dc1XllQZpRNQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CBwF3Zx+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.37
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013037.outbound.protection.outlook.com [52.101.83.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823D4606A682;
	Fri, 11 Dec 2026 09:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823D4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CBwF3Zx+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WJef5pGbtgKuJT0YicRdbMSZIbAhSjKQqwl+fM6qeCuVi/ZS2d8nzpbT4p6f3mZx95mYPElKBeDlVsD0eKVzlAXaADUsWqK6sHzYacxcFTrRtcaXd2lpfXwNwAUFawdOudnl6u16t7yQ9Q1+0Ba5rJSwZeDUUMg12gwF7UsslWCLDrOqya4bkiW7gW5MxWCOnXdicmbHKd1wg+tLDV4MlNAulTTWpRu0ZWbQ7STPgh3awwXJkbImH+ehQXepl84J9kvdrPS338QKM0UEXXWZqVKN50rsS5zxpjJNvhq7fbJBmGfwJVRhIAU9GRDGADWeR6l+jKJXhjMtQuBL0H64Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=biopbrZSG+Qb3D+5WG9r44apOS0PipattoqrUgTks68=;
 b=skP1sFFdcgNRy+Ws0qn0jYCBOdMjunwUHK9jzVYjAReJuDPZFJCy83Uouya2YrGq0B8xrKDeXWQDRsrdA/kYB+WPK8cmBw7AgNuK3o97L0l6uAC4zMAFKEXgnaujRlKWtu/Lv4SyVNwImIARt3eOIM7ghQRkZMdLyltRPUv3Yf2umL7Z4tzt3snuNaPTbBXFIMr2F2g5mJVEovMbSUhYfc6EjyvlWRz4RdwvfREZBjeCZLe2fPI6Z/Q7qV/srVUa+K+x9/Dp39W3dbH1+DUk4vtlVDbtfFeq9jzWSh3Nf4nAEhSktl7a+c8bsAlmUOBNhbpISosbbTnu4lKpkYEwpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=biopbrZSG+Qb3D+5WG9r44apOS0PipattoqrUgTks68=;
 b=CBwF3Zx+lbA5PP5rxXE+OtZoDnDyXzuWKbRHNon7kuAwTR1Tlnmh/JVPxvunWka/Qu/a/QSJz4tHn4Ga57C3LjfJ+spLVxpPyIhflIux4Hr1qZTP7nnO4gbDx2ir+cZ+UnekajTAVQMqY+OKsnxwL1SHVIyS1W/vZLys9+uOS9+IKYpx4qG7/1f7PGHT489nJbkivKLFk5G6zGGEAt8QquqOe4u0iaFYI3C3uJa3V1spYmgwMot+Ec0k00JpdLLNsJE+DTDDWq6rSmtUROT6wlaXF1y6/qjwbuY1fhvvv9eOLr5Crjm52Y55ccIogWtNrg7nRKKCQ0OMzW8byJvoFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by DBBPR04MB7996.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:46 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:46 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:21 +0100
Subject: [PATCH v13 11/15] ufs: pltfrm: Add a flags argument to
 ufshcd_pltfrm_init()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-11-9c196a0a00a8@oss.nxp.com>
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
 Larisa Grigore <larisa.grigore@oss.nxp.com>, eballetb@redhat.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=7753;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=gkfkdF10cFTSPfCyJRnikLJngRoepwZEPGBJ1povYZk=;
 b=64JHIKmS54O+PsqRv+htN70equqP4/CbBYnuObNXoJtIPSG68CUvnT1WT0voX1feKsaABXgBM
 jr+XskWwVXUCYusM+I+izO3WBPk6OkivnoF3Wrrl17kHec/7FElkE1X
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AM6PR10CA0085.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::26) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
client-request-id: 39feacc2-23fe-49f7-ac6e-4df40e83e473
request-id: ad445803-bfbf-41d4-73b4-08df576af8ec
X-MS-Office365-Filtering-Correlation-Id: ad445803-bfbf-41d4-73b4-08df576af8ec
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|19092799006|18002099003|921020|22082099003|261102130727099003|260925021911599003|260925022911599003|10067099003|260925021311599003|261021123027099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	hgnwya4WFTxX16rlSBXqgNRMd/tQwFJcSno95C4IiC8T6LBXbxsoajUxeyxHi5XZ7VdHvTTkTxTaRmt03Dcm/VTUQFy5LkX14ga3HgfnsXaEWaRmGqBuGfToPaRXuJSzR/tJUaRj99kkR8kEn1Bo2W729ZHmTE88tgMOk0nte7ihm+Dz13UTSJX6io912KNfmvEogUvgCqdWEPu40hAdiuPrdtgaNPmnyph4+dtozzC5vKmUbv3QtYxYQfWgsz21jghv6+eDg6Fd/kByHka3B97ojA62nVOwcJgni3/znfuBQkop7PXAOcsiU1ZwazFPgxsJT/y85l0ueTOvdUkECh466EWhWT4mq9F83UuBVQaNmMQ6I90J70DjSgn06uRWsHmSKBDbtg1j+SFEq5t/uSPH3QA4T/6fa5PC9YQ4ZHyUOBSrqoiZbeBqEIHOP2VDR7HIx5wK8vwXnSr3v9Zv9B5SdbPTQ/EEhTBDgy1QNsZ59WOhu+2ZKyWyjW1xdiXwTIcvKEQiMxVqVhGLZAnpX8iKgiKzim69kCMv8xKV1cmp1mESG9zb5hPRl+9Ng13G8trRLEmIPg1Lg4RgKelldJ06yj0r3wSbCsia7ZXteP4Kgi6aO6Vzwo9y59IvbprLGt8IgzyvoI6l+LtO1MZJRVE+OpJ2NQvtJAq5bk4lfnNaWZU2/a28RnEoq789euJmhPt+KkIbd3St2J9VXmCuMQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(19092799006)(18002099003)(921020)(22082099003)(261102130727099003)(260925021911599003)(260925022911599003)(10067099003)(260925021311599003)(261021123027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VUY5QmkrbmZxU2ZjcjhoVVZpV2lqRXNCNWpYdFF3cG1FV2U1c1RDRE84amhz?=
 =?utf-8?B?YVZyZm0yTnJ2bjd5OXgwa0VLb0RqK0VubDNncHVaM0o4Y3N5STNyc1oranIy?=
 =?utf-8?B?VUVLamtqWVY1NTJLbThDeEVPNEpjdElrZmNUaTQybW1LaGlrRjNzWFp2d3Bz?=
 =?utf-8?B?eDNYTzZXeitmQ0xOamN0M0o0Y1kzMWxkenFDUWxQNjk0ZG5zSXBmbEpNYy80?=
 =?utf-8?B?U1dJdktpdGMrMW15NDJUckdsSEJ6S0FiN3RCR0JHUGRnTUxlb1Q3ZGZSbjN4?=
 =?utf-8?B?UkJFNTZBVDZMN3BFK2h5YmhHVkFPZ1l1dTlBbVRBNWs4cndVZVd3STdROXFW?=
 =?utf-8?B?eEtMTTRHa0ZXVHVNQjJ5ZEJkR08xZXU5WGQwMXg5amY4OTc2bkFQNU5YOHpL?=
 =?utf-8?B?ZGtwRkUyTmRGK3RwdmtCSkdxRms1VDlJbmFPQ2x6T0gvMjEzWmtocG5ZWkZo?=
 =?utf-8?B?OGw1YStuNFpOcFhqTTJzRXNCNHB0eGI1SkJla2hMMUFONzFVSWsyVnVnZDho?=
 =?utf-8?B?dUNvdTdwc1ZzeUgwTnZWZ1pOQkJGRzB3cVJXaFV5ZEk5emR1QjFwWmNBczk4?=
 =?utf-8?B?cHdmZVNRTUdqYlZ0VEFhdDJseFpWRWZybUZRTHhPQ1pUVlI5U1B4OXZkNHlx?=
 =?utf-8?B?QzdkM0pkcmpkaUUwOFpqWGF0eTgzbU1NK1V3emlIRC9oMVAxclZMa081ZXhC?=
 =?utf-8?B?aFRDa1g1ZXBESjlKUGFCb0swSmhJQnZ1V0VkVnZrVURJbWVRNlB0cUFNN1k4?=
 =?utf-8?B?Q2hxMW9RS0VPNHVhUDJtS0lRSlBvM1IvdUIvU3ZQN2U4OE5jUGZ6dVBrZkxF?=
 =?utf-8?B?c3RCWm1WcFdycElDQzR0UTBKUlM1YmxIV3JNWmtjK1dNWFJYd2hNdVdjOFN5?=
 =?utf-8?B?c2FWN1RxTGZ0Uk9qVWF1MzIyVkJKenRjRmlibkdJTmpyY2FObThrMGp4cGIz?=
 =?utf-8?B?Z0tXSWR4L1k2djNFbnVWZVJESXNaQ3lRclQwVHFmWnJZUEtLcTJBMFpCSUtr?=
 =?utf-8?B?K3VTTGw5UjFucGlzOFNtN01HOW85ZnVidUFNOUl3b1BDc2J6VTVjV3dRZ0tF?=
 =?utf-8?B?M1Bka2NjcjhvY0xIQk9LQkxxMVpDMEhEUjFGRlpSZnZVMTI4aWhlaDg1YVFQ?=
 =?utf-8?B?NGxxVVVpRXBRNXgzeFdaRjl0RWd1VVlTUFRpcnNiTVAvVGRsUEZsVEY5RzVO?=
 =?utf-8?B?bjcvK2F1TUk4VU0wcjFnVTA1MHhWSCtSUXlKRnVYMnMxaklkbDU5bkdwQ1Nx?=
 =?utf-8?B?emo1QVdXbjNmajBJNnZJdnVOcnJLa1pQK2ZJLzFwYWRHTWh2eUJiRS9lK2Qz?=
 =?utf-8?B?MkpkWnEyWUZkUnRCQjdOaFhFeTlEYkdCTTk0bzg1K0NKa1RidFZzRkM0TjRj?=
 =?utf-8?B?akpWY0lzTzFaTEl1WDhkYU92N0VpU29LMUM3UTA1QzhWVWh5bWs4YlpPY1BO?=
 =?utf-8?B?VklIUHE3dTNUTm9ZSkVuVndBS01maTBWMkYxRGtHNzFvRmJkS0FDOTY3NE8r?=
 =?utf-8?B?bXh6MnVOa3VUb1VZVkZuYzdNWXo5d0paTzg1VUlFK0lBUjNwdXJ5U1p6MThm?=
 =?utf-8?B?czJxQVNGbEM0bnBJckxjY0lwbkNQMjJDVHhXRE1GbmFVVjE0K3I4cC9nVTBp?=
 =?utf-8?B?S21RTlI5enN4RWtia0ZKWlp4Sjk4WUpjRllIVGZKN0dOcFNLYS9odWJQdjcw?=
 =?utf-8?B?M0FPN080NTJOdG9WMmdBQU5GWTdoNUd4Y3o1UGxZS0xWNWF6WGNMdy8xVEsr?=
 =?utf-8?B?VVQrSlFmcjdGeUo5UlVGanlhQVBYTWptZHQzY3dCSnJFV1JqWmw2NnpwSjdZ?=
 =?utf-8?B?T0hYd21BbmlQdlZiOGQ3dHF2TDBGMERuMklTSlVaRnNkeUFINzBYTVFKZDE2?=
 =?utf-8?B?YVEvTzRiZTVzL0VtcjJJN2RNdDZ2NVFmd0JCMGJoSzJEL1lCekhsWHNIZHdx?=
 =?utf-8?B?Y0JvalY3VE5RRVM2dTVTeTdDQis5eXlhSnYyMk8zbTZ2UUdvQzM3VG9PMzZC?=
 =?utf-8?B?TldnQngyQ1FnbDUwd1QwRlF6MDgzbGlmRDFJMFZ5akF1ZU5zOWE4a0s1eVdr?=
 =?utf-8?B?Yzd1KzVJSkE5WTh6OTdkdzdXYkM0aEVGSjZ5R2p1bDVvRjdQQTZhL3lxVEgx?=
 =?utf-8?B?U0Z4UVBqWmNlbXBOcUY0TGRaU0dSMkN2ekJyWVVmSkJ5VjYzUWFEbThrTUt2?=
 =?utf-8?B?UndqZXVZN3lTMzR4S0RzVlZnd25mT1ZqN09aRkR0NjhzQkRxaHNCUjVSM2g4?=
 =?utf-8?B?Z3dTYlhXQzZvZkQyTjBMOUtaYkhRQmFiS2ZuWU5rREc1azZ5WWo1RTRaaVFF?=
 =?utf-8?B?NjNPeXhpcnZ5U0tMMHJCcFdycWp3OS9wa084eWpRdjNsREw2MlllbklIUXNw?=
 =?utf-8?Q?A4SFhkgf2gsak86I=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad445803-bfbf-41d4-73b4-08df576af8ec
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:46.5082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Q5ecy2T5hNovId9GI63HgJSoKkG0UG1ZNzqYNSy2c1XAG9VLMwJFxIWNbbmM122LMVJ7vG3egyLGOoYgWemtw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7996

Add a flags argument to ufshcd_pltfrm_init() so that glue drivers can
request optional behavior from the common platform code without
affecting the other users of the helper.

No flags are defined yet, so all callers pass 0. No functional change.

Assisted-by: LLM
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/cdns-pltfrm.c        | 2 +-
 drivers/ufs/host/tc-dwc-g210-pltfrm.c | 2 +-
 drivers/ufs/host/ufs-amd-versal2.c    | 2 +-
 drivers/ufs/host/ufs-exynos.c         | 2 +-
 drivers/ufs/host/ufs-hisi.c           | 2 +-
 drivers/ufs/host/ufs-mediatek.c       | 2 +-
 drivers/ufs/host/ufs-qcom.c           | 2 +-
 drivers/ufs/host/ufs-renesas.c        | 2 +-
 drivers/ufs/host/ufs-rockchip.c       | 2 +-
 drivers/ufs/host/ufs-sprd.c           | 2 +-
 drivers/ufs/host/ufshcd-pltfrm.c      | 4 +++-
 drivers/ufs/host/ufshcd-pltfrm.h      | 3 ++-
 12 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/ufs/host/cdns-pltfrm.c b/drivers/ufs/host/cdns-pltfrm.c
index 3ef62acb04fa..f6a19a5d7f14 100644
--- a/drivers/ufs/host/cdns-pltfrm.c
+++ b/drivers/ufs/host/cdns-pltfrm.c
@@ -292,7 +292,7 @@ static int cdns_ufs_pltfrm_probe(struct platform_device *pdev)
 	vops = (struct ufs_hba_variant_ops *)of_id->data;
 
 	/* Perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
index 454ac88c357d..5ac1bc8ee7ce 100644
--- a/drivers/ufs/host/tc-dwc-g210-pltfrm.c
+++ b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
@@ -62,7 +62,7 @@ static int tc_dwc_g210_pltfm_probe(struct platform_device *pdev)
 	vops = (struct ufs_hba_variant_ops *)of_id->data;
 
 	/* Perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index d9dc6716257d..03f5ded60d3e 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -385,7 +385,7 @@ static int ufs_versal2_probe(struct platform_device *pdev)
 	int ret;
 
 	/* Perform generic probe */
-	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops);
+	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops, 0);
 	if (ret)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", ret);
 
diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 265e01467a9b..c96ebf12c218 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -2137,7 +2137,7 @@ static int exynos_ufs_probe(struct platform_device *pdev)
 	if (drv_data && drv_data->vops)
 		vops = drv_data->vops;
 
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
index 5217e2e294f8..8537602a594a 100644
--- a/drivers/ufs/host/ufs-hisi.c
+++ b/drivers/ufs/host/ufs-hisi.c
@@ -528,7 +528,7 @@ static int ufs_hisi_probe(struct platform_device *pdev)
 
 	of_id = of_match_node(ufs_hisi_of_match, pdev->dev.of_node);
 
-	return ufshcd_pltfrm_init(pdev, of_id->data);
+	return ufshcd_pltfrm_init(pdev, of_id->data, 0);
 }
 
 static void ufs_hisi_remove(struct platform_device *pdev)
diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index 1a25fa0814d1..af3d61ae858d 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -2457,7 +2457,7 @@ static int ufs_mtk_probe(struct platform_device *pdev)
 
 skip_phy:
 	/* perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops);
+	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops, 0);
 	if (err) {
 		dev_err(dev, "probe failed %d\n", err);
 		goto out;
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 059be29f32c6..9e7785cffb76 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -2980,7 +2980,7 @@ static int ufs_qcom_probe(struct platform_device *pdev)
 		vops = &ufs_hba_qcom_vops;
 
 	/* Perform generic probe */
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		return dev_err_probe(dev, err, "ufshcd_pltfrm_init() failed\n");
 
diff --git a/drivers/ufs/host/ufs-renesas.c b/drivers/ufs/host/ufs-renesas.c
index e418c5878038..4267202185d8 100644
--- a/drivers/ufs/host/ufs-renesas.c
+++ b/drivers/ufs/host/ufs-renesas.c
@@ -535,7 +535,7 @@ MODULE_DEVICE_TABLE(of, ufs_renesas_of_match);
 
 static int ufs_renesas_probe(struct platform_device *pdev)
 {
-	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops);
+	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops, 0);
 }
 
 static void ufs_renesas_remove(struct platform_device *pdev)
diff --git a/drivers/ufs/host/ufs-rockchip.c b/drivers/ufs/host/ufs-rockchip.c
index a97d1523f016..20336d9a8d1f 100644
--- a/drivers/ufs/host/ufs-rockchip.c
+++ b/drivers/ufs/host/ufs-rockchip.c
@@ -254,7 +254,7 @@ static int ufs_rockchip_probe(struct platform_device *pdev)
 	if (!vops)
 		return dev_err_probe(dev, -ENODATA, "ufs_hba_variant_ops not defined.\n");
 
-	err = ufshcd_pltfrm_init(pdev, vops);
+	err = ufshcd_pltfrm_init(pdev, vops, 0);
 	if (err)
 		return dev_err_probe(dev, err, "ufshcd_pltfrm_init failed\n");
 
diff --git a/drivers/ufs/host/ufs-sprd.c b/drivers/ufs/host/ufs-sprd.c
index 8c0a13e95556..fbd53cc4d3c8 100644
--- a/drivers/ufs/host/ufs-sprd.c
+++ b/drivers/ufs/host/ufs-sprd.c
@@ -415,7 +415,7 @@ static int ufs_sprd_probe(struct platform_device *pdev)
 	const struct of_device_id *of_id;
 
 	of_id = of_match_node(ufs_sprd_of_match, dev->of_node);
-	err = ufshcd_pltfrm_init(pdev, of_id->data);
+	err = ufshcd_pltfrm_init(pdev, of_id->data, 0);
 	if (err)
 		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
 
diff --git a/drivers/ufs/host/ufshcd-pltfrm.c b/drivers/ufs/host/ufshcd-pltfrm.c
index c238f6073ad0..f8b2d64b6b4b 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.c
+++ b/drivers/ufs/host/ufshcd-pltfrm.c
@@ -641,11 +641,13 @@ EXPORT_SYMBOL_GPL(ufshcd_init_host_params);
  * ufshcd_pltfrm_init - probe routine of the driver
  * @pdev: pointer to Platform device handle
  * @vops: pointer to variant ops
+ * @flags: bitmask of UFSHCD_PLTFRM_* flags
  *
  * Return: 0 on success, non-zero value on failure.
  */
 int ufshcd_pltfrm_init(struct platform_device *pdev,
-		       const struct ufs_hba_variant_ops *vops)
+		       const struct ufs_hba_variant_ops *vops,
+		       unsigned int flags)
 {
 	struct ufs_hba *hba;
 	void __iomem *mmio_base;
diff --git a/drivers/ufs/host/ufshcd-pltfrm.h b/drivers/ufs/host/ufshcd-pltfrm.h
index 0a18a8aed94d..0dc48c8d89d5 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.h
+++ b/drivers/ufs/host/ufshcd-pltfrm.h
@@ -31,7 +31,8 @@ int ufshcd_negotiate_pwr_params(const struct ufs_host_params *host_params,
 void ufshcd_init_host_params(struct ufs_host_params *host_params);
 void ufshcd_parse_gear_limits(struct ufs_hba *hba, struct ufs_host_params *host_params);
 int ufshcd_pltfrm_init(struct platform_device *pdev,
-		       const struct ufs_hba_variant_ops *vops);
+		       const struct ufs_hba_variant_ops *vops,
+		       unsigned int flags);
 void ufshcd_pltfrm_remove(struct platform_device *pdev);
 int ufshcd_populate_vreg(struct device *dev, const char *name,
 			 struct ufs_vreg **out_vreg, bool skip_current);

-- 
2.43.0

