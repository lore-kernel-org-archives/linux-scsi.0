Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798086402;
	b=UWmI/jaLdlNJdW9oKydBHibVBaDQFP5J4FeSXcuG8Qd2Io6qYeLUsptiK+BZhs9s6FFJ
	 OLRqihhUuoErKDpfKF2nPo6+NDOZ7dGfrrNkaLh9v8w28BPy6UOQvTt47doOMJLVanGK9
	 yFKMdQJ+L/W40gb8aOXkgQO4Sji9mx0QDoNZtj9NAfp6kuL08lUw16NYIOtwZ2/2XWySb
	 zvdl9zGI9mtCzmACInQWkfnh7IN46+eRVRD5UyZWK4P/L2IVqk/A23mvYKvp9lkq/e1o2
	 F9ynfbrLbgQOt4HMr6LtInoCSfYMBh+tLCdyZqyjTsXxHGCKK50EI9veyNvhfPm7HEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc;
	bh=2Ly+j9J3Dusuc/X5KF+ZQDpsXVUEK8XNUtQ5E2C9uSs=;
	b=hOkQXyp9wiLQwHPSGPqKNada6Fwp53GLfaqlKSBkt5JLPcWos/dri2OTAFAvSwsEyEUJ
	 f+FMdKEsePQgYXQNozNThHBfGWAFEag85bGEGtLEq+5LiRptrryWc8i/07rSqU2jggfJV
	 lCf5ymdDWDEekIDM7bziZ5gzviKfvCp0IRnwdJ/KcBsDYoViUuTQmEFZusNu+2RcfSqNj
	 p2/mffBJ2d6xTR7srPCgakGv0M3y28QcllSPcVJAic0VDj5jnaZ++jazBloD1+/MzG7rj
	 BSWMc85miPHOdT+nVcHWbMTaf9dF2TgB3U6YiykVyCM1/HMcmoBXS11dHwuMgIfbkfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=J6r+y++j;
	dkim=fail reason="signature verification failed" header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=EQY6yo6b;
	arc=fail smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5098606A31A;
	Thu, 24 Dec 2026 04:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5098606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=J6r+y++j;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=EQY6yo6b
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNMBhad3423961;
	Thu, 24 Dec 2026 04:26:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=2Ly+j9J3Dusuc/X5KF+ZQDpsXVUEK8XNUtQ5E2C9uSs=; b=
	J6r+y++j1PL0O2bim06lU1+Umw/T8hEQA5q3apSEoo4xyrUi5SfwnJUZbmGPi0XU
	/aCqtmiTlARUVNBdG02lx7Q2eK+rEctuu+6fIzfZaCN72uysji/vM+g2L/rbHuO9
	E6Uf+wz/twtjUCp8glMMYMWMRcq4ZtXvuKP/ll5vLdXrBlOs8bZUrJi5+i981EgA
	xjSqsWLw1oJYPV7HsmWbQaJyl5aFfbad/XUhwStq0ETzxOoVG9hFJEqEYf6poLeL
	A49Z9EWG4mpj98WPcC0RDveUPqf657M6dlXh+aB9GtdzBG//grs4WDbk8F3lu6jn
	bTtAtmGt97zx2pnkEt07yg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkkcwvj3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 24 Dec 2026 04:26:30 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1Y1YE1470336;
	Thu, 24 Dec 2026 04:26:30 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013007.outbound.protection.outlook.com [40.107.201.7])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jrsqa2tas-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 24 Dec 2026 04:26:30 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dvl19cSWB/nyJf8bFX/cP3iz0VGuVMUCAPGVAKnusWUghFmvjcFGuWvCsiLHyhUTaIExlS8FIIPemVXXhMik3HkjxhqThjwlZnNSBolCceryZ9stsawM9jZu2qFucPbaFtY4Hvf4YC5A3+ASU/VnmyoyjAw9fXRiS8VF7ij1dvbSd4ZfSJtaXGDtiqrR6ht1SdgSMhvgXx06qvBtPiCTW3mEzc767C+K7DRUJGgSo+i8fZ1bd4S9UqynMFBid5YwQulMkmHeUcwk7ag51cfSX3eZ1tCl18DyQUGfpeiSMCC3+8HMlVJkNvcvICgUIUrbS/KIzQPsCQSD2Sr1jdGoUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BmsaanVlOwV3PyHhbmUDaFWcai+kRgooDx9Sp6LQNa8=;
 b=UbinPiJoNe8IRpBAW4hRjpBiNeOGvfwCzNrhfeSjSS7TWZy76ArHSTzABKQteXulgg1nbPitLcf+rizHyjw1pKX/wninlMKnOcdF3Otfzn+DA7YcBWCYN4zCtUC1x5zqSw0gwYhWqn5zgejEo7Qrv6Uj+cHWH8euubvDfffkS4roGUcUynQjSJDdQGKWy4R9XySZMR3bhjO53soMuZuLjrCRiSaWAacGJSLbHKQueFL/SQRNPibAV7aj9DVHCkZ9gTqM/I/zSxAv2T6lUa1og4gm2TDxmQDqP/3Q/k+A/mRIRnBnAY4MZa+qzGoLwWTF1fwQ5N0pnVbBHVc4T7TANw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BmsaanVlOwV3PyHhbmUDaFWcai+kRgooDx9Sp6LQNa8=;
 b=EQY6yo6b9KZ5UEGN/CmVolg1MZc8ZFZIm7/OYDRkOi5gtjI+A2f88hziDjiAbA2LplFWlFQeMCmFs3c+H8EKT7m/oTK4l/JfU6Wm7/vcOUsilKlMG14wiKcLuiqefOdOlEI/L4oXaFIE56QB4pG23ggas/j19fZ+iLWRK/Z2dHY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c37) by SA1PR10MB7789.namprd10.prod.outlook.com
 (2603:10b6:806:3ab::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 24 Dec
 2026 04:26:22 +0000
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645]) by DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645%7]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:26:21 +0000
Message-ID: <cc27a020-ce85-4316-8a52-fab465715847@oracle.com>
Date: Wed, 23 Dec 2026 22:26:19 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scsi: target: Free per-CPU stats in the dynamic->explicit
 conversion path
To: Guo Shuai <guoshuai64@huawei.com>, mkp@kernel.org, hare@suse.de
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
        chengzhihao1@huawei.com, yangerkun@huawei.com, yi.zhang@huawei.com
References: <20261209112334.526791-1-guoshuai64@huawei.com>
Content-Language: en-US
From: Mike Christie <michael.christie@oracle.com>
In-Reply-To: <20261209112334.526791-1-guoshuai64@huawei.com>
X-ClientProxiedBy: DS7P220CA0066.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:8:224::17) To DM3PPF905D77450.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM3PPF905D77450:EE_|SA1PR10MB7789:EE_
X-MS-Office365-Filtering-Correlation-Id: aca2bd81-24ea-4253-6213-08df61761002
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261009223027099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|56012099006|4133799003;
X-Microsoft-Antispam-Message-Info:
	w1Pvrl4vIuxUlitnjz20/Pxy6PnDUusgzhgl/CYjtC4ZTX9rrDwXi3jQB2+89KvUNbH1aybpc7gXCIC5v2Lx9S54xTqBBIhYaaPIWVV+qEGqzLKeBOcE7WuljW+ZUwawVa8CzjzEyiuNS9glHMID9L1K9mf3yuBGuD8sAaPMQpBKJ0QvkefYIJyjJoglV1Uu0jQ9ELaWiG68/aFWr31kdvtxrTYbhbtHIpaeeJDbR2As508J/20PxYfmLjvJWX4r9OdOfM/GpY5vBvhO9luD+JTtNi45B2IPK/wQ01pAmA3dqiD3NBW1MQ8kbLP15RHIQmNjNw4lY3ta4rdBUzJY2Etj/C4ZD8+APa0PziNxZJNhzi9cC7L+lD2r3Tf0C/JnZlVqbD4qPCa2IQG4zQ3yDpaIct1Wi/WpZ3leXYteGNoQj+p5NTuGtOnohWasq5Itap6jeJT6KBP0w2TQyWDFzDrVbiDfzz0WR0eWE4N86cxZNpbiBLZTuwW/qTCbEBZRvnqeMb1jgFrANFvPqquqcFGV6rp9k+28KBMZt/nBCAnilbWixx491Y7B8fmuC80+Jpa+dW7N6I/9ksvI7Vuup0SRPGVs7btoxDV1EniBCR8f/BcnlcUi15VBuBE2WfEK
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF905D77450.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZzdiNEw1dnVGZVJRdytHVFd3RmxpMUFZNXBwVUVDRUhacWU0SWNZckZYVVZJ?=
 =?utf-8?B?YlhpUUdZMXM2Z0EvelJUVUJjQWdISmVzdm5JK3hyRDV1cElRRmRUbHFzVGFi?=
 =?utf-8?B?a01OZ09mSnNtTU42aDZLOGI0amVWTmJkbU0wN05LaGJseHd4Ym9zVGRqTjhW?=
 =?utf-8?B?TlNwdlB4Sld4M20xc2ZGaHltaEhiRGdEL1gxVnk1SjdOTTdUazQ0bEEvRDg1?=
 =?utf-8?B?dVdUNHYwM2pGOXhsL2dheGlxT1hBLzBTUUdpaVQrQ1NyWDhpenVhSEh6WEFK?=
 =?utf-8?B?dzR2ellLM1laaTF0ZmRSRXlrdkl3SUEyV2VyZ0h4NXlrWFlITVJzOEwwQjRJ?=
 =?utf-8?B?V1Z6YkNQemV1cGVvU3g3UUgxWXYveStiL1YvTEx2dWlxWWF5bTB0YXlqTEdR?=
 =?utf-8?B?Y2tzUnJ3MXhyUHI5cTkrS3VUWlFUUHdwZjRSWGNRdEVWN0RGc21ObDg0dTRN?=
 =?utf-8?B?ZzArTTdmMDhmMm9JaDQvQlRMbW14YXRibWFaNXp1eXdvc0R1aHg2anhYTVdH?=
 =?utf-8?B?c1F2aEhpUVdTTXY1bGJoYU5zWGFjenMwdDE3MnRNOVpmS3BKeFhTeG93QmV6?=
 =?utf-8?B?TS9mUW5Va1VIMDN5aW1vR2syWDJxeVFFR2lFbGFXd2VCMGgrZGFUVWVIQVN5?=
 =?utf-8?B?b25oMEd3MVdOSjBxektyNGZHek5kWVZRMDhFeHRRRE9MN2xmMlc0elE5NGp4?=
 =?utf-8?B?SlZqYUJ3NlFsRGtzak02NFBWWis5VSs1bUJHeXBGOVQvVlJKRVNDZ2dESW92?=
 =?utf-8?B?Tk03NXBnQ1VMc3lVcGFwb2R4dVFQSnFiamsrR2pyK2FoQmFrZEZLRng3N3M2?=
 =?utf-8?B?M3FaT2oxS205QmU2bW9ieDVYK0prN000YkVXOWNjRTk0SFN3WHVuZmFmbm5t?=
 =?utf-8?B?UXF4bHRNbFAyQVZFcnZVR2hTTmtvZmNoc1ExQXNuUGxNQmlwL1lSaUt3SVFp?=
 =?utf-8?B?R2ZKZWpnTDErelFNY2lNSWZzOFN5QnRpRENYYmFDUUY2aXg0endqNU55anNj?=
 =?utf-8?B?TVg0WDU4b2htYkVEdDFlekZlclJVSnJkTEsrTzlKL2pQU0U1N2orWDRoWkFO?=
 =?utf-8?B?UlFEcGNJdkx0akR4M01Wby8zdWRTbHhUUGovUktxRkJaT25VQUF4WFB0L05Q?=
 =?utf-8?B?VWR4MFlicWh6ampGU0ZwS3EvTlV4ay9NMkRsQzZMM2pUMUdGNk5HVGsvRXlH?=
 =?utf-8?B?RzFCZGpEQVpOTlRyYTRxZXVYVTEvSXBxOFgxT28xSzR0UGIzRExIRm5NYll4?=
 =?utf-8?B?UlMxcS90dDUwbjE2S1pvRm00VE1Vei82aGJvcGkraVJ4NXBwWnZTc2JKem9t?=
 =?utf-8?B?U2tmTkkzcjlBRnY0QzNzcE83QjZVUFowZ1dwb0tEYnNEcVQ2T1JoV3lhd1Bo?=
 =?utf-8?B?Z0xmYitidzNHbWJEK244TGI1dHpGRThhNmpPQnNVRmxqbmlRbnlsdFlJck52?=
 =?utf-8?B?Y0pEZW9oV3pCVkY1WlpOZnVzelhXNWx1OUJFNHFaaEtNTFJVT29oN0Q2NlJ4?=
 =?utf-8?B?bzBQNllJc2VtNFN5bFhuYWJDUUN4RTgvQjF4MVd3aTMwZ01OSi9ocG1rK3A5?=
 =?utf-8?B?RVBrMzZsMldHNjdwTG5yRVREQU5ycUo4Mnh6OWRKUDVjNTVSWmQ2STRHcjVD?=
 =?utf-8?B?RUhhZGN4Qm05WGdTNTBtbUF1NklZMkw3bGc3TmFYWnBEZkh3cFdQM1FyWWpL?=
 =?utf-8?B?MDdUR3JDRnpBMnk1dW1BdkJaTXpIOENzZFBURURYaDNGSU1XTVpLUmNjbm1s?=
 =?utf-8?B?b0JrSEtaU293cTBXd1NHR1U5RU1ZODh0a1VQc0MrU0RGQVhFd3NLNEI4eUlT?=
 =?utf-8?B?MlpPMmFKcmtVVWtRa2dHUlQ0eFNsR1h1RGNQZFR2ZGRWRTMwUE9EWW8wNm0y?=
 =?utf-8?B?YlV0RzN3dnF2Z29vNTNzeGNuVU9XWEVGd09mekxYNitmZHIvMjg0ZUtWbTF1?=
 =?utf-8?B?WTNiSXRoeUFXKzkvSXVJUEdkVU5jSDJSb3REVXgvL2NPOFVCcHM1bFcvRm93?=
 =?utf-8?B?ck1tLzlkTDZJMzR1akJBZEpsL0YydUhXM3hDOFJBZEZiNmhIRmE2bnVvZWNu?=
 =?utf-8?B?T05WTnBIbUZ0VDFvOFNkL0J4bVhqUFlmaEtObTBmR25NaEVpL3FGZ2o1TCtR?=
 =?utf-8?B?TGZJZTBNamMzb3RYejVPSnJhWU1iL1huM0NVZzNqY3ZTaHpGRnpWUHB0QnR4?=
 =?utf-8?B?SDNhajNNWFppanJ6d2VlaG5iZE9ZeE5XazM1cFl0UWV3VHlPUVdJMlNEWlVR?=
 =?utf-8?B?d1hrcnNJVUFFaGlLaU9HcCtoUU9zVEE3NUo4dEdTclRibnNVWS92Y1NMWXBp?=
 =?utf-8?B?aDdUdTgxaVd6dWRQR241R0ZhSW9lUXloS3pIa21XdGhNaHgvVi9WS0czTGlQ?=
 =?utf-8?Q?3tANsbebhE4YDKXE=3D?=
X-Exchange-RoutingPolicyChecked:
	SjkJmjao383Jp3+jpqFyoN1wHXO2GJFT8yyN/v72Rhnj6N0fQNhQwtoc9nxnR9FOkOquueRhB68gp+0ghdPLF/NQ0FHHo5UsSCW4vJoOwmUUQK1xTxRlvUtB+THTD2FxsKFEh4LaV4gWmUQUekHS1u9daGlpcxqAvyeX2v6NPjerWdTd94PEgd5w0TA9w+xpRy5n3zznfpMB6BmoV3ruS1w7A+52oPIFS214tAUNPaKvGk6Mjw1ZrShYuN07hXHUjjk18QYoTHyun/L91YpHv2DW6GzJLylA87+BywUC1O80dWUNc1EHIuxCQZ/IZtyBo9/ih23HGzeNrYYyra5TVw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	bl0CzBcgQBNRcwxrWLOz/GH19F1k9CO0OwPQbBbTZ2uFl7mqzP0cWGk8ZUQaXvoSNgVZ1Jo2uSJNOXpijiebfO+BMWrfE7EwKZmGFHdnDLyQUi6Fn6Iz8yiMia8CewykNZwpfk80KJ0aqzmH+FL6/gRMj1PlE0Ev7tyi77264SFX61itsMYHwwHm2TdpezVd1DL/Bwtloj8qKRd90pLzXJQYES1iPDvuS7bXNKHEmilN1Rp4UV3CP06joNYOAYSx4IfcbWCoW36pKCPG8RezgeLZlW15Le2ctvi55NW87lgAvNGPvv5taJVIe0BIWAm+mBSo89gwoz8TxPrH8WX7eerbz8+UabIcPGi5TQtxN66xvxItfKquEixf9++ykcH9t2bQTojyfQuP9CSjs9jhlT0FXApQhBcNmAwa8iAtHEF+gMGbm/OSO9KPD0qGHmhsoVBw/Ty4IBTKjDcst48pNHuKyJJKqKpDrTaqfwqBlTXtmS89ebWnhkTbVGeBfq5Y1ri3J8Ir8J6GfWra6M2wXem/y5GKdmDiSl2ZyGN3IqnXLig+GDcvgQK1q6COGvKgSQ1JtngWRx9FQnpRl8EkB7SpLDE/HpHJjl8bFW7CreI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aca2bd81-24ea-4253-6213-08df61761002
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF905D77450.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 04:26:21.5750
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ezcFQOzpUNcy7gOiEqwTUc6qeQv2CTF+JVPYkYsNpUkoMdIy9dHAehm0HzH3QPXkdDei+QOHM4UyTko86E0Kp+MHufYgWCekx/x8t7PgEUo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7789
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 suspectscore=0 spamscore=0 mlxscore=0 lowpriorityscore=0
 bulkscore=0 phishscore=0 mlxlogscore=999 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612240017
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxNyBTYWx0ZWRfXy+WQUHCsh/rH
 pvDPxzzbgzfBgXZcqHwB9bMfcS9rboaLSTy1lQ382njSj6+dtfxxrHpCtYShqIgID2TrNYa/miX
 H1q+HVF3XT3ps+Iyu2ve59wqRC5ewXxvEcp05d4vtG+AAX1RCZ02
X-Authority-Analysis: v=2.4 cv=KIjPn1Fo c=1 sm=1 tr=0 ts=6b2c9ef6 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=RD47p0oAkeU5bO7t-o6f:22 a=RpNjiQI2AAAA:8
 a=i0EeH86SAAAA:8 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8 a=yRFkrE7xalmnS3IKRJcA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
X-Proofpoint-ORIG-GUID: Bh9Db--MmNNcOGIOiQHcs-cY4j3pIgZp
X-Proofpoint-GUID: Bh9Db--MmNNcOGIOiQHcs-cY4j3pIgZp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxNyBTYWx0ZWRfX+Qx26fx+qCF9
 /+ubeHNMrI8ImH26WYC3BySi9gP4FhE/jXlT4R5Ll7RGIVSIlDjuuVK979hob/EUtoKpUWPzXuW
 fAyp7iWVgqma547T1QOtlR89+R1okOpQNZzInkoYwXru7vpqgKPvcy0TnChufh7vZdaRlQasaPT
 0lRDjCwSHUzUnYlhXFNcgffHVuk7TpcjIWqjy8RdaKTRNaK9wE9kiDOWaXQjPMeqOsqzjAiDP5R
 HyBp9LArcWKPKSMSNoxnxXa/jjBAzwbxvE1ZTHqR98B+uLZ88q01HW2mzPX2kRkmnkdlvrd6GuO
 GQHaFQtbb8+qu/fcPnQgTwNGglGXnGQNjtW2WE0iSJXdkDLXjzhznEQr3RCZnfHy+NwNm6p5/vF
 O0mw9G9OCSHj0zgLbhn9TyLR3BL1Hv2SBPMZmsoWuJ6+OEWmcirRjOanQrz/KPVBxyoWTmH0Nuq
 Y29JARN193CNtwGHK5A==



On 12/9/26 5:23 AM, Guo Shuai wrote:
> Commit 9cf2317b795d ("scsi: target: Move I/O path stats to per CPU")=20
> moved the I/O path statistics out of struct se_dev_entry into a=20
> separately allocated per-CPU block, and introduced the=20
> target_free_dev_entry() RCU callback to release both
>=20
>=20
> Commit 9cf2317b795d ("scsi: target: Move I/O path stats to per CPU") moved
> the I/O path statistics out of struct se_dev_entry into a separately
> allocated per-CPU block, and introduced the target_free_dev_entry() RCU
> callback to release both the per-CPU stats and the entry itself. The
> regular teardown path, core_disable_device_list_for_node(), was converted
> to use this callback.
>=20
> However the dynamic -> explicit conversion branch inside
> core_enable_device_list_for_node() still frees the old entry with
> kfree_rcu(orig, rcu_head), which only releases the struct se_dev_entry
> itself:
>=20
>          target_fabric_mappedlun_link()
>            core_enable_device_list_for_node()   /* conversion branch */
>              ...
>              kfree_rcu(orig, rcu_head);
>=20
> The replaced entry is always created by the same function (during
> demo-mode login via core_tpg_add_node_to_devs()), which allocates
> orig->stats with alloc_percpu(). Every conversion therefore leaks one
> per-CPU stats block, and the leak accumulates with repeated
> admin-driven conversions.
>=20
> Free the replaced entry the same way the disable path does, through
> target_free_dev_entry(), so that the per-CPU stats block is freed before
> the entry itself. Move the callback above its first caller at the same
> time.
>=20
> Fixes: 9cf2317b795d ("scsi: target: Move I/O path stats to per CPU")
> Signed-off-by: Guo Shuai <guoshuai64@huawei.com>
> Cc: stable@vger.kernel.org
Thanks for fixing this.

Reviewed-by: Mike Christie <michael.christie@oracle.com>
