Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395705;
	b=zQ4VgS9yUCnFlbvGzIXI+VzyrSbadiJZpXqSKmY/l/SevPqU0YZFvfWC2QCwWQvoWCcj
	 vobFuzVwZ1pc+brjWYDwQPXLoBxOUS9CZLQqHt21KnXtuWu3LZOVlCN+zdw4WKITtHWld
	 vDZVqSjJojAtkiXQXAsK7oAXMOxfDAlxD2nwoU816mpBiXxwRHrYI56Puic0JBlZx5yw9
	 kaSJhdGWtHQApvmH0zIWGTF8BxF2Nsh9NhLucLwt/fojtXeGg61ULrg8qeqyGhRImho3F
	 7x62z2TOjaH7qQTz1LazlX4CGychIi85CA+806zXqyWazpEG5gdehJY8Z8gtLpS1ceA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=pRmUFT4yRK1C2F8/MON2DkF3sXTwT+4qBrUtKKUAxTw=;
	b=NALeGxfLaKRIZYAZMw7e6SX9pM3m5G3vSzPVVfcilFkxwJ4s82q2qGnRwHXcksyCRTCC
	 BxrkjqjQiP4raqm6Id6ht19dHZnKq83r0vpXjZnRHdBlO7uySP7zRF01F6RgmcAPSbfMQ
	 2Tjs+C1wRozLBa735CRCS0cgJANV6+w1Qx87/8ZXyW/eWyExNip1bOIyfyKEWxA+1OaSj
	 o27aeiYUieN8CtqrvS50ogyALJOyXVuKJfYHD+RASSmrbRt5C77IvdDjhkpG/jaQmsddk
	 g+6eeWNzBXMOD4nL+IwdQ0IOUHaT5um1Xyb0ad0Fjnz4XKSydgcW9BVYwH+DgcCpLMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Y5DW3lyz;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=TMOnuyHw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F28606A31A;
	Sun, 27 Dec 2026 18:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Y5DW3lyz;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=TMOnuyHw
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BREZRJj3598595;
	Sun, 27 Dec 2026 18:21:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=pRmUFT4yRK1C2F8/MON2DkF3sXTwT+4qBrUtKKUAxTw=; b=
	Y5DW3lyzZXLfMN4wwVbsBrklD/GJE2vn5B3fe9EHPwtFw4bQceF7nafxOAlNq7tO
	tmjgqsumiZkW3G+spjwrcj5zlflaAiGZ4e+TV7QB6RRHuPgws0pW44SGLrnTClnh
	CJtf5qbIx05rUrAB1xuGAKPATEYTWZf1YmBDJCoZobtvHAljREpB2DSaqylsptKc
	QEzOGl4hgRG+3SDmMkLNZ0yE4YUcO0/JDgx4Y2Srvukc/+FBQ3mUpJJK+eQx+4nb
	xX2NGk93jbWABTS/HEs++x/gBRJ+naJvVz9vdXX93DKI9/qOgdE02O5yc1LHRR40
	2dXDdOJ+GbJqxYImRxRGGw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt64rrukj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Sun, 27 Dec 2026 18:21:37 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlbmq1513527;
	Sun, 27 Dec 2026 18:21:37 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013063.outbound.protection.outlook.com [40.107.201.63])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4ju11u5ap2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sun, 27 Dec 2026 18:21:37 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uWIm6Z5bUiOwmKAN7iv+xSGhD0wZPIgRgGlgD7C0NB1wqhFhiC8zs0ybaT+uzXnftOq5/lvwVHOEpL4J1FaHW3E9Fz49jEScJJ0ijSk3C4o6sFqHbPnN39pmyTPCHkqNFdKtOceHZ6u/sTdfBODUk+vEvB0Tqrz+XfOeS1X7QcPeP6UGiyL4qxr101dSZSCFBSop9b9HDJwAjeqiUmCf+ejiUNt2b87Jyp2KQe3i0JKKBh+lmGdaDepfDGVuga1GxsPmfHWi0Qlby3zxyvJm2mGrHcVdTW1vjzjlXNd3AZD8Tol2tFtRU9DUxQzEu4MYQD10QEUKma+IfBty2XT/sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pRmUFT4yRK1C2F8/MON2DkF3sXTwT+4qBrUtKKUAxTw=;
 b=okMoB226ur8bAPS3/DYIVMK0JOUEwMuihoMVT79Jy3l0xHSmtzjDhNirrw/gZGPXqOLAzsl37g7cNxqFVBsf+OTJzRUdS6dr+Yj3s1M6tjHHFY44d5BZ9j+PLK2378YK0FP1/O2VPCprFGXxIZ/4OtK7zcd/+Cdun4JkU9lqUl+QaWvW0ainuQg/3dn5r5Lc247lDT/InZZMII8Y4dJ7o0V4Ym/t7CIs0D1eEMrU2pBgAU97qUeBDKGW9JFlZeYSk5iWPfTJu3kctPxl3hEyqS5559/KfZvGybzIvU2kbve5CzpsHY3usz3GolNPfHR0J3dW3dylKdFtK55LNs4OAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pRmUFT4yRK1C2F8/MON2DkF3sXTwT+4qBrUtKKUAxTw=;
 b=TMOnuyHwer9rZDzkjmwsjc6GgqitXshF5ltm66Cj5hOH0IP0JR4D7E7KMCTJpN89xQIYYqYFUo2mDdYPVJEzuflZ1wPaKRsXk6kzGcJmY5ElAL3PFC0m8trYfGs5zcJDpafcMDcG1UMrqFKKkQppzqC+PYsJOHFvM3YvrVyhTv8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c37) by SN7PR10MB6977.namprd10.prod.outlook.com
 (2603:10b6:806:344::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 18:21:34 +0000
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645]) by DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645%7]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 18:21:34 +0000
Message-ID: <bdfd7d10-06a1-4b91-8de0-c17b513ebb96@oracle.com>
Date: Sun, 27 Dec 2026 12:21:32 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scsi: iscsi_tcp: queue xmit under sk_callback_lock in
 iscsi_sw_tcp_write_space()
To: luob87709@gmail.com, Lee Duncan <lduncan@suse.com>,
        Chris Leech <cleech@redhat.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>
Cc: open-iscsi@googlegroups.com, linux-scsi@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <179836559395.358.4098647682471268884.iscsi-tcp-write-space-uaf-v1@b4>
Content-Language: en-US
From: Mike Christie <michael.christie@oracle.com>
In-Reply-To: <179836559395.358.4098647682471268884.iscsi-tcp-write-space-uaf-v1@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR07CA0059.namprd07.prod.outlook.com
 (2603:10b6:610:5b::33) To DM3PPF905D77450.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM3PPF905D77450:EE_|SN7PR10MB6977:EE_
X-MS-Office365-Filtering-Correlation-Id: 31c72a13-bbcd-47af-6f2e-08df64463cbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|366016|1800799024|23010399003|5023799004|56012099006|261009223027099003|6133799003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/KRrWsUqC/msKZ53cdWsdnjaFAbzeh4l4aZi2gLuwJqZ8QnlBU7Q9srEk/+q0wSwpfIXYu8bWyMkFoLb+isaYAHv6i1huFxncrfrGj6NmQ00c/+GA3dwEv8/RZHaOBQUhO0WZtPuBqIRjRBpqycNBpVar4bLriLDqV0VzDK9BCQu9eBpgpMGzfuXnlD7kB7rgwiiC5rr/uemKfDd1NHMi89k2xBIdUFNiH3ywqqqgqKo0K4YERbGHmJVlCCC9XZGhKdIqula66V7ad+1Z7rGShdNUElrolaWVnOZ1y8d0UK1ukX/ifurF5v+WGhiGa/jl/vGD24GR1ThTS9snuH3qaAnoMlDgMGRUsPLnxV3Cmc7KLKxhGzmWuz1kRSOT0w+UXsNcV/4WHUueR+4ZcAVY1JytmP5+tjFw80hb23xTcLrOjvMxwcZcxEBZCF45ZV1YGByYak4hBd4FvAcGPTxl5bF5iO9LdCvBK0RL7njWA+UCXL0GkD1UI0vHnP5jvuf4OBiLvfDitw8pUIqGmcW0ao6iaE5soyFITDmipIx3BYxE1nB8rhj8mEDSDsOtNEOWPK/7nPOTUsh8E+HG0k6GLl2J9fPm4RdeAvWQnyGj+mea9Lkg0nWzOCPQBZIFasdR3kaR3Bxy6B2SMSBZqGSSpm69UJkV3cyZvik7OlLe8w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF905D77450.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(1800799024)(23010399003)(5023799004)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZW9NL3JUSU5OdkgwRHZUOGZIWDNxQ2o2YmlvNWNVZkMvSGtEczR5TFVkYm1V?=
 =?utf-8?B?TEh5dUNiVGlxS3MrTzVRd1krZFlqRVdraGVYUWR3Z3RsU1BKdmVxR0ZDOEJM?=
 =?utf-8?B?SDAwNzlKSTEyRVBIbTY3RVJrQW9sQXRKcTFsRVVGQnJnRFkrZnR3Y0x4c1d4?=
 =?utf-8?B?dmRXRkVDSGd0aVdzOFdMd0xkbHkyNG9ZaFZXUSt1Y0pST1ptdlozdTgycUtm?=
 =?utf-8?B?S0hibGdBcFBMMXV6SlN1M292cElVMlczMkJ2djlqS2JYZENkODUwcU1QbXVB?=
 =?utf-8?B?SnhvaUJ1Q0pDeTZsSENTRk10aVQvQjhuU0JnSVE2WG0xb1c0bmNaOVlNc0Qx?=
 =?utf-8?B?a2twS2hDQ2NuNUIwK2lBZHV5Q0MyKzFGNDBEczlMbDltNlQ2WDdsYmJLd2FJ?=
 =?utf-8?B?UjVzTmdPZXhSQ0JHcFNETTF6aHhicFMyRHU5R3BmbVBON203ZGxXNTluLzBJ?=
 =?utf-8?B?Ylk3cWhzV250eDVGOTNCRlJvQXhyMU9GL3RiYnhwNzVvVTUzdXpYSjUvZDI0?=
 =?utf-8?B?cCt6dHNhMWYra2RnTDI2MFJYYmticFk5YlVSTmRlR3c3djZlSnNyOEtxUTRG?=
 =?utf-8?B?MlpSZEFWYktHWXZZanhYL3V6ejQ5MWVxY0lsTXRha2dvSzVaRnFLaHVsNFZV?=
 =?utf-8?B?R1dtS3g0aEJCanpVUDJFOFA5dGs2L2I5MmkyeEtsQXFNYzRvLzBDSlF3RUl4?=
 =?utf-8?B?bUtJTmoxK1F0cThPUUtmTDh0cmlhZmJLLy9jVXk1aVkxTTAxQi9IRWZTWHFa?=
 =?utf-8?B?aU91VVYybXNVYzM5MnVFaVgxMW02OHUyK0VNZXE0T2hQLzFWTm5VMUx5QXll?=
 =?utf-8?B?SVdhUmhZT2JIMlNjeFlZS2FnTjhGb3hzMTVYUWNuaEcwRGRRcjJTSWM1azFQ?=
 =?utf-8?B?T2RWSXB0OVlmaHZzdDFhUnFTUWR0UFdiRC83d2FPYTFYQmRCWXBheE9ZKzZP?=
 =?utf-8?B?a2EwclRVckZrL0tiUmMzWEUyZXRSVTIxS0IzeVZHa2tKNEJmT2xsSXFIK2lP?=
 =?utf-8?B?UlJMU3RkOWFUUGhVd0RkQXRFa0hFR0R5bXBWbVNTZkNXeGR3UWZwdnJ6SkNy?=
 =?utf-8?B?SGl2c051THJMd0V0L2JUYjFKQzBPbDN0T2VQWmdTbWFsenNHRUJBSnpsNDc5?=
 =?utf-8?B?d2lEbjlFRWJUVWlWMVVNeFp2QklxMk1zNEFOWTFzMkgxOUMyNVVNT1ROZjRr?=
 =?utf-8?B?TmxTaFloK3lSWUV5Nk9wQWJ4MVIrMnZoUkljRkJVOEFWWG5zUFQwKzVhRGhu?=
 =?utf-8?B?ZXBuMzNKVm9FeGxwdGNrSjJUUjZhRXJqOWZrVk5kQ0ZoTTIvdWpacmlSY0FM?=
 =?utf-8?B?ZzNLSDlqZ2NsR2haV1l1dmRISHBrcVhVNFdaVm1BdUYvbjNyTUJJbEQ4NDkv?=
 =?utf-8?B?d0dkMnJaR0drTGt3NXE0c1pYTGVPa0tRdjhkYXV6U2VhclBGcSsyb05GRzBS?=
 =?utf-8?B?UGMzcHZmZlR4d2hTSE5kUUsyWG1jK0NodFlVYVM0QVFSdGhySnErNnV1VGlz?=
 =?utf-8?B?ZWZ1eU1RcWJ0b1JTdFloME1pUXVya1E4ZkRLd2JrYTZJMEl3UmFiQVc1Yisy?=
 =?utf-8?B?NFM4SUZQYVl4U3hOaTBjc2J5V1RxRWM0bjJvMW11VFUrQ1hUeHJwUE13WkpW?=
 =?utf-8?B?SEVZZjdybmRSRzdNWjljTitZTUM2S0lOU0NjaWpYMzl5ekV3d1gwcCtZK2h5?=
 =?utf-8?B?S25JcG9CbzlISXJEZ2VUTnptbkpmYlMxSzRNd3RPbmI2ZjE2NXlmRkhlMm1w?=
 =?utf-8?B?MmZnektQamJ2QlF2cTJpL2RWZkF4V1B2eVVjOEhxRVZQV0VHN0J1VkxRQmxO?=
 =?utf-8?B?cXFPVGhQb3N5ZjRuTnR6MnNONEFaQ201MlRwRXFXdFMwMCtpcHoxdm45ZUFZ?=
 =?utf-8?B?SE96UFloU1kvL1lSUEhCVEZWOXRHb3RoZi8yWGpaQmlTM1ExVzg2QzRPTUdx?=
 =?utf-8?B?VWtDQlNOdERTSkplc1lURTM3dVA1ZFJiY2dIWS85VFlERnA3ZDVJeWtjalZ2?=
 =?utf-8?B?OVB0Y3hsdnVBTGZBS3FodkJnYjFVdWxscU1kK2JWV3BHUTR3ZjV4Mno0UnpN?=
 =?utf-8?B?cUNwNlNKNzQrVXpnWllWZWNYKzZhODZCNlVIWG1NZTRzTFJ1eXZaazdWaDlS?=
 =?utf-8?B?K0NKYXNHR3FXOE5haERmVFdJbUNqMVNKdkpxNnZpTkhYSHpJTk53dGJYdCtm?=
 =?utf-8?B?TXpDOUxGbzZsTmYzMnlJajRrZUtOSkJXT1pSb0ZBdHMwQlN1WFdVUWxTckJi?=
 =?utf-8?B?V29YT1crNUtGYnhIMUtlckVYVjUyUSt1L0piUzlEVTJoMEIzTFNjZ00wTVY2?=
 =?utf-8?B?VUxMTG9TUHZoYXdnWE9KMk8yQ3E4aHlKR2RXL24zSExNc2RJN3VpV0hXWHBH?=
 =?utf-8?Q?hkSEBy1UlDM8/Gpo=3D?=
X-Exchange-RoutingPolicyChecked:
	McgG8ce4MywlWoKAqz1TUT5Dpl6u2MGNsDt0JDQN5xpQVwUSSB/ivYYSzYvC8YloyocD6OX3Xh2OfAYwxji0PTaKjnr+DMFfDpF9XHVFB8UFW6yrtNsBjxXk1zjYzlyO/llqDn7L6n5FFlRu74XZrLNN2FydivrVXT8OeEqFk1PICp3GAj2fGqIDQRQ+86h8xPp9Fjn/tzSLR8TVrzvQEUypg3VrDx6xmCQGhJ+KBX9gAZtGu5AbShjukD0K0fxuyrm6gTOgwxdrunAGkQ0pAlKjjvQPwpy9Y28PDqtNzf3XRB3/Zp228QFV9CO7GqmBzQhFcHgc+VUF5YJrq4Dvzw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	VlqrSY9ZKDQZJ5xOx+QRkibvfWzt8nybcgVmE1C/VmMrnm2zWkRy3S3Bfl3+SgN5sCLr6lAbRlMNKhYd4mtWNp2jR/EDeyqtiTuuI5ABQ0YcVdmR9LH4SnkBGUNcz4yp0U6q1c6sgxSCSwM+U2p+Aj7QleRwPiltwzWXkyCstcaZ6eehsZnk/67jSIwv9HvlTLhmHNViVDXqHwdPNjFBtXwMHDTDjikS4mHxyNgWcOzk101t7EzyueVh9KQncXsTbqKRGJddjs4Ikr2usVHMG7MTVeeWF7Pxl8YwzVlpBPdw+I374/IcKVoN9avNa0NofcW8RTWCNd6iLjbT8kfL62L7KyehTL175xuUwP5MZzVzxnNAhQhlYM2Fut2tvnoddY85U3PzLm9pSlxiOBri5bI+iOmtc1UIm+HHadnY1LHMngq+qjC/P8VEJ3cJ+9F5WS9mHze1oXMaYDHyc3PbTW0gM7Zky1W8bkLVoLFJVUsi/gbQQFs6h4m4MKOo462Ue7dMQrnmpPpYausOjHe6Gggj91M0iuhP1qOjW4e0tYkaYSvSN0CdHHOVA5PQasdShfPDLWL6m4SLyS+cPtizhdxyoPlMHRkmWZhL1TXxOb0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31c72a13-bbcd-47af-6f2e-08df64463cbd
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF905D77450.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 18:21:34.1262
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kUzNmAB80LO11l+/4FhySqNy4hc+hmTA4HoXw44uYh3qw1ZGk62XsydD3//ftXjC6TCPTb2Eo9qgdRk0u1KWn3KzYLDcCFBxx9cIggq3IVA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6977
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxlogscore=999 spamscore=0 malwarescore=0 adultscore=0 phishscore=0
 mlxscore=0 bulkscore=0 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612270073
X-Proofpoint-GUID: TJgw8XjWaM0tgVNayAx1rAFP7FdCs0GG
X-Proofpoint-ORIG-GUID: TJgw8XjWaM0tgVNayAx1rAFP7FdCs0GG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfX6XtCgRyaod8o
 4gyL0SVNXfLs7jNLgUDIxZwtDbT3XCPFJZWEQ+GXTJL0oJpMGCXtaplOaRMytlEeW+g5NgOADce
 NwJg9mUD2DNtEw79ceueBxhSgyAClh2OVwosddDpJFRGWVXWRkiO
X-Authority-Analysis: v=2.4 cv=Zsd4uN7G c=1 sm=1 tr=0 ts=6b315731 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=7Gl3-_t3PgB9XO-mQDs3:22 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8 a=rHOz9i4NVTXjgCmN6VkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfXweLEp6krLKoF
 O+7r9LZ2qHYnraoq19CEeyuYmvGx/PwhJm+CynzCBEUzww09hXIvlL2wPygelWTRoru+0NCZCwe
 nE+rQIWXitGA3U0KidmydbEsov942dGyBRPMnwuYm7gaunBlkOATh+Hy1IMo2U4DyluIeGkAhWH
 nsSBZ+ZV9Kl5fhwRsRvR5I3B3UEV8L6ae+hD7yFANPBlf35pvMF8HV2HG1JjSclZLjr0csta1zC
 UjzvBwp0XwcfwvcTubfRiNlpJNkECD4vsxBPehhNhjN+Z+e40fxeyUxYW0gLYyq2QwZC7dMnn1e
 B45SKwtY/Wz9pOV066Hu3nD+G2h4oUtZ7xyM8SNPP5YC0HEzRPUNzcF3B9MzKJKZsya8Xblisja
 tYrrrgdYWgAo+41xuV4BxTaO8x1wZ2k3XIQBZK+xbVUMGBr1VsP03hoJO9I1TgFJ1+6NR0KmKeu
 ifwiQizmDOxVwMIh4MQ==

On 12/27/26 3:55 AM, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> iscsi_sw_tcp_write_space() drops sk_callback_lock before calling
> old_write_space(), and then dereferences conn in ISCSI_SW_TCP_DBG()
> and iscsi_conn_queue_xmit() without holding sk_callback_lock or a
> reference on conn.
> 
> Because iscsi_sw_tcp_release_conn() relies on
> iscsi_sw_tcp_conn_restore_callbacks() taking
> write_lock_bh(&sk->sk_callback_lock) to synchronize against socket
> callbacks before iscsi_conn_teardown() flushes conn->xmitwork and
> frees conn, a concurrent teardown (for example when
> setsockopt(SO_SNDBUF) invokes sk_write_space() after
> kernel_sock_shutdown() has released lock_sock()) can free conn while
> iscsi_sw_tcp_write_space() still accesses it and re-queues
> conn->xmitwork.
> 
> Move ISCSI_SW_TCP_DBG() and iscsi_conn_queue_xmit() under
> sk_callback_lock, matching iscsi_sw_tcp_data_ready() and
> iscsi_sw_tcp_state_change(), and call old_write_space() after
> unlocking.
> 
> Fixes: 03adb5f91280 ("[SCSI] iscsi_tcp: fix locking around iscsi sk user data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
Reviewed-by: Mike Christie <michael.christie@oracle.com>
