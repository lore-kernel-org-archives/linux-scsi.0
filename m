Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982089;
	b=2TAtSs+43ndvRefQWl1R4cxmg89ZxsA2+AchGISmkbRwukK8xWoXrkIuX+yPQ09Ukdyj
	 uYV8d2saRXDO80ASTeVDQhcJJRKzgDH8nP223U8U8ktnL0/UJsEt42TYM7jhQfHhdDMQb
	 7V5vc4kcT3dtC/XNfLW7FPE5aD6pIVW09jROOIcAhlH/yNZEp/dCj15aHtVGUYk+g5jDG
	 2HVfWuuW5gVtJ48F2TFsAvNykpuoDJ04qXTwqOMM1eP05wiENc/fIogDFYmgvwrKQ3ylu
	 Zy3l5jD4+Blj8VTxO0ybC5uNwNZL8Cj5O1QtWK2Q0U1KSN1i2Q+mVCyDcekC/PXqGKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982089;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=bhqr34Za2uPiUcL8ffU8J4t9gPeJYKC+Aaj0z93LAhU=;
	b=kbIczKaiOmnzIG7QjejFqx/fF4QYOzie7U9g5eTyH/aARhrWsTzrptdymxwCtGYAOyDU
	 yvSqwZdQl2D40AGMY6Dm/t/OsAPbW4YoQAKUbTjB9QiPEYANv5ww2hPKt+G6LHtEq7FGr
	 Ono6gJ4UgjEmCjjZ4dVk26XD8WP78pyCNGYtXEtNKGuWtwi6Ro5Nm7SaJnUaL9jq0vX+o
	 VFa0KkyC730+40Z9168ZhzkWydnKiiUxT8Wy0xN53uaa6+DvzxgacqzanMwvckKY347Ms
	 p/bf6QFTNI//eXyP4vQvvhU4ZwH/P6RkWEWHTZ0Mb3rD5myIntvwym/y6CQY1W4BQmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=I6kvriZG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.9
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011009.outbound.protection.outlook.com [40.107.130.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C7C606A31A;
	Fri, 11 Dec 2026 09:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=I6kvriZG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K3nFIDTdFsjdiaamGMwpCVLOgwu5RTx2QA1GFjo8U8LDjdwCxKvkHs3LkudT+RYAwEsdehqq8xiubmjd4WRw1DBD4mH+0JkIOpV24p3GzGMUYtxORSN0M/CIjPKDnFz1mA6a88Ubx65s+Jki8xfDvlb4hnerRSiMLwKLMQ+s9MYeFFQYo9yOZ655xJsbBggUsKOhSlbFh5AGtyBLKRXdvsrtSGhLZEGvnCSC79KKrSkebwMCBVyUxm0tTzaY+K0wQREUt6yf4bVQj5Hfs6yNvDUVRjXiynoN9xcNM8Cx8M/fkFiBaYCybYyT2cdRGK62HT1f+oipyHkOd3/vTSI54Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bhqr34Za2uPiUcL8ffU8J4t9gPeJYKC+Aaj0z93LAhU=;
 b=f8d2DmSMGgqsf9tog45DE9dnTrXfK/Wt2SjO2mRDN2znQ88dtjggEwRPTEVb+AQgnNBW99gqJduONo8jToyqrgx0KzbrziahUoOgln5Yk+t7kieFNIa0H9fLAKQUnKAthmEDs9TF60pvudoxnnQpqLSl1OBMwE5MUB18ACHtIr3UltftY8tklnX2FvNLMvpm5OIyRMJUPJP6zF8d3DGoI0XhAh2ptI6D7rEkkVzjeeCRzutXHqUr09t+m8e8GoSR630byTjkvDpxy2FmYnnj0SYEB7tHA8pM5Hk4Rprbz8F/PLZ4dLSrGXucHxHG4oH3FRE0cmXoJQaJt2F4o0Lg5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bhqr34Za2uPiUcL8ffU8J4t9gPeJYKC+Aaj0z93LAhU=;
 b=I6kvriZG/a75ppo6uHkF5tG5xrZHtw+g29C0Z4/8VenXTBPlImDf2qEoYgCk4F+v5k/eqr1viEaTRL1DYA4ImIG9laygPy4MkeZohK8h6dXg3ox8tA2GriB3IrbBZaVbfUK5RuzqYaVNxu+oCxfUtb3QfrOrKUNxzp7wYnKNKyz6ZpYSVljZhPQ9DETCWgGPzXVaNxG0mVPDW9p9m27r5VAIiMDCXRoRouKo2JknldOvAvJyxh+FUKPsaS+S7rupginbRkttnF//+QL6QPpOix4gjA5lTRetZdgeYufF7ujYRCZ9xw6T71Raod7vWDpHWb3tHI6wVdXKF8AYbhwrPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by GVXPR04MB12059.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:23 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:22 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Subject: [PATCH v13 00/15] Add S32N79RDB UFS support
Date: Fri, 11 Dec 2026 10:41:10 +0100
Message-Id: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADfFG2sC/3XNQQ6CMBAF0KuQri3ptNCiK+9hXJRSpCZS0gGCI
 dzdFhfGGJd/5s+blaANziI5ZSsJdnbofB8DiENGTKf7m6WuiQPCGZcAUNC6oFOLFAXvFa0rJQU
 vpdVakXgyBNu6Zfcu13fGqb5bMyYjNTqHow/P/eEMkIp/7LiljDZGSAtwhGNTnj1i3i9DbvyDJ
 H4G/gE4+wF4BArTCt6aSoFm38C2bS/iNu5LAAEAAA==
X-Change-ID: 20261114-b4-ufs-s32n7-b8763256eaa7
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=18606;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=53F1uKlm00pMMqE8KejcvFtJdt3ihPkxyo5PwiiLSew=;
 b=0qgI4nnyo5enTETHMfdIuO38Tbe6HQhhyjANwACqm95FiUQ3LNiNDs60mgbNbMYy6GvSC/15X
 htbIguXRZTQB/bhvcCk95ybTkN2b7x8ydZQgTMo1DL6YPDtI+l/5uTC
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P189CA0042.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::20) To MIYPR04MB12551.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|GVXPR04MB12059:EE_
X-MS-PublicTrafficType: Email
client-request-id: c90f7d64-2acc-400d-b619-f7982d1b8be7
request-id: 18269115-9148-4d2c-ef3b-08df576aeae0
X-MS-Office365-Filtering-Correlation-Id: 18269115-9148-4d2c-ef3b-08df576aeae0
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|7416014|19092799006|376014|366016|921020|18002099003|10067099003|261028144727099003|56012099006|261026140227099003|261022105027099003|261102123227099003|261026121527099003|261021123027099003|261102130727099003|261021121427099003|261022075727099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	LeLgPXhOiSbxAZR6Dh5Pl5FbOhhr0KYQ+7Z31iSJRixrIhwHPzWfNOpYmJ/120qTb+O2jZctjAaHj6aKR/Sv9n+o+hCIMDFHbo8m+hnFC3zHmzprXhsVCv7uteL0GoOVgklnZnDCxkKayUssIASm5BD7f1MOdQHeAVDNb0d1R7VU4qgrGgxzxEw0KHUaYKjDjc/M58c6CT+g0zgf3wSxHUfowQzHfiifLZKO7lS/xLyGaKKaj09eSdYQtjwntFeXOHIGxNy8SlepAh1oLjX+gKkL069dNTOeaxo/TGjkRPL8Fba6vzsEEs06d7LgVo7zkbEc38FePorMGETOs24JHJzrHP6RYc/i8YKshjulp0wno9HShn2GPwtB+mONzcp/YToehF4eKx0524mArUnswDUXNpgjVwg63/oYXkHyclWbVxKipY+XG9udGWqQ1s3IPwqSVIm/hjCYnJFf1IDLSDjJOWen30kloHLdneSuJTUbX71lCyCMzZ0rXBmzMGdz1mfq8v8ougTPAS0ArY0CZsAWCEMo+22TzYVN1r36hk+zwiCIxDD/2IvAS2RTabhKYRwKiNZD9p2NqUg2TCt5AMpgVu+2A6RDbhi+4zMmWSR1fvoKDlkDOsQEatryDUEFpyyy54HTsc2rWS89Wd+TUbrZoLGCwTpktTP7Z7BXbjI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(7416014)(19092799006)(376014)(366016)(921020)(18002099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261022105027099003)(261102123227099003)(261026121527099003)(261021123027099003)(261102130727099003)(261021121427099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TmR2a2FzcW15Q09hVE1jTjR4QzIrSFNLWExRbVVaeXJyVktFeW5PS2dTMjdu?=
 =?utf-8?B?UDkyT3M0Z2RQd2JlZVM0KzdjZWFBM0IyYS9OajVzNlF2UjF0SzhwelZBQVF3?=
 =?utf-8?B?MWoyN1M1ZTJRbm84OVEwNFljRGlXWmYvaENwL0dMV09QTEgwdFc4NnVwNDBh?=
 =?utf-8?B?T0FrSElBTGtJNGloTXNDZ3VibnZvUWw2Z08rcGErcHY5V1lCb0Zpa1gxLy9w?=
 =?utf-8?B?K051Rnc4VGJzNlNHWWpxTUNrMHpoOGdCc1A4K1MvbjJwb2dqY28yYzZ2NzlY?=
 =?utf-8?B?L3Q2eFlGdkhXR3duVVFBQTFSdjNlajlKMDIrbXVqTHF1TlhTN2lyY084czFO?=
 =?utf-8?B?N2RXUVNuTEhWWlBsN1ZZdU1EUWkzODNTNkhCVXY2U214dFR2L0tpU3FEWUtm?=
 =?utf-8?B?OUx6WG52NHZXcm9SVEx0L2tRMUkySGF4OFlDUHZpbzhyNG01UlhnWm9RbmFq?=
 =?utf-8?B?Z1krRllBUXJkQ1J0RURXM2UyYzc0Z2hIMnhkZDlSWlAwUEdFbWZZR2J1M3NY?=
 =?utf-8?B?OTMvc2ZkTm5tUkVNazhqbW9EZzlRdm5EUFh2bmhPNGRZOWhWOE0wTEpmYlRJ?=
 =?utf-8?B?K1piSk1jaGZacEtaVXc3SFdZR2M5Ni9aR2loTkIrTkM0TDFOUDJqR0FKY09U?=
 =?utf-8?B?emRUS2pXYnNzRjI3WWhmY3o3L0hvcTM4RExNMFpYOWpDZndnNkVqUDdpcXFy?=
 =?utf-8?B?RkdnNG5BVG1qdXhLRlBnemMzZzczY3p3UC9zQnBNU01MWXZhTXVhZ1lsR05E?=
 =?utf-8?B?MUVBVVkvMTFQUldKQ1IrYVpqSkYrOTdvcFFzOUJQRDQ2RFhyR0xKNUU3T3Nr?=
 =?utf-8?B?QjNSandBR1BjWHlZdzZsOUNZZHEydENhZ1orV1huYUY4V0JydldMYUptTEVG?=
 =?utf-8?B?QkE1bWkwTmJELzhJbklpOERCVTEvS20zSE45bVUrQjB6TUI0WDlGbDhuVG5F?=
 =?utf-8?B?TTA3MFJJZ2I1TjVKTTliaFhoaThZbGZBeU9RaDlFcUpkV3JVeURLOTNkWU0z?=
 =?utf-8?B?TXdSYldJKzBUSVk4a1FMRExuUmVXaU4rOXM0dzY0Z09HYmFGZ0xDb2lEeGQ0?=
 =?utf-8?B?MlVFQSt5MWZKU09Kd1VYYWlRMUtIb2s0WXVHZ3ViOGE5d3k4Nkp6WWpzOXpI?=
 =?utf-8?B?T1BpOGhrdHZ2UE5WaEJGclZiQ1MzOC9sN0FxNUpwdWc4VDFIMnpyOWQxbm5p?=
 =?utf-8?B?L1VnUmFRbk9MbEpCRERiQ09tSW9xZWcxUWhDSW9FeWdFK09IRnM2VTFMZ0NZ?=
 =?utf-8?B?MEFGR1B1M2dYdmI0dWZtNDdqMHdNWi9GczRaVXVzNEozVys0dktPRXFLQVVl?=
 =?utf-8?B?S2RrQzFZcVF4OUJCNjF0ZGoxWkxRaDVaR1dJTFpmQnAybWVGSUdvVGV2UFV6?=
 =?utf-8?B?WDVneHJtQm1TYkRjbXJDQ2drL1FqQ0RRSTBFdncxbzloYkN0eUpmaW1kR1Ns?=
 =?utf-8?B?ZVRteFNIOTIvYTRvUmlPV0ZZa2gzZDJRYktyNTJkUXhVT2UvNllabFI1Z2hH?=
 =?utf-8?B?aWgyZ2Z0N0gvMnJoYVBicGV4Yml5ZHJZTXErbGxDdzZGdlJLanhiMkw2SGpZ?=
 =?utf-8?B?cWZpTTBQNVN4Ymh4aXNJZk85UStiV1JtTmZreC9YTHFXZVhySmNvZmZiUjRj?=
 =?utf-8?B?a0ZxbVdkdEgyVmFQYUo2QTU0WjJUU3p4ajFqMHVjU080ZGFPVkhlMWU2Mlk3?=
 =?utf-8?B?NngvNVRTSEk1cHlmbGJzR0x0R2kxUlg5UWkyS2N2SzE5ZnM2cWdYKzI4QXcr?=
 =?utf-8?B?c2E3Y3FNVThjK2J1Sm1icWdNVWd5cTNjdTFvSmNWRXRqaXpVRzV0Z0k5MWJE?=
 =?utf-8?B?YW5PQ2ZFMld6bzJQQWdMam1ZRlIrT3h6dElLelFQck9pZXo4a1RZNHJ2Rml0?=
 =?utf-8?B?SDc3NmwrWjBDbmJJanI1ZldlbTMxZTRXMjR0Zk83V2pXd2s3OVRFTkVIT2F2?=
 =?utf-8?B?NHo2dGtvZS9sNGlxUlRqRlpPNVN2dDFtTVl3aEJXSk1QU2NMWWwwVExYVnVs?=
 =?utf-8?B?TnRBQmtHZjM3MFBhWUt3MHhCVHE2OTNIOEhpMXFzT3VBS0Jtb3ZPU3F0QjhO?=
 =?utf-8?B?UENyUzRnY2pJTENKWEFGejk3SEEvM1pZbm81S1o0eW1NVzFRUzgyNmNndDI1?=
 =?utf-8?B?dE1HRFZEOG44cWlnUkkvM293OGh2blg2c0ZXRWdrS0d6amJPTkJmNzJvQ3hm?=
 =?utf-8?B?TzYwSmZpR2JHcEE5M3o0SXhyaGpzN0pLTWlEMlhrK0hFcTZNM1VmZWZjSlNo?=
 =?utf-8?B?NGZwanBIUTBSTktQVkJ1MnZLc3oxZEMwY2w1TzZxZWlTcFZDNVZXZTlWSEta?=
 =?utf-8?B?L3Y5OTYrZ3NxL2IwRENPTmM2Ti9KbzEvbnc2R05Kd2RmaHZiQ2pBem00VytO?=
 =?utf-8?Q?Lb3BqqpwP9+oUdy0=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 18269115-9148-4d2c-ef3b-08df576aeae0
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:22.9405
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6TnKmNTGLTtrYD4is6X1EhVYCikGTFPoKkpSnwuuZzfwIDMlazkqN2ewMSlKDJ3L7aNWtcVEsyXAetRbp7AsOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB12059

This series adds support for the UFS host controller found on the NXP S32N79
platform. The controller is based on the Synopsys DesignWare (DWC) UFS host
architecture and requires S32N79-specific M-PHY initialization/calibration
sequence. It is compliant with JESD-223D "Universal Flash Storage Host
Controller Interface" v3.0, and supports up to HS-Gear 4 speed grade. It is
compatible with UFS 2.1, 3.0 and 3.1 devices. The MIPI UniPro is compliant with
"MIPI Alliance Specification for Unified Protocol", v1.8. The MIPI M-PHY is
compliant to version 4.1.

In order to keep the S32N79 platform driver small and avoid duplicating common
DWC code across platform glue drivers, the series also refactors and exports a
few reusable DWC helpers. In particular, M-PHY CREG (CBCREG*) register access
helpers and the shared M-PHY CR bitfield definitions are moved from the
existing AMD Versal2 glue driver into the common ufshcd-dwc layer, and are then
used by the platform drivers. The series also introduces a generic Hibern8
TX-FSM polling helper so that multiple platforms can reuse the same pre-link
checks.

Device tree binding documentation for the S32N79 UFS controller is included.
The SoC and board DTS updates that instantiate and enable the controller are
no longer part of this series and will be posted separately.

Changes in v13:

ufs: core: Add common Hibern8 TX FSM polling helper:
- Factored the TX_FSM_STATE DME read, the error print and the UIC result
  code to -EIO translation into ufshcd_get_tx_fsm_state(), now used by both
  the polling helper and the timeout report loop.

ufs: dwc: Move Versal2 RX rate-select handshake into ufshcd-dwc:
- New patch. Move the rx_req/rx_ack handshake on RX_OVRD_IN_1 and
  RX_PCS_OUT out of the AMD Versal2 driver into
  ufshcd_dwc_phy_rx_ratesel(), so it can be shared with the S32N7 driver.
- Convert the rx_ack wait to read_poll_timeout() with a real 1 s timeout.
  The original loop bound was a retry count of 1000000 CREG reads, not
  microseconds. The register sequence is unchanged.
- Report the lane and the expected rx_ack level on timeout.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Ordered clocks and clock-names before interrupt-parent and interrupts in
  the example.
- Added Reviewed-by: Rob Herring.

ufs: s32n7: Add NXP S32N79 UFS host controller driver:
- Validate the core clock and derive ONE_US_TICK in .init(), so an invalid
  or missing clock fails the probe. The return value of the link startup
  PRE_CHANGE notification is ignored by the UFS core, so the validation
  could not be reported from there. PRE_CHANGE only programs the cached
  value now.
- Use ufshcd_dwc_phy_rx_ratesel() for the RX rate-select sequence instead
  of the local table of RX_OVRD_IN_1 writes.

- Link to v12: https://patch.msgid.link/20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com

Changes in v12:

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Dropped lanes-per-direction, it is implied by the compatible.
- Dropped the related paragraph from the commit message.

- Link to v11: https://patch.msgid.link/20261114-b4-ufs-s32n7-v11-0-dc36e11919d5@oss.nxp.com

Changes in v11:

ufs: dwc: Move shared M-PHY CR bitfield macros to ufshcd-dwc.h:
- New patch. Move the FAST_FLAGS, FW_CALIB_CCFG, RX_OVRD_IN_1 and RX_PCS_OUT
  bitfield macros from the AMD Versal2 driver to ufshcd-dwc.h, so the S32N7
  driver can use them instead of raw values.

ufs: pltfrm: Add a flags argument to ufshcd_pltfrm_init():
- New patch. Let glue drivers request optional behavior from the common
  platform code. All existing callers pass 0, no functional change.

ufs: pltfrm: Add a flag to manage fixed rate clocks:
- New patch. Add UFSHCD_PLTFRM_FIXED_RATE_CLKS. When it is set and neither
  freq-table-hz nor operating-points-v2 is present, register the clocks
  listed in clock-names with a 0 Hz min/max rate, so the UFS core enables
  and gates them without scaling. This replaces the dummy single 0 Hz
  operating-points-v2 table used in v10.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Dropped operating-points-v2 from the required properties and the OPP
  table from the example, the fixed rate core clock is now handled by
  UFSHCD_PLTFRM_FIXED_RATE_CLKS.
- Reworded the commit message accordingly.

ufs: s32n7: Add NXP S32N79 UFS host controller driver:
- Pass UFSHCD_PLTFRM_FIXED_RATE_CLKS to ufshcd_pltfrm_init() so the UFS
  core manages the fixed rate "core" clock without an OPP table.
- Also clear the DWC BUSTHRTL clock gating enable (CGE) after each HCE
  enable, as clock gating is not supported on this platform. Added the
  DWC_UFS_BUSTHRTL_CGE definition to ufshci-dwc.h.
- Moved the local N_DeviceID programming from the link startup POST_CHANGE
  to the PRE_CHANGE hook, before DME_LINKSTARTUP, as in the recommended
  sequence. Kept the local-only CPort 0 setup instead of
  ufshcd_dwc_connection_setup(), which programs different settings (it
  clears the host N_DeviceID_valid and sets the device T_PeerDeviceID
  to 1). This additional context is provided here rather than in the commit
  message, as it explains why the suggested alternative was not used rather
  than the change itself.
- Defined the CBREFCLKCTRL2 ref_clk_en_unipro and ref_clk_en_app override
  enable bits in ufshcd-dwc.h, next to the existing ref_clk_gating_support
  one.
- Embedded the variant ops in struct s32n7_soc_data and recovered the SoC data
  in init() with container_of_const(), so device_get_match_data() is only
  called once, in probe().
- Documented why SCM_STATUS is first written back to its reset value: each
  M-PHY start-up sequence must start with the PHY in reset, and the PHY may
  still be running on the host reset / error recovery paths.
- Replaced the raw M-PHY values with the shared bitfield macros, including
  the CBREFCLKCTRL2 override enable bits.
- Updated the commit message for the CGE and fixed rate clock changes.
- Dropped the Reviewed-by tag of Frank Li.

- Link to v10: https://lore.kernel.org/all/20261103133215.1385823-1-larisa.grigore@oss.nxp.com/

Changes in v10:

All patches:
- Dropped the "scsi:" subject prefix.

ufs: core: Return a negative errno from WLUN suspend/resume:
- New patch. __ufshcd_wl_suspend() and __ufshcd_wl_resume() may return a
  positive result code, e.g. from ufshcd_link_startup(). The runtime PM core
  treats it as a failure, but rpm_get_suppliers() only checks for a negative
  value, so the LUs consuming the WLUN are reported as resumed while the host
  is in the error state. Convert positive values to -EIO at the WLUN PM
  callback boundary, as ufshcd_init() already does. This replaces the
  Fixes: rationale previously carried by the dwc link_is_up() patch and
  covers every source of positive values, not only the DWC glue.

ufs: dwc: Return a negative error if the link is down:
- Dropped the Fixes: tag. The PM-boundary issue is now fixed in the core;
  this patch is a cleanup so the helper returns an errno before it is
  exported.

ufs: unipro: Add TX/RX FSM state attributes:
- Fixed the commit message: AMD Versal2 has no header with these
  definitions, only users in the .c file.

ufs: core: Add common Hibern8 TX FSM polling helper:
- Changed the subject prefix from "ufs: host:" to "ufs: core:".
- Fixed the helper name in the commit message.
- Renamed the internal per-lane poller from ufshcd_poll_tx_hibern8_lanes()
  to ufshcd_tx_lanes_in_hibern8().
- Log the TX_FSM_STATE of each lane that did not reach Hibern8 on timeout.
- Moved the prototype to the non-extern declarations and dropped "extern".
- Report a positive UIC result from DME_GET as -EIO, so the helper really
  returns a negative errno as documented.
- Fixed checkpatch --strict alignment checks.
- Dropped the Reviewed-by tags of Frank Li and Stanley Jhu, as the patch
  changed significantly.

ufs: dwc: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Reworded the commit message and explained the static array race.
- Use the "name() - description" kernel-doc style like the rest of the
  file.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Restricted lanes-per-direction to 2, matching the driver.
- Explained in the commit message why clock-names and the single 0 Hz
  operating-points-v2 entry are required.

ufs: s32n7: Add NXP S32N79 UFS host controller driver:
- Changed the subject prefix to "ufs: s32n7:".
- Added <linux/bitfield.h> and <linux/bits.h>.
- Reject lanes-per-direction other than 2.
- Dropped redundant error messages and the remove() wrapper.
- Used u32 for the ufshcd_dme_get() result, aligned register offset style,
  clarified the SCM_STATUS comments.
- Documented the PERFORM_LINK_STARTUP_ONCE quirk and spm_lvl in the commit
  message, and updated the HS rate-select bullet.
- Documented in the commit message that the DWC BUSTHRTL power gating is
  disabled because it is not supported on this platform.

Changes in v9:

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h:
- Prefixed the RX_STATE_* and TX_STATE_* enum constants with UFS_ to avoid
  polluting the global namespace, and updated the existing users
  (AMD Versal2, HiSilicon, Qualcomm).

ufs: host: Add common Hibern8 TX FSM polling helper:
- Use the renamed UFS_TX_STATE_HIBERN8 constant.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Added Reviewed-by: Frank Li.

MAINTAINERS: Add NXP S32N7 UFS host controller entry:
- Added the imx@lists.linux.dev mailing list.

arm64: dts: freescale: s32n79: Add UFS host controller:
arm64: dts: freescale: s32n79-rdb: Enable UFS:
- Dropped from this series, as requested; they will be sent separately.

Changes in v8:

ufs: host: Add common Hibern8 TX FSM polling helper:
- Added Reviewed-by: Stanley Jhu.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Let the UFS core manage the core reference clock: declare it in DT via
  clock-names/operating-points-v2 so the core adds it to hba->clk_list_head
  and gates it across system suspend and runtime idle. Dropped the manual
  devm_clk_get_enabled() and the struct s32n7_ufs core_clk member, and now
  read the clock rate from the core clock list.
- Dropped the ufs_s32n7_calculate_us_tick() wrapper and inlined the division.
- Dropped the unused struct s32n7_ufs hba member.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Added the required clock-names and operating-points-v2 properties.
- Dropped the Reviewed-by and Acked-by tags.

arm64: dts: freescale: s32n79: Add UFS host controller:
- Added clock-names = "core" and an operating-points-v2 table with
  opp-hz = <0> (fixed-rate clock) so the UFS core manages (and gates) the
  core reference clock.

Changes in v7:

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Wrapped .prepare/.complete in pm_sleep_ptr() instead of pm_ptr().
- Fixed code alignment issues.

Changes in v6:

scsi: ufs: dwc: Return a negative error if the link is down:
- Translate a positive UIC command result from ufshcd_dme_get() into -EIO.
- Declare dme_result as u32 to match the ufshcd_dme_get() parameter type.

scsi: ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset:
- Added Reviewed-by: Frank Li.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Added Reviewed-by: Frank Li.

Changes in v5:

scsi: ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset:
- New patch. Split the macro reorder into its own cleanup.

ufs: host: Add common Hibern8 TX FSM polling helper:
- Return the real poller error on timeout, not a forced -ETIMEDOUT.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Dropped the jedec,ufs-2.0 fallback.
- Removed the select: block and the clocks description.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Documented the timeout values as driver-defined bounds.
- Wrapped .prepare/.complete in pm_ptr().

arm64: dts: freescale: s32n79: Add UFS host controller:
- Dropped the jedec,ufs-2.0 fallback.

Changes in v4:

scsi: ufs: dwc: Return a negative error if the link is down:
- New patch. ufshcd_dwc_link_is_up() now returns a negative errno on failure
  instead of a positive value.

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h
- Added Reviewed-by: Frank Li.

ufs: host: Add common Hibern8 TX FSM polling helper:
- Refactored ufshcd_dme_check_tx_hibern8() to use read_poll_timeout().

scsi: ufs: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Added Reviewed-by: Frank Li.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Added Reviewed-by: Frank Li.

Changes in v3:

ufs: host: Add common Hibern8 TX FSM polling helper:
- Use -EAGAIN while polling and only normalize to -ETIMEDOUT on timeout, so
  real attribute-read errors are returned instead of masked.
- Drop the stray delay.h include in ufshcd-pltfrm.c; the helper lives in
  ufshcd.c.
- Drop the now-redundant dev_err() after the check in the HiSilicon driver.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Use devm_clk_get_enabled() to enable the core reference clock.
- Rename the family-level identifiers from the s32n_ prefix to s32n7_
  (structs and functions), keeping the s32n79_ prefix only for the
  chip-specific data.

Changes in v2:

ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h:
- Improved the enum comments. They now cite the MIPI M-PHY v6.0 tables.

ufs: unipro: Add TX/RX FSM state attributes:
- Added Reviewed-by: Frank Li.

ufs: host: Add common Hibern8 TX FSM polling helper:
- Moved the helper into the UFS core (ufshcd.c).
- Split out an inner per-lane poller, ufshcd_poll_tx_hibern8_lanes().
- Expanded the commit message to document the -ETIMEDOUT normalization done
  when converting the qcom/hisi checks to the helper. No code behaviour change.

scsi: ufs: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc:
- Made the DME attribute arrays const. They are now initialized inline instead
  of by later field assignments.

scsi: ufs: dwc: Export common clock divider and link status helpers:
- Added Reviewed-by: Frank Li.

dt-bindings: ufs: Add NXP S32N79 UFS host controller:
- Renamed the patch subject and simplified the commit message.
- Renamed the binding file to nxp,s32n79-ufshc.yaml so it matches the
  nxp,s32n79-ufshc compatible string.
- Removed the nxp,mphy-boot-mode property.
- Made reg-names and clocks required.
- Removed the conditional if/then/else schema.
- Removed clock-names.
- Changed the compatible from jedec,ufs-3.0 to jedec,ufs-2.0.
- Updated the example clocks to <&clks 0x92>.

scsi: ufs: Add NXP S32N79 UFS host controller driver:
- Removed the nxp,mphy-boot-mode handling and the mphy_boot_mode enum. The
  M-PHY firmware always runs from ROM now.
- Added a struct s32n_soc_data for SoC match data.
- Moved the calibration writes out to static const tables.
- Renamed struct phy_reg_cfg to s32n_phy_reg.
- Moved the rate-select sequence out of link_startup_post_change() into a new
  pwr_change_notify() pre-change path.
- Used devm_clk_get(dev, NULL) and dropped the redundant core_clk NULL check.
- Switched to *_PM_OPS() macros and pm_ptr() for the PM ops.
- Clarified the Hibern8 poll timeout comment.
- Enabled Auto-Hibern8 instead of setting UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8.
- Reworked and improved the M-PHY initialization sequence.

arm64: dts: freescale: s32n79: Add UFS host controller:
- Changed the compatible from jedec,ufs-3.0 to jedec,ufs-2.0.
- Removed clock-names.

arm64: dts: freescale: s32n79-rdb: Enable UFS:
- Removed the nxp,mphy-boot-mode property.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
Larisa Grigore (15):
      ufs: core: Return a negative errno from WLUN suspend/resume
      ufs: dwc: Return a negative error if the link is down
      ufs: unipro: Move Tx/Rx FSM state definitions to unipro.h
      ufs: unipro: Add TX/RX FSM state attributes
      ufs: core: Add common Hibern8 TX FSM polling helper
      ufs: dwc: Move Versal2 M-PHY CREG access helpers into ufshcd-dwc
      ufs: dwc: Export common clock divider and link status helpers
      ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by offset
      ufs: dwc: Move shared M-PHY CR bitfield macros to ufshcd-dwc.h
      ufs: dwc: Move Versal2 RX rate-select handshake into ufshcd-dwc
      ufs: pltfrm: Add a flags argument to ufshcd_pltfrm_init()
      ufs: pltfrm: Add a flag to manage fixed rate clocks
      dt-bindings: ufs: Add NXP S32N79 UFS host controller
      ufs: s32n7: Add NXP S32N79 UFS host controller driver
      MAINTAINERS: Add NXP S32N7 UFS host controller entry

 .../devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml  |  55 +++
 MAINTAINERS                                        |   9 +
 drivers/ufs/core/ufshcd.c                          | 113 ++++-
 drivers/ufs/host/Kconfig                           |  12 +
 drivers/ufs/host/Makefile                          |   1 +
 drivers/ufs/host/cdns-pltfrm.c                     |   2 +-
 drivers/ufs/host/tc-dwc-g210-pltfrm.c              |   2 +-
 drivers/ufs/host/ufs-amd-versal2.c                 | 159 +-----
 drivers/ufs/host/ufs-exynos.c                      |   2 +-
 drivers/ufs/host/ufs-hisi.c                        |  50 +-
 drivers/ufs/host/ufs-hisi.h                        |   6 -
 drivers/ufs/host/ufs-mediatek.c                    |   2 +-
 drivers/ufs/host/ufs-nxp-s32n7.c                   | 549 +++++++++++++++++++++
 drivers/ufs/host/ufs-qcom.c                        |  44 +-
 drivers/ufs/host/ufs-qcom.h                        |   2 -
 drivers/ufs/host/ufs-renesas.c                     |   2 +-
 drivers/ufs/host/ufs-rockchip.c                    |   2 +-
 drivers/ufs/host/ufs-sprd.c                        |   2 +-
 drivers/ufs/host/ufshcd-dwc.c                      | 195 +++++++-
 drivers/ufs/host/ufshcd-dwc.h                      |  51 +-
 drivers/ufs/host/ufshcd-pltfrm.c                   |  61 ++-
 drivers/ufs/host/ufshcd-pltfrm.h                   |  12 +-
 drivers/ufs/host/ufshci-dwc.h                      |   8 +
 include/ufs/ufshcd.h                               |   2 +
 include/ufs/unipro.h                               |  22 +
 25 files changed, 1068 insertions(+), 297 deletions(-)
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261114-b4-ufs-s32n7-b8763256eaa7

Best regards,
--  
Larisa Grigore <larisa.grigore@oss.nxp.com>

