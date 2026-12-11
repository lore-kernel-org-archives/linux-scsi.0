Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982112;
	b=Rp776M3E011/a9KlW5gLV5GZ91PV9/OsOhbd6XOS1Qyvju+Z/3pXr7Ql/x0lK54ckqBP
	 F0LhphtwExzx6eUR42XineYI6v1ytv0CciOuat7agm5Vz4CdXekIJFIpuOEvv6S25oY3h
	 EYrw+ZGtEtufywyCODWeWnV4ITfOaaPN+OB1nw/YloQcLKkKzMWxdRCESwGVoOIRnk+ic
	 8ByHI/gA5uISeSJNkKj+RNpw+Lp38yMol3tz7777Y3WYHa9gywyhCzldPBLGWpT+PcedC
	 4f4PfXaDq6B0EJN4467xU5J8QjroRGpx7bq4jAq6UQt4v7exhEK5hPmGeft6gW0L6WQ==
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
	bh=JxAz13HuogQ+DDLudeziNzUhzLqrqyovfKS/aexVLQM=;
	b=emn9HC1qrDCrtkMEe8DktYYEf7jeL5ML+8/tvKrGaWrPGGFGWTZF9YwC1FvnkIv0TXVU
	 Swnv2yJGlP/YAcUqWbFKmmguEpPAFao8ipRx9C8tSAJg8jl2TlLZg/axf+iewh+e0AuAw
	 8c1GfZ/Znb4IziuA8FAqLHR3UxGzGoIUxnheDeV6M1aKk8w2A94inONA3efNorohbCFyy
	 Rms6w6KzEf4Fq9TjPZRMDk9ZkLgTv2suDux/edtnWnEfG27IzqixbM6ua8wVtKz9+Gika
	 3+1v7PU0d42+PA+cjTuQsLOfkEc74GehqAyI1AmY0d0yH6pYpWwolJfAxQLknSBd2bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IluzULMT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010058.outbound.protection.outlook.com [52.101.84.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568C160A263C;
	Fri, 11 Dec 2026 09:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568C160A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IluzULMT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BGA8Q6jZYiX4/wBN0B8Fo7Lk/lsn32vCktaO22qljWyYfVoSn2DA9UYOq2//JX+uFuatppYeECHDRgzsl0730/fVTHLaOb50V+5qUq/SheYnCpdvbSM1nUgm+5i0xxEedmpswsF0I4/6EbhDtiHdMs5T8lNYgpfzILHWBN3B/KA806Keq2QGeq+E/lL4gg8+DcY240eSdBLWf3oteA8Kyj4pkrm5B/YP34gxd6teUDVPjXrlX3PvC+KDDDwBehPfSUYbu5zV/k/b/bA2HdKN69aHBDJl4lwwM2tFtCuoh7vB4CaeahqS9+WjQ42D+WfS/wSCyJXU+hrcTc356BUEHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JxAz13HuogQ+DDLudeziNzUhzLqrqyovfKS/aexVLQM=;
 b=nbaYN4fAYoe+WEsx/7wa7jMty6oZoB5bdBUj/hBm9Gp+s8oJYwkIn963ULEl2ixYxt0ofxEiZY+2xtc/TRtbBOGVRCOCNFclyWI5HHhdR2vWNv8XKJQrz1vD0mUow6HyjkpmJu9HZmwczRIKB+ojP2nnD2pas3T2mAmKYKa5Opt8QalJyzqsf6tt5Qo7WnaCwdPjAZLkADPmy+aQ3IzYgEH6YUMS9r7OW3lgScS+gfPi2398v64Q46zlrz0FbhnD4M1Piu0oFoC2go0ulJDcbtmODfe8y701J+QHZ59PJE11tvmUrHBMsffJ++wQVGy1YbwuJTHapl26elvDDIfsLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JxAz13HuogQ+DDLudeziNzUhzLqrqyovfKS/aexVLQM=;
 b=IluzULMT6UL/iOwgTZ62So5WTRaOPje1vJIuQanGSG8JO4nnofOUAL7ME0NrW0EOVOG2hPOiNPk8Yrg52YB05RbpU0ZEvgF7JoAi+37/5EjXiPobDDsd6TCXCJsVqQ9zDOC3EcevXRJs1yjHgxZeU95uubYSt/s+0hFh3Zzybxu11cMLvQ8/mHVNnt7hFJaVtu49b89+NELzxq53V59qfzHFz1Qiv3BK3WtX1PFgcgtcMTYbkSeYNpbnN37hyGAULo/4GqJu1SdA2ZdDbGu7mS+FksMm782I6jayE3+gofCpcdNWdU56oonTBcPDsQGy8HO7zsvLwfwLiqylDgG+Ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com (2603:10a6:290:78::24)
 by AM9PR04MB7538.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 09:41:45 +0000
Received: from MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7]) by MIYPR04MB12551.eurprd04.prod.outlook.com
 ([fe80::d6bc:8ad8:510:5fd7%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:41:44 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 11 Dec 2026 10:41:20 +0100
Subject: [PATCH v13 10/15] ufs: dwc: Move Versal2 RX rate-select handshake
 into ufshcd-dwc
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-ufs-s32n7-v13-10-9c196a0a00a8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982081; l=8131;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=jdmRWX6L0vxluQ3GXwTqqkJjW7RhY2zV7ief0Ns+2WY=;
 b=Z9kFqMBX8d5lhiSFjR6cEblc3mMPn0aJcO1ztoPz8R0A4SAOgDWGVe3j7c7HM1BzridJXVCrn
 LqMzuV4U+aXBt0mfa2RmpqOKwFFAplz6dHZ/CHG4mJaXbpa+SMgiyqS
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
X-MS-TrafficTypeDiagnostic: MIYPR04MB12551:EE_|AM9PR04MB7538:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3e054823-c3c5-4b5a-a449-45d04e652f6b
request-id: ccfda832-97f3-4252-fb10-08df576af7f0
X-MS-Office365-Filtering-Correlation-Id: ccfda832-97f3-4252-fb10-08df576af7f0
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|19092799006|22082099003|921020|261026140227099003|10067099003|261021121427099003|261009223027099003|261022075727099003|261102123227099003|261021123027099003|261022105027099003|261026121527099003|261102130727099003|261028144727099003|18002099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	42JWQPeTQOBiFLh/uLR5z8vNJ5lBgrmr1x6bz8u3U7IkFy33QbBOjRSMyse+2wa8gllTAP3taQHSfztNxNHohttp/CPmMuwGLVDJ9oKgd4dKPe8a52Rp7uf8Ka/OWIMOECfS7zQquGY0J8o6OlcgJoSwPrQJz6P6RAGvWq7oCBdKtAIQ3yaKari0mZ2CdqCeUi27EJdM5pfxpo3+N1Pib3GPBFntqxToVfFx5zq2IIeWt9iCzgWqNmFfo4oDhKIdU9KpoIlCUYse7kbNy+3rCcbkmwxGljOjM6ozbEKl3EAGaDwmDEBf174dbiPpRzcCIqyI78J3/BtLXsf5Y5r4Gz6umLFY1+aqIW7bA3SKnMrnAGfVFz/WByfqiHplEB7naXP6fVX7PS7JqP6KYLjEsZXWlWaHjKic/sy53Rmhv1b6qcI1xmh+2oM8Jal9JrQ9OUNesOVRk+TgkR+md6bHLnlh6A3dAOfxyfLXXslGsGfKSLrLO2UDDExiZ5D/7zThx0PWZqXqLEHWFFD39DOEoFm1ZfIqcLKe1LzQ/znde2tOIvXXJbaafwIZjnJdujgqVWJbyAtL+5WVUmRJPy3G3w5YG/AY9Hc/I9O9bKEiljsb5EKxvDUBtp2z2jtZ/s4KM2G24Jj4dXLIHq2z/FAMrDPYR27VOUWHkjH11txxMYnbgOxZrWzIw9Kka2qzRwWC5EXNVYXifxLKxtUmnkHr2w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(19092799006)(22082099003)(921020)(261026140227099003)(10067099003)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026121527099003)(261102130727099003)(261028144727099003)(18002099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VzZzOExPak0wMWdyUWEwSkxKb1IzRG4vUFhpYW1HQXlOTXVMbmp2RVpaNjRP?=
 =?utf-8?B?eUJ1RGdSTklvS05LOUJhTGJGd1h6RFJDRFB4RDU0Ykd3MXNGbmlaWGlWVkNp?=
 =?utf-8?B?cFhCSTVOZStvZi9neXlxV2xKaThjQ2FsSFRHQXVIdmlyeXpQc0owZlRESFdR?=
 =?utf-8?B?UVgwMWx3UzNGTFFnaHozREtMNTREL2VobmtyMzhHRVV5OWdqNlNLYzdJODN0?=
 =?utf-8?B?UUE3a2lsZkppY2V1L1E1OUlRY3BTQlZmSDBWR1I5blFhdmJGWk1SWXIxUFR0?=
 =?utf-8?B?bkRqTWI0UUxJcjFGV0tISVFqMmM2ZjZUS3FhakhjeTRmM291aUVPMW1sYnFN?=
 =?utf-8?B?N0tTbVUrcHFTcE1NSDM0NXRsV3dRNUhVUlJDSEZwNTF6WlZSZmpVTnd3TGJi?=
 =?utf-8?B?RVc5cHNmb3E2TmJNTk0zRlhjaFVURWZDT2grOGIyV0ZLd3dRVGtyeHdjdWpN?=
 =?utf-8?B?MjV1Mks0Y2lHN0lSZEFxMDFZbGVOOFJFaGxDOXJFRzVOTTcxK0ZxZG41REsz?=
 =?utf-8?B?OE9JK1dLNG94WTdoM3laWVozS0wxZlRTNWo5UU1DVUU4cGM2N0k0bjVDTjZr?=
 =?utf-8?B?dTE3NjBDeExrcjhqOVdCN29UaW9JUWszSVlzRXdTUThOZGU0NTlicGtoTFhy?=
 =?utf-8?B?TDFRc1p6TVBnWE8wY2JxUnZPaFkxNXJ0VmRkalNzUFVWUExuMEs1NHp4MWJE?=
 =?utf-8?B?eWxTMC9mVnh0WDRNRWduc1RZVzNJb2Y1TDdBWFNTUUl3TTltZjV1WDRObzY4?=
 =?utf-8?B?RUJtQms3N1VkbGhFczNaUk52SXNaVWFzaE0wdXBFNGZpM3NvbVZTRkF0MnQw?=
 =?utf-8?B?L05qVlNCTWh0Z1ZMYXN0cDhnYU5jU04wMDRVYXRaV0ExYXFjWEIrVGtJYlVX?=
 =?utf-8?B?bnp4Wm1ON0R0YjRPWnEyYldYYUlmRVVtSHdtL09pbldtdFMwejJveW1OQkdQ?=
 =?utf-8?B?bWZMMDQ1MS9JVzJsVzJMNzVKamlLUEZ5bis2b1JkUVh2N2JmamdnUHFzN2lt?=
 =?utf-8?B?TDVPdEJFM1hhNEhVRXFwVDRwaHlVVGRQWDhBNWVnbEhoTVpHMkhYREVRSHc0?=
 =?utf-8?B?U3lydUluWTRTRGFvcGo1Y0tKQWE4MUpvaTllQi94SGZpSXNKaDVFNVMvc2hr?=
 =?utf-8?B?dm9heHdPVkdVdTJqdVJzREpqOHpVb3lyZlpZS21VMzVQRWdaWnhKRStNY3hK?=
 =?utf-8?B?WVFpLzNWRkJIbnAzSExrUFVNR0Y5V0RuVEpkMkdMeXN6ZFdLbXJpT0srekEv?=
 =?utf-8?B?Zld3elNKU0dqSGwxU01wbGMxSXp4TkMvd3lqUktHMUZ0VXI3cUs1WXpBRE9T?=
 =?utf-8?B?NHVsZ2wrOFNERmlxR1pVanpmbXRrcjA0L3dkMm0vNGg0bzVLUDNQWWUzYWpm?=
 =?utf-8?B?UXZSZlZyZVdObHF5RXJ4RFNFNHNFUUNCdEh2SkVKNHVLYnFFQzdLS2ZLZzdW?=
 =?utf-8?B?c0trZldEVGFVNEU2dHZXVnRNSzZlQnVQbFo0cm5KTUx0UVhEanNxOWFMRmdw?=
 =?utf-8?B?OElJYkdVZjhxS0UzVktRNTJQUzVDbnVaY2JjQ1VGNHgybnY1eE1Ud0VNVXFr?=
 =?utf-8?B?VnVISU1VeEpOUXBFV2ZWOFZOcnNVNEFIMVJNVjhpSHA4dFBpV3dVRlNoSXBL?=
 =?utf-8?B?SktNNHluaHQ5ZlVvRmNqRDJHaFVPcHNmckhYQ1FLaUJ1SitZeUYxYTk5ZERr?=
 =?utf-8?B?ckNCakFVZTI4TG9wN2xTdU5MNlhUSjJlODduZXhCZkVSckp0b0g4VFcrVkdG?=
 =?utf-8?B?WkpzdDFiTkVlempiK0FhSTdnSzNXakdpS0ZDTEVrYVphZkk1M2hBMmU2dTRB?=
 =?utf-8?B?MU1rWk1TVXBLS0k1VllKcFhGZ29oWmdVM0VBZ3BYKzArNkFZL3hKYTQvMWZz?=
 =?utf-8?B?blpNNG8ySVVaYkRBeTgrV3Q1VWJVeEwvSjFuK1N5U0tLWHV2NSs1eUxkd3pX?=
 =?utf-8?B?TEJucE9wWG5TUlllTnNHUVFtcDFBdXhCSks0cFNTTzlFTTdzYVFGV243VWgw?=
 =?utf-8?B?L0lPcERZWW5PbG9wWUJuU3ZNYzBMdnJFNzhGYS84aUN3VnAwYzlzZ1JxN244?=
 =?utf-8?B?V0V1SVlTK3FsQ2Q0Zmh2b1NHM3g4WWlpcnpVOVdxWkdLMEZEREJScGpDQk8v?=
 =?utf-8?B?bmRTcHBRb21qNm0yRFBzOTRNc0JPMjZJUWFXQU5SbUtzQ0FlNERuUmI5WGoz?=
 =?utf-8?B?WXBlRFp4K0xtSlBzYkNiek1Ra0dqcloxODY3M2g4R010WkxINjMzRW0zMGlD?=
 =?utf-8?B?YVl2ZUFrSXVIVnN2d3ZuL0pjVDBxOWx0dGJXSHRYMHBpQWtUYkJhd2l6RjMv?=
 =?utf-8?B?emFqWmFBaURlV2xlbkloMm9QNkF6Um9sM0MyQUtiZktiMDcvRkVtVGplRGll?=
 =?utf-8?Q?5MHfUWSr2LDXyZi8=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ccfda832-97f3-4252-fb10-08df576af7f0
X-MS-Exchange-CrossTenant-AuthSource: MIYPR04MB12551.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:41:44.8364
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1qNL6f+PbkDkepOQ3+6/J4CCrz8zMWv6NEFg12HC7GFbU6EBKB/jf6Lt/ussaNwZpR1T7pS/mEQRqQCv8lfUZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7538

The AMD Versal Gen 2 UFS platform driver carries a local implementation
of the M-PHY RX rate-select handshake: assert rx_req through
RX_OVRD_IN_1 and wait for rx_ack in RX_PCS_OUT, deassert rx_req and wait
for rx_ack to drop, then release the rx_req override on every lane.

Move it into the common Synopsys DWC layer as
ufshcd_dwc_phy_rx_ratesel() so it can be shared with other DWC-based glue
drivers. The NXP S32N7 driver will use it in a following patch.

While moving it, convert the rx_ack wait to read_poll_timeout(). The
original loop counted 1000000 iterations of an M-PHY CREG read (six UIC
commands) plus usleep_range(1, 5), so its TIMEOUT_MICROSEC bound was in
fact a retry count and the worst case wait was far longer than one
second. The wait is now bounded by a real 1 s timeout, polling every
10 us. A failed CREG read is still returned as is, a positive UIC
result code is reported as -EIO. The timeout message now names the lane
and the expected rx_ack level.

The register sequence is unchanged.

Assisted-by: LLM
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/ufs-amd-versal2.c |  63 +--------------------
 drivers/ufs/host/ufshcd-dwc.c      | 109 +++++++++++++++++++++++++++++++++++++
 drivers/ufs/host/ufshcd-dwc.h      |   1 +
 3 files changed, 112 insertions(+), 61 deletions(-)

diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index dcca6be5dad0..d9dc6716257d 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -319,54 +319,11 @@ static int ufs_versal2_link_startup_notify(struct ufs_hba *hba,
 	return ret;
 }
 
-static int ufs_versal2_phy_ratesel(struct ufs_hba *hba, u32 activelanes, u32 rx_req)
-{
-	u32 time_left, reg, lane;
-	int ret;
-
-	for (lane = 0; lane < activelanes; lane++) {
-		time_left = TIMEOUT_MICROSEC;
-		ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
-		if (ret)
-			return ret;
-
-		reg |= MPHY_RX_OVRD_EN;
-		if (rx_req)
-			reg |= MPHY_RX_OVRD_VAL;
-		else
-			reg &= ~MPHY_RX_OVRD_VAL;
-
-		ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
-		if (ret)
-			return ret;
-
-		do {
-			ret = ufshcd_dwc_phy_reg_read(hba, RX_PCS_OUT(lane), &reg);
-			if (ret)
-				return ret;
-
-			reg &= MPHY_RX_ACK_MASK;
-			if (reg == rx_req)
-				break;
-
-			time_left--;
-			usleep_range(1, 5);
-		} while (time_left);
-
-		if (!time_left) {
-			dev_err(hba->dev, "Invalid Rx Ack value.\n");
-			return -ETIMEDOUT;
-		}
-	}
-
-	return 0;
-}
-
 static int ufs_versal2_pwr_change_notify(struct ufs_hba *hba, enum ufs_notify_change_status status,
 					 struct ufs_pa_layer_attr *dev_req_params)
 {
 	struct ufs_versal2_host *host = ufshcd_get_variant(hba);
-	u32 lane, reg, rate = 0;
+	u32 rate = 0;
 	int ret = 0;
 
 	if (status == PRE_CHANGE) {
@@ -393,26 +350,10 @@ static int ufs_versal2_pwr_change_notify(struct ufs_hba *hba, enum ufs_notify_ch
 		if (ret)
 			return ret;
 
-		ret = ufs_versal2_phy_ratesel(hba, dev_req_params->lane_tx, 1);
+		ret = ufshcd_dwc_phy_rx_ratesel(hba, dev_req_params->lane_tx);
 		if (ret)
 			return ret;
 
-		ret = ufs_versal2_phy_ratesel(hba, dev_req_params->lane_tx, 0);
-		if (ret)
-			return ret;
-
-		/* Remove rx_req override */
-		for (lane = 0; lane < dev_req_params->lane_tx; lane++) {
-			ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
-			if (ret)
-				return ret;
-
-			reg &= ~MPHY_RX_OVRD_EN;
-			ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
-			if (ret)
-				return ret;
-		}
-
 		if (dev_req_params->lane_tx == UFS_LANE_2 && dev_req_params->lane_rx == UFS_LANE_2)
 			ret = ufshcd_dme_configure_adapt(hba, dev_req_params->gear_tx,
 							 PA_INITIAL_ADAPT);
diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index a8c3d9b47de8..757bc8aa52e6 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -7,6 +7,7 @@
  * Authors: Joao Pinto <jpinto@synopsys.com>
  */
 
+#include <linux/iopoll.h>
 #include <linux/module.h>
 
 #include <ufs/ufshcd.h>
@@ -15,6 +16,9 @@
 #include "ufshcd-dwc.h"
 #include "ufshci-dwc.h"
 
+#define DWC_PHY_RX_ACK_POLL_US		10
+#define DWC_PHY_RX_ACK_TIMEOUT_US	USEC_PER_SEC
+
 int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,
 				const struct ufshcd_dme_attr_val *v, int n)
 {
@@ -215,6 +219,111 @@ int ufshcd_dwc_phy_reg_read(struct ufs_hba *hba, u32 addr, u32 *val)
 }
 EXPORT_SYMBOL(ufshcd_dwc_phy_reg_read);
 
+/**
+ * ufshcd_dwc_phy_rx_ack() - Read the rx_ack level of an M-PHY RX lane
+ * @hba: private structure pointer
+ * @lane: RX lane index
+ *
+ * Return: the rx_ack level (0 or 1) on success, a negative errno on failure.
+ */
+static int ufshcd_dwc_phy_rx_ack(struct ufs_hba *hba, u32 lane)
+{
+	u32 reg;
+	int ret;
+
+	ret = ufshcd_dwc_phy_reg_read(hba, RX_PCS_OUT(lane), &reg);
+	if (ret)
+		/* A positive value is a UIC result code, not an errno. */
+		return ret > 0 ? -EIO : ret;
+
+	return reg & MPHY_RX_ACK_MASK;
+}
+
+/**
+ * ufshcd_dwc_phy_rx_req() - Drive rx_req on the active lanes and wait for rx_ack
+ * @hba: private structure pointer
+ * @lanes: number of M-PHY lanes to handle
+ * @rx_req: rx_req level to drive, 1 to assert and 0 to deassert
+ *
+ * Return: 0 on success, non-zero value on failure.
+ */
+static int ufshcd_dwc_phy_rx_req(struct ufs_hba *hba, u32 lanes, u32 rx_req)
+{
+	u32 reg, lane;
+	int ret, ack;
+
+	for (lane = 0; lane < lanes; lane++) {
+		ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
+		if (ret)
+			return ret;
+
+		reg |= MPHY_RX_OVRD_EN;
+		if (rx_req)
+			reg |= MPHY_RX_OVRD_VAL;
+		else
+			reg &= ~MPHY_RX_OVRD_VAL;
+
+		ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
+		if (ret)
+			return ret;
+
+		ret = read_poll_timeout(ufshcd_dwc_phy_rx_ack, ack,
+					ack < 0 || ack == rx_req,
+					DWC_PHY_RX_ACK_POLL_US,
+					DWC_PHY_RX_ACK_TIMEOUT_US, false,
+					hba, lane);
+		if (ack < 0)
+			return ack;
+
+		if (ret) {
+			dev_err(hba->dev, "lane %u: rx_ack did not reach %u\n",
+				lane, rx_req);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+/**
+ * ufshcd_dwc_phy_rx_ratesel() - Run the M-PHY RX rate-select handshake
+ * @hba: private structure pointer
+ * @lanes: number of M-PHY lanes to handle
+ *
+ * Assert rx_req and wait for rx_ack, deassert rx_req and wait for rx_ack
+ * to drop, then release the rx_req override on every lane.
+ *
+ * Return: 0 on success, non-zero value on failure.
+ */
+int ufshcd_dwc_phy_rx_ratesel(struct ufs_hba *hba, u32 lanes)
+{
+	u32 lane, reg;
+	int ret;
+
+	ret = ufshcd_dwc_phy_rx_req(hba, lanes, 1);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dwc_phy_rx_req(hba, lanes, 0);
+	if (ret)
+		return ret;
+
+	/* Remove rx_req override */
+	for (lane = 0; lane < lanes; lane++) {
+		ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
+		if (ret)
+			return ret;
+
+		reg &= ~MPHY_RX_OVRD_EN;
+		ret = ufshcd_dwc_phy_reg_write(hba, RX_OVRD_IN_1(lane), reg);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL(ufshcd_dwc_phy_rx_ratesel);
+
 MODULE_AUTHOR("Joao Pinto <Joao.Pinto@synopsys.com>");
 MODULE_DESCRIPTION("UFS Host driver for Synopsys Designware Core");
 MODULE_LICENSE("Dual BSD/GPL");
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index a76009b42088..47783625d283 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -60,6 +60,7 @@ int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,
 				const struct ufshcd_dme_attr_val *v, int n);
 int ufshcd_dwc_phy_reg_write(struct ufs_hba *hba, u32 addr, u32 val);
 int ufshcd_dwc_phy_reg_read(struct ufs_hba *hba, u32 addr, u32 *val);
+int ufshcd_dwc_phy_rx_ratesel(struct ufs_hba *hba, u32 lanes);
 int ufshcd_dwc_link_is_up(struct ufs_hba *hba);
 void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val);
 #endif /* End of Header */

-- 
2.43.0

