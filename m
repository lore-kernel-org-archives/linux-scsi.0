Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957286;
	b=kXttl2D92o0TgrvNZSHtMHIaIy5lUepFJ/I7Jtd/D703aY8UvPyXgYfIOk9FSTaskbsQ
	 rU565sohr3B5bd+G0bK5Am2ZoiMefIRssfndgiSUmpNMJ8UN/Ezp1ay/+ZXCRKJ/21Dxv
	 YHUqORs5lwjyl+h2VnqaP+cl2SlJPndMiTU6PWydh4s0UzEVtel5amJ2hM8mhBgyKbpEl
	 gdZLFgpe80/iAL4FIqOL/0PRTZLLJLqmvonx17ZaxbQIYHYHYawSh9fpULGgF7Od5T4aa
	 EY0ItoogwwliU9iJdp9jWBe4z2l8Z+DN47anYSQ5hqjNEt0D1qxZSIgyXfCuoBuqzgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc;
	bh=fuLJRPexHbeHJxnKgFqBe3d0hEcQR25uZrYZ8ULdaoI=;
	b=32ELv7BkMCgirkbzxsELyil+UdMMRieXLzBhGZ+W0bpNcpIaeBpNw+EVf8dQJJRmFyb3
	 8xK7lzux8L0zzz1c8wO8E0Udg4PYO/q+Po1IjvLtrlIZ7Lpvm+9r/9KcKbgPxd6J/zNZq
	 WpbXS+AiZ2gfJBvqJLFJ8CxIPA0XX1g1HHhBIO38z1rMdyxzG5rnpT7mYY9wyVd1AdJd2
	 8hJV72VQtXfmBlXCkYj02py/ZAKPxzfX+ytBd4A9S8mZ5F91Jw784+/D457mTizIS2Q3y
	 WQxFnlb4AyTwQB1rPxR4tndVqSqsHy64xiWhDT7nOZTYR7R3PyIeQ73w9Bh2xDtDS9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ivPWdmhZ;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Y6Z8Nftd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89393606A31A;
	Tue, 22 Dec 2026 16:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89393606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ivPWdmhZ;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Y6Z8Nftd
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEhTVI2696054;
	Tue, 22 Dec 2026 16:34:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=fuLJRPexHbeHJxnKgFqBe3d0hEcQR25uZrYZ8ULdaoI=; b=
	ivPWdmhZlfG0KHQfiknt5nCbP3EP7r9wTHsj+5WCMT3/Tg1WkWRmQqVDbeH6B0cS
	rz7YEiRPQix9tVwPJc3vz9ow1LHqQJV990O+oZp8zUElzt50BCXmE8qNLjrAUL4L
	G7Rubap2zq2BooJ7KklgHn5LAk+GUECnGDYN53XFSpLBJdIWyaiiDLBfmdeLuQE5
	TetX+tJz/9ctlwDpaohIcLINNoI2q/Z1hfDGth983SW8wy4oqBffWtKOoy/zVcVA
	IGHqjxTlTvFF3DpoMjKdcTX353RdUja6gfvJK5gdoDYqp72UHhVdpJoESuiUNDRv
	DQ1SPlFTrnKqdcbIP0MDLA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkd13s6n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 22 Dec 2026 16:34:35 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEnVZS681334;
	Tue, 22 Dec 2026 16:34:35 GMT
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010031.outbound.protection.outlook.com [52.101.61.31])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jqua4twgq-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 16:34:35 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ewxQvzZnpJiBNY5XjCQobKhLuObNIzQGwDkEDDbwf9D9BCSOGxldTEVoVhm/Rko4klwdraZnzQF/szXWA0IyNr0lW2TWwDeyz23YgPJss9EXrxAMXfxdPH10jujtJBmyAUAkeOZIR6Ku05dBAWqrFkTacuGKAgCmgjoMJBECCnflWBiDvFUbMo0jO1w0UuYzGoqH6eoYGSqHva5ig7L1UWz/4ZxE+2QlaG9ZSRYbVN7HBCQ7Vyl+KCwRcFGhPhyrqhsgdiWLsku81VEptj6JvQ3qZckEcbuO0ugfkgBKLMCN+Ot37EWCN0+Y5AD8w5TOAnHk20JQ5M0U3Hv7izZzKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fuLJRPexHbeHJxnKgFqBe3d0hEcQR25uZrYZ8ULdaoI=;
 b=CQeePOi7Oeq80SweAZkHG0xMUaxDvg4jndjNWC5/LKYtA+VDJ7T8ta8ViPn+jtRGYZn6qwKwa0WT4g1G+OPOQ/p0DudcVSt9pkBlh0e3sAV4+9MBFIkBk00QrcFbCjtyVoovawTRP3Zi2l0nOXnuemRXSYdLMDyPGiqeFIAw2DmkhJu5VqUiQaCrweLsTPedtIqKl+Wz17YOyMuE7+KipmWFe12VExBrGnYPTDNPnuULlJ5MtkBqu61ux+ukRYpBOvwiErkLuVGa8r080vndPxq2rVlf1ZjSp8Lbjjv+PBgaJzdJOFZYlbpYBGgX/kSt7BwpWylmFcm9M7PW1OzChw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fuLJRPexHbeHJxnKgFqBe3d0hEcQR25uZrYZ8ULdaoI=;
 b=Y6Z8Nftddh0TT8ZiiXT1CsvP/GLHbu2j1+/T88IC8Lv4+WUkSFjViGdF7f+X3vkuUtzCDjmko0KSfHPWPWzkoj7mHL5ck8jribqPJFxLwYGTk82kmakyvFiBh4083TAeAj1NW63A1DFkdl+kWncuisB35sa0vbKh3f494ShbrO0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c37) by SA1PR10MB7754.namprd10.prod.outlook.com
 (2603:10b6:806:3a7::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:34:32 +0000
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645]) by DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 16:34:31 +0000
Message-ID: <6b074989-86cf-42ec-bcc0-7009e41540f2@oracle.com>
Date: Tue, 22 Dec 2026 10:34:30 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scsi: be2iscsi: Fix unbalanced BH disable in
 beiscsi_eh_abort()
To: Luyao Bai <bailuyao1997@gmail.com>,
        Ketan Mukadam <ketan.mukadam@broadcom.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>, Lee Duncan <lduncan@suse.com>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220170013.3834399-1-bailuyao1997@gmail.com>
Content-Language: en-US
From: Mike Christie <michael.christie@oracle.com>
In-Reply-To: <20261220170013.3834399-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH5P223CA0011.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:610:1f3::20) To DM3PPF905D77450.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c37)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PPF905D77450:EE_|SA1PR10MB7754:EE_
X-MS-Office365-Filtering-Correlation-Id: ae4f528f-9a7c-4d60-0fec-08df6049748e
X-LD-Processed: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|5023799004|18002099003|22082099003|261028144727099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261021121427099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 J5r1SgDEAfnNSuFxDwgSyv6WcZ6WtbGScQXLXhCzxY8f9U4uEYiegVxRC/sXRUTo65iOoSz+5eZPW+F7qaPhmGcABSfqCMpOKTFP+M6CPVVgqhypPUM5Cx5A+GcTBQQjDexBbX25bMr8z8cX3SFekByVhd9OUhFiKV5m0sChFLxLLrbYK+K9CAzJp1zJfI98+lM0KBMVbvDyyqQH23fewanZNwmcf7zvk9jLFbe2FN+EoaiRtWTILaPzBXaRLhPaYTZiAmH8ffcv2OBn01GT/sDDep0knvdU+w79P7MuMgSBPtKFJjpv0nwkuwJ/xs320nRTfoql4/yX3rstYO9gMwykzaG+QILSyJ9qH7iEB1sRGUTi8B4Fs/UnO0/W13fZftd5DhQKaUG3sRrMndzwkLl4+Nr9YhUYdHTbFkmABRskrgJvVL7dDzzT/Wk3Gs+6fQ4fK5cGJ9iAmcogdJBTFRNaORbFGc8sgaOdXQzxqcu8o/VgPjJP37ta6Mu1IbNJjpyljSpMdaa/MwVIPHQfEAlsm56HiYvpqYDwZxtwOsOyYLKRO6st0WoMCG/ynX0XYlew4oA8nVb6zELhUpKfhkIdeXZuWlmEDBaFOYCg8hFPvTBlV4jt75ddfiUQ8e7RNvoq103Ig6QDZwNSTRhSEjcsWqzeVafc0NoT69DOvsw=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF905D77450.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(5023799004)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(10067099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?dFFEUHl5bGVVUUhYb2VEWkVzRzNOdWErT05oZFhaNHJNYVNKVkFXUTZoajFV?=
 =?utf-8?B?dS9aUUMweUtqZ0NVN015bURVcDl3b1RPMmxDK0Fma3hMaS9tWXVvNXkvUWtl?=
 =?utf-8?B?Wjl1dUJIcExSNHBTbWJkMDl2bnBTTmJvQW52TVV2VStNY2tEYTNKcnJyTjVH?=
 =?utf-8?B?c1JDaXZibW1lejMzaVZHcWh4N3BYT29oa01TcW54Q0ZuNGg2V2M1bzFwZTUz?=
 =?utf-8?B?OGtTSUZNQjJhSXpJd3dKNDVSTjlKS0lwdE9JdmxsNDFIRlNxdXM5RWpmcUFv?=
 =?utf-8?B?dUZhZTI3UWZ6eTd6L2JDWVBrUGU1SHBueEZMOTgxMFNOVytpalhvWVBRVHBt?=
 =?utf-8?B?UXpPeWM2WFo5S0F5TklDNVo4TDRlQ0k3WE9TUC9JTVpOZGtycmNLcHYxRCs1?=
 =?utf-8?B?Q3JZRVhUUVZ2T3lqQmowWmVZM05nUkdsc1IrR2pOWHdqMnQxdmRvbElSY0pn?=
 =?utf-8?B?elpXeDNJTW9hN0hVOHltRzNHSHRzSk9ZSDJoUVFHL3kyY3U3NjBrR2FtbVBo?=
 =?utf-8?B?M0poVWM3amdLaU5PSkpLZWMreWhkalRsRGRaU0RWWFhwZVJ2MnNYNytxckR1?=
 =?utf-8?B?Y0hPaW5WWUw5Mm5FVXBNYkwva3kwUVdYaFpxVmUwYThlZFBZdURFMjJwTVRo?=
 =?utf-8?B?Ym9hYVlPbnE1N2lOdndQN2svL1h1WlRFTWRXU1g5eWtJamlNejZPOStIUXN3?=
 =?utf-8?B?Ykg1QTUxMkhYdENCclRvbGlaNnliVGF3cDlnRlVPUjZFTFhFbWhneHFaZ2xB?=
 =?utf-8?B?UGl5b09DNmVuVk81NmYrZ051dVpRU3VMMEtOYmNReFNuZDhyZ1JyRVB6OFhD?=
 =?utf-8?B?VXlvRFl3TExmcWdHcTczRVE0dzNzNHYxTDlTUjBsY2Y1QUd2bTNLcDNNcGJD?=
 =?utf-8?B?UlpEajJ1Yk9XeVNRUE1pbVpJWVpLdWVWQ1prTVRUeGxSanVzaWhhWG1KNjVE?=
 =?utf-8?B?ckQrSU9KRElDUkM5MGQ0Um9TTFFGMHoxblBENkFwSE5zOElJYyt4dU9rTnhW?=
 =?utf-8?B?NVlmaDFLdGRFYThVbDlCNVkzZmYxVFB1VmFBZ2x2UE1FSjZtZ215OWZDaFVw?=
 =?utf-8?B?VVYvbXgrQVE5ZFlHeWtmVkhuY0RjK2F4MXJ1TksxT1dXU0dmdmZkKzJBWk45?=
 =?utf-8?B?TnpaV3M2UnN1bnFOb2xsOWFSUHVZNnVldWFYZDBndUxndFBMaldkUnFkbDNl?=
 =?utf-8?B?cy96Wnp3cE1wR0d0UkcxZ1JmNWZmelRRazVDV283bDhSOWk2TXBCbkJyMVdz?=
 =?utf-8?B?SGFZUGlwR2ZYQWdraGNpSDEvdWxpZWk0K0wwUm1xaTlEQUJFWGllY2lOYktr?=
 =?utf-8?B?Qmdqb1VmRy9zcXppMFBRUXJvK1BGYXVPaFBuMHlOUmJ4SjRoS2k1aHdwRlBv?=
 =?utf-8?B?MzYzRUh1K2Y2VVFyTk4xWFZVblVPZU9ucDJnNHNFV2lqTGowVHF4WjRta001?=
 =?utf-8?B?SHBJQ3lqbVp2aVg5QnV0YlF4dndDTC83dHRxazQ5UmVOOS9oY3NtR0xmRmZr?=
 =?utf-8?B?S3Z0bW5mY2UwOU12YUdHanVTMnoxT2RMRXBRcGxFUWNRTVAvNVBSNkRPREVr?=
 =?utf-8?B?QVk0MjRabjFXMFUvaWpyWGs3ZmhGMk1hcTBvenJnak9jRzkzcmpWdnZqUmYy?=
 =?utf-8?B?R2JlQXA4Y0Nvejl1SDdzTUhGaHBHalNZR0R6bVovVDdwcWszSHNLWGZiaEkx?=
 =?utf-8?B?VDVaY2plZFpHTHNkNGd5NlFWU0VmMFVtbkJCaWR6NEljczJKTU1INlJ4VkhO?=
 =?utf-8?B?d05QTC9vTVNmOUE2YUx2T3dVd2h1OGd4QVhHdkVjNnpRV1BTclo1UzQ3alE3?=
 =?utf-8?B?c21MTkZRcExXQzZ6dm5zVmhxdTJITmpWSlNtZHlrTnVFY2pHMUtSTzR2M25K?=
 =?utf-8?B?VHRxNm9FR2lCVFBmallKMjQ2L0ZZWmpZL1plc0RyQkh1bFBMZ0ZuNysyRU5R?=
 =?utf-8?B?ckFxZm0zaWJlekMvcU5zMFpxcStMTjFtbDdVUk5xeXBQQU0yZldzcmVDalUv?=
 =?utf-8?B?RWVqU1hpN1lZZXVhNGswbno3Qk1BSzhKYk56QnRuUmQvTEhzUUZaaVE5UFpN?=
 =?utf-8?B?eXV3U3Y5MmpIWERYQXdsYkM4T2JvWFd1TXhKbDV2aXBmc2RMWWkrcnJkQTN6?=
 =?utf-8?B?eWI3aUJjSk8vVG1QM1VpdFRqMkEvRWtlamtxVGpzZEhIMXNDb3k5b3VpMjJQ?=
 =?utf-8?B?NWNkbmkvUVd5aU1QQ0lEam9mZjA0ZjcrRnFNR0tmc1pyOTdMNXdjUEdzNFpn?=
 =?utf-8?B?dzIxT3hjcWdIeGVvZSs1N0ZucXBjWUlRZkNBUm1FUVV6QUFXdVRxR1h2WHBT?=
 =?utf-8?B?ZlVEY3NNdDdlSVE4VEo0R25mMTM5RGYwYzN5ekEzUFdlTk9DRXpPK1FHVGIw?=
 =?utf-8?Q?BhsHOFiSeCLjgv3w=3D?=
X-Exchange-RoutingPolicyChecked:
	OlKCnqoRK/nVfu0FprOjRT/sZA4AikBpilrpo1Eu59F1fBbTErh8G0XKoezWwBscxtTpr+pXhAdG3o/tk/IUL54l4/LDUNJPp+cUAD21iz359l9/BzpcjhCxDWuLLEScIl97Y+R3CLUAhQV5/QSdWd+3Kf2hAWrlIrUxiHoX9OyADb+9z7no6O6Cl3y4MiL86ko9jmvwdog5GwPC3/JStKf5Tk/kewlrV+SXHd9cuYCc5Pe9TRXCW0WnpO7wy2J1/KonvORwzl4GDqKM8qnhfPV9a6GTs8M2b5LDMfRp7hMhipcd48HjztfUUMI8KDT6XRr+ZqRXZagWQI86BwyTkA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	F1Hw2qkylFknYzr87FbjwSsk80XZyjCiALKheZIgdUhn7e+AfQnvcbVLsAIC1Uo8GrBs7v1tDYMxUCQQiRqCcxdhfSK0hvi+JwJXyLVYNSMhtPeRC1WwwEYrakpRcFF9HrwKCQe1J39srT+DLIY6iXyQY7a8jxYdFMtP6tPLUIiBim5IIun6+MKNRvKdW+dz1tuED2FYseFHsBcYpWuydSyYwEBLqnD6FPX2oK8peuNQoJpEVhWnpyQPVKxZOX8HdkXdC50WBEEybomCktxXtArPQ3n1mxguCCrcp7TBlrko04/SLbYKadlZc7bdeXZvKMrJqUlVjWE7Is1K80e/f5UY47bc8Hz4S1QDstwb030VYXNjzSWHqI9yg3RgFlPLdqR8dRYpM4CzAxKM1Ko14zUkKMFRrY1NuNHoXSdOGmQg1elW/VrLVAV6yZy49yGNSrm2W0h848ISk1OpyZKm0sTxqzv3RWPAFruczCQPZz02jX3A1wTN6ZlEQ+dDXIK+Bgz528N/dKB6fYSeZEosUhFnxPzaHEGQ4zyVhtk+AlMu1QWHhqcrSIGtL/my/hdqvNeF+U0DiNArx4cmvb33GgRWgf9lNR3ZnM9c1py5t8Y=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae4f528f-9a7c-4d60-0fec-08df6049748e
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF905D77450.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:34:31.7426
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QkM+V/5tPF2S3vaX8ouUEqEcLhnByg2odzN44HCplDzEBSJiVfzhWWzrtk96SyONC9ruzxSrzyWZB7JWqYfd9RgyRgUx0qnqDFk9MqHLXAU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7754
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 mlxlogscore=999 malwarescore=0
 bulkscore=0 suspectscore=0 mlxscore=0 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220049
X-Proofpoint-GUID: r3bKyU2pR1OgpoCoQrJXoQKq_QMJ23Kn
X-Proofpoint-ORIG-GUID: r3bKyU2pR1OgpoCoQrJXoQKq_QMJ23Kn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0OSBTYWx0ZWRfX2TYb6SQg7QCe
 OUqYGEwC43MinUwPJHwzE/4q7/5yVXMIWpkQkFg5JxYsbE6rWcQlz4M0m7DMi7DgRumOdNFff7k
 6Iacvm72CVNlPRgHV2GVL5fFD4t2O8cGQqxPClHu9L4Xo26tSrlm
X-Authority-Analysis: v=2.4 cv=ILiXmQvG c=1 sm=1 tr=0 ts=6b2aa69b cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=pGLkceISAAAA:8
 a=yPCof4ZbAAAA:8 a=YOwJKDso_RvjAF8xheEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0OSBTYWx0ZWRfXwx4RkSRXrwqw
 XH1oTo+osf6g6kvuEN5OBdd8M+dsGAa4xs42QXRHEo1lozm2zg94n3eXpE6gHzuIqfFYlGvuIjX
 +0UOetXYpyxNv+LwTAWYNp664MLavyTEr0d3wlLdABgJ9TxqVZlGu/g7L5TjcUI7KWPLEdarUTH
 MfwGHhrA3Bkslh2PQNewySehKWNVWKQ5uKJ8l4Vvzz2bYpjmhytKSH5A2g2sTpqYpHk9f1T8Ezm
 PJBcFPU1XOBZyrKrmi21F6Lz0dEQMya0bRa8i4/LTwEZy1XdFPqa1vgi9llRY5b/7aplGZEhsCK
 zVpUWlHxpbPLhvzMwTM9hiPg91Tssx/49vdej107P+aaqOnB8UMLnCIXsjXJ46POUXvSY9Ux/NH
 6MDPYo+m9+CsX88/Lm0XgLfehbGtjFZ+gXUCEaUBdSdUDAzB5DMGmIxk3YgDW8Xu9IYEkmgYVKv
 Is51Wm0wdnvz9rfP1uQ==

On 12/20/26 11:00 AM, Luyao Bai wrote:
> beiscsi_eh_abort() takes session->back_lock with spin_lock_bh(). When
> iscsi_get_task() fails because the task is about to be freed, the retry
> branch drops the lock with spin_unlock() instead of spin_unlock_bh()
> and loops back to take it again.
> 
> Each pass through this branch leaves bottom halves disabled one more
> time, so the SCSI error handler thread returns from the abort handler
> with softirqs disabled and goes on to code that sleeps, such as
> beiscsi_mgmt_invalidate_icds() or the next error handler step.
> 
> Use spin_unlock_bh() on the retry branch to match the spin_lock_bh().
> 
> This was found with an experimental script that looks for a lock
> released with a call that does not match the one that took it. We wrote
> it for a research project that turns review feedback on earlier kernel
> patches into search rules. The hit was then checked by an AI code review
> agent, and I confirmed it by reading the code.
> 
> I have no be2iscsi (Emulex OneConnect) hardware, so the path was
> exercised in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c, by a test module
> that calls beiscsi_eh_abort() for a command whose task has dropped its
> last reference, and clears task->sc from a timer 100 us later, as the
> freeing of the task would. The handler returns SUCCESS with bottom
> halves disabled once per retry (17 times in this run), and a
> might_sleep() right after it reports:
> 
>    BUG: sleeping function called from invalid context
>    in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 77, name: insmod
>    preempt_count: 2200, expected: 0
> 
> With this patch the softirq count is the same before and after the
> call. Not tested on real hardware.
> 
> Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
> warnings.
> 
> Fixes: e1c6a7ec1429 ("scsi: iscsi: Remove iscsi_get_task back_lock requirement")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
> ---
>   drivers/scsi/be2iscsi/be_main.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
> 
> The test module used for the reproduction above is not part of this
> patch; I can send it if that is useful.
> 
> diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
> index cadcaefaa8a5..fcc38d47b497 100644
> --- a/drivers/scsi/be2iscsi/be_main.c
> +++ b/drivers/scsi/be2iscsi/be_main.c
> @@ -240,7 +240,7 @@ static int beiscsi_eh_abort(struct scsi_cmnd *sc)
>   	}
>   	/* get a task ref till FW processes the req for the ICD used */
>   	if (!iscsi_get_task(abrt_task)) {
> -		spin_unlock(&session->back_lock);
> +		spin_unlock_bh(&session->back_lock);
>   		/* We are just about to call iscsi_free_task so wait for it. */
>   		udelay(5);
>   		goto completion_check;
> 
Reviewed-by: Mike Christie <michael.christie@oracle.com>
