Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798086775;
	b=4PNcNqnXgRGtMCutZydVhWxyxcAUJj7DXEIx886NXfPQ9HpYPfy5xKZSg1+p7S/lf/Ew
	 Tv3+Gbfv1JiOdBhgm7vXuX4VS89CTEc+iSEGqqGWhpTGIYGulT04GXPu+p8E2dcX+8Uzn
	 Fh2NOr6cHBL7I4BUV1n/inV7qShSBMDf1zvqXx5ECBnJ3gUi04kjIwSh7HWH/xMt4qxIN
	 fR37TRTKiJbei+Dvn3sn/buYmnf/MHTKs8vxz636x4YN1rKRMjXWqnlWRRYfGoBm8W67S
	 VwRh2FJjM1CVXTGz7r5pmIRFbCXpt/EGZ8VrZhta2V0gFEyrbiH0RsyEoh9jt6wjdNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086775;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID;
	bh=jxi9dtkdpUeYZzGzRNjW2VSUgLPBcYWguOkYR4LwTkc=;
	b=02PUuhsbHx51RK+BgogKQ1Z5TTFNtpC/sAA0+6zZPVl3vNJQ2DJzRx54MWwXtepVkQUg
	 dLv8AdRq/dQa+NJnmu0KXIf5HpWBg5xL/Cg4Qch9ltyUUa5Ymte/Wjps5FcHMzeF1adFC
	 /fwEvucKXwvntk+lI+UrDWfa5F+T3mCNavOdZSUxoAdyH+TrshperBb/F+dipud7UrDJ1
	 /WCLp9igfjeCPQrRmeLcGKbllVDahtJubTp6bweC/5GIMshSCrm69YMDywmtX5qesdJhi
	 p/xm46Box7Wjkt0jCbLMDmFq/g59d17aetqfdDVTMoYqg6wJ6zYi1rrMSX8bqhzcqTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=SJKHrr46;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Ukrypszy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49F9606A31A;
	Thu, 24 Dec 2026 04:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=SJKHrr46;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Ukrypszy
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNMCqpd807341;
	Thu, 24 Dec 2026 04:32:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=jxi9dtkdpUeYZzGzRNjW2VSUgLPBcYWguOkYR4LwTkc=; b=
	SJKHrr46VHG0StCmt3nLxf749i1r2LNzllbOuB+gFSBpQf2Bn35N/UIJciLV83zh
	AX/SIKToO1p+eCFAuRK+AKMs3qndUGjV4k76v4otHmK6+JA4o0bfWAaS8MwI6y6L
	Z01WQCFJgDLYMlIvgIdyI5GFlLGfhFy4Fuif+Kz+I5u3FNHvA0MMw5P/HlrhD2nW
	OJ6F7W3xImT5j3vRAgy5yfeeWq4vNfVFmWWxqDbaKo7HzDh/bVBgz8t/q8N0V77t
	uwDDDSDAsF4Bl3v8fYo7RLUxc7IUyNGw1armxA6sFvLlPfFyZDwWUvhSx1famv+D
	fYKVvE/cBdSfBQYMz67LTA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkddntve-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 24 Dec 2026 04:32:48 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1YJcR282187;
	Thu, 24 Dec 2026 04:32:47 GMT
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010004.outbound.protection.outlook.com [52.101.201.4])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jrs17btuy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 24 Dec 2026 04:32:47 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XGDSCJlOSqkyjQDyjMakwFO/o5mZCGzxo1dmsrEkJuFoYNu04IkuWbh07jtiF4BlkZNdldmcNjKoosRDzmimCgl2aRJjtuVfrNAvyo/QGwrh5ZBRVu8w3j0ikFjU+dm+f/GWRTRA6QAUvefrxAA1A3ntXlJJCdVUVrURZWNRedTvsSBiGi+HA3dx52bDHslb8xfUb1JgCVhK/HM7W9apUtpuojX6GCBKszUGyh+3YDgN0J/5QPWUKktXUn59ddlHIMZLKX/XcoieqeDaCsNr6P5O0T3EY6x+z7AbW6oM/y37tOPvh42Ty8dCa+wPfhQdaa2cHK4fSR2kRJ8JGkKWPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jxi9dtkdpUeYZzGzRNjW2VSUgLPBcYWguOkYR4LwTkc=;
 b=I7MrqYhYErdAPE5NQZdrqX90fcj8t0jWnzyDGMRYptDDFRS/vy0Fkf1+mtgjsSQX50k7T5MSHqbaIsWU1mnp9nZcLWp4nE50xKrl5XZXn89qMkRErtQ4rlmVd4e9eZYqVtPxh4MbahrfkLBkytLEuI3Ddbh1kRcbn1Tvyr1G9N/c/V7FMURpbB776TdPktSMlfkp+ibR3Zz4F5njbYfm1qfzeiKrARwA9EcCi6mooFB+zjZjPl3BukbpwEOz1vjTgRRzo4Uyp10c4WOYpji36XVRUJarmj8wjw+6ZZHZqr61v+xKyoQE+03C0fkjL4JoQInmU3mmN9nUlfqaGzP9Dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jxi9dtkdpUeYZzGzRNjW2VSUgLPBcYWguOkYR4LwTkc=;
 b=Ukrypszy3culurDt/6kMzm/8rsTtDG6EfcuYC1OZuhdAmg3owrzc8ND10NCk4oPZClDIxhSHKw8+hh3HXNz9+kPW8vWh6dtDdmqVPA7Ci375LUa7c4cc+VOFCBU8v9ll/JfQeZYoPBrhFK9rGN0dzp0bh+N/xbB6ZWOG+fl9Ao8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c37) by SA1PR10MB7789.namprd10.prod.outlook.com
 (2603:10b6:806:3ab::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 24 Dec
 2026 04:32:44 +0000
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645]) by DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645%7]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:32:44 +0000
Message-ID: <13acc406-08c0-4437-a94d-6a910b1c629f@oracle.com>
Date: Wed, 23 Dec 2026 22:32:43 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] scsi: iscsi_tcp: Take sk_callback_lock in the recv
 work
To: Praneeth Balasubramanian <praneethb2002@gmail.com>,
        Lee Duncan <lduncan@suse.com>, Chris Leech <cleech@redhat.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
        "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
        open-iscsi@googlegroups.com, linux-scsi@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Praneeth Balasubramanian <praneeth@ucsb.edu>, stable@vger.kernel.org
References: <4fc02402-4ab3-42d0-8dbf-d0a36a125e43@oracle.com>
 <20261125193826.3466197-1-praneethb2002@gmail.com>
Content-Language: en-US
From: Mike Christie <michael.christie@oracle.com>
In-Reply-To: <20261125193826.3466197-1-praneethb2002@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS7P220CA0067.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:8:224::27) To DM3PPF905D77450.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 183ff6f9-9bf7-4751-6eba-08df6176f41c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|18002099003|22082099003|261009223027099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|261102123227099003|261021135927099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Rwz4kZmL3uX/IajojbwmAlVxL649SSM3wLE0Is6rWiCDPYFJ+IXcY7rJjRwaFERFyEcPEbEf4ONtGlGs3HhF/0ee/pKCP2zwbUMr1bfGMo1xr2XIkNchZTvgy48mDe6cwnjW9U8BKwrhr8dzlYmROrFzT7bL00h85KKq4YWz0k9pnvr+IZ9R6NaWhIM02IYOpUneO+03wZSeBsfT/WxhjAtlFvNS359wHsQWsWFsdV/BHN9gKSwtZaM2H0BIm8qYySAM8z6QsHSETvqpA6y+/5hCaVmpl8FN6D5r2Hp81aNz+xkl0mVSg/PoKC/p8hSRVlCX5OQD5yR8fvle/sq6L3tOPUMMrd/6wjUMGqS1w3goDBmWq8KXvX/3jKcVjuYccixzdj9TQaaPUfxEByjZwsoV5ero+c1j3dTIEf7n8i575Nk0V7RWTfTaSxNclGlrFtX4niJ0VM+KIKyDkdnTl8Ewy0z6CvLiCTc1N+HkZ4CAXfJ3FTYuBGqLQef67if04Md3EX0VtANuQWzneFhnzAfrvTUIdDFTnfNdQocDI8djrJ+xqAqkbsUEF05W5S0t/ny2bx52Dlh5d+KJUmx7C1UOGHEVehfOBeu5QqbxkYu0w6tx3uRkloxOkoPmhfZxvjUzbJSd98bZkO8ObgsRmNwCBXPcq9TsgpULBe/Gu+Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF905D77450.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(18002099003)(22082099003)(261009223027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021135927099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VmFwTzFvbWxZNjVHeGprWkc2MDJIWU1abTdFaVUwOG1hcEhKV0VHdU42Y3A4?=
 =?utf-8?B?Q2pSRVhpTXIzbjdGQnhuZmVoMFFtMGlVcXNoVkRkeWtYemMwOEtFWGkwaGR2?=
 =?utf-8?B?UEZ6STFjQk9oMWdGK01IMUl4TUx1UmllY1haN29xMFFZL1ZlcUpMSldjSXp1?=
 =?utf-8?B?VTdVc3hPN0FQQkhQR3dhSGFjdFJnTDdldzhFclBWbS9USWs1TXZFdUFhek54?=
 =?utf-8?B?UW11NlE2MzlyekpjZDQ0T1p1YzFJUFJEVXJobzlIVDBsQm9VSnhLbVQ5ZUYr?=
 =?utf-8?B?V3pQcEVwTThWajNCVGN0cUJLTE50VFlBT3gvbDY4eURNYTEwV1V0cFEzOVlP?=
 =?utf-8?B?TFprRk5FcTRkWi9GU2lHdGhsemlkWnBXcEdySFBJek9idXNnenpTenZBNitC?=
 =?utf-8?B?S0dET3ZrajBMSGgzRnNpWjZOd3dYYmhlV3R6MkNocEZab2o2U3J5N2FaWVlW?=
 =?utf-8?B?Z1JPb0ZQWUtrVks4UWh4Si8zZjNJaUFJbUdPZ0hYZnBUL2lBTkhmWVIybERH?=
 =?utf-8?B?anJMSkZGUlBFU05iWkFIczc1Zktjd0NsdGpmUkVlQlZUR1hYbDFJS3g1M0ts?=
 =?utf-8?B?MThvRTNJVk1KTS90NGYvYURxc3BsWjNuOWxsNnJWMlpNcEM4SEkxUGZoUWZY?=
 =?utf-8?B?cUlXaW00UjJMREY3MjFZZVdjVmNSWE96M0N6M3l5TkhnQVk2Y01LZXdPWGxV?=
 =?utf-8?B?UURtK3lycEpST213Nk1pSmErSEYxc3JWMUtHZTR5bnppMDJtdWkxL0Y0U0xH?=
 =?utf-8?B?KzB4eEQ0bXRNQ0V1KzEyU1oxNjBJWkoydUltSENkdHNER3pqVmxoQ2J1Mm44?=
 =?utf-8?B?QlJPS1FTNVN2UkFLZExJTzRaQmNER0JzWnpsQkszNjRXdElCclpOVCtHUFZZ?=
 =?utf-8?B?aFQ0ZFplWW5iblRPU0dqMGF0eGF1VnlybXZ0RmpvbllBZ2NsdnpzZXhYZGsz?=
 =?utf-8?B?Rzc1YmJDR3JtdHhCS1lBbHNpeXkxZXhLOFFIbXA5dS81eFFGZUxUVzJTSXNK?=
 =?utf-8?B?WjQrdXNta0ZZZ3FTUXVkbERrY0ZwM1pmbWdTWmd2M0JHdGpYN1Z4bk9BTlJN?=
 =?utf-8?B?N0p3ZklDWFE2czc1R2lpNnRWT0JoQWJ6S1B0UnM1aEZDUlFnRlpaaHA0Z25Z?=
 =?utf-8?B?ZVdQc3pKMFhBZ3Q1dDRGVDMvK3Y2eWE1aDdENXJBTlh5MTNtc2FtWm51bXJ3?=
 =?utf-8?B?cHAzQ0xCRjRpb1ppYjcrQ1lEQ0JHMHRsalVtRWk1L09vRkUyWFIxR05IYXBu?=
 =?utf-8?B?TUhvK1pBdm11OHhBZU1WV2hZYzQ0ZG4rVG9wbFBMSU0rdDBKcXBPYkUwQ3Jn?=
 =?utf-8?B?cGtFWjRBMFVOZEZjRDVRNlhXNUJnZW4yNjRWZjRyUDRKdUNCOVlndHBEUU9Y?=
 =?utf-8?B?QllDSEhxNExBN3dlUTFNZTlpbko3WklJSU1ET0hJcTdvYkU0QmJKeERBcUR4?=
 =?utf-8?B?SHpjaXV0azdlK1JKM0RzRU5BQzFxeXZGdDdmc3JhY0dWcWF3K2p6bUZnS1Zo?=
 =?utf-8?B?RUFtc2FzTExFMFhRUklsVG5selZSL3NLT2hySThGa3h0MnZ5clhIMXlIS216?=
 =?utf-8?B?QTd4RVo1Z1ZCWUNSSzVXSHZEM2VKellhMWVsemNET2grU01TUmVIbGIvUDF6?=
 =?utf-8?B?Rkxya0w3NnkyQ0JDN1AyTGFOOE0wcEQxMlFiQ2hrQ2o2d1JQaXl3NnZSQy8z?=
 =?utf-8?B?ZVA2RzVIb0tXTmdmR0NVdGNKb0N1eldRSGk5blNIYWh6L0tNYVlkcElRNFNT?=
 =?utf-8?B?RWUzWU81WUNBeFZBWmlYMmZDN3dNY2szVWF2NEtuTENvZ3UyME5QWTQvMUc0?=
 =?utf-8?B?aUdpTHJSTHdabkFHSkh6Wk9jcDd2Y2RkVUN6bnVLSGYvQmpIcVdwMjNoZ2xT?=
 =?utf-8?B?amdUODgydUNETFNjT2pRWFRJdjFTOHFWdzI2OXh5dmxzbHpSL1pRc0VESkZV?=
 =?utf-8?B?OHRFV2pNdFdLdkE2YXRlb3h6am80aEtxNlBsT20xbGw2anlkckxKVU96a2x1?=
 =?utf-8?B?eFl2eXozRVRxRFZGSEZPQm5FMi8yem9iZFRvNUxtYVZSOXhYaDRGS0NxS1Vm?=
 =?utf-8?B?Zm9uZkhXdUszU3FhYzcrcnZ5NVROQ0s1TTA1dENVU1g4Mkd1MUVyMzVUZ3pY?=
 =?utf-8?B?a28zamxoZEJsQzdZaFBDTDRlK2pYektTNlhjdWZxRDNzS0xQQ0c5aDk4QkEz?=
 =?utf-8?B?NVV4RSsyUDkvWDlrUlQ4NUY0YUtwdGZzK2JGbXUvajcvd3JxcDNSNFZKRUNp?=
 =?utf-8?B?OE9MUjZvd3ZEK2kwdlg0cWx0RnlMVHUvOHBVeDVmOWk4U0Z3blV2YVBLWDhi?=
 =?utf-8?B?M01WOEVuVEphQlFBcFZCamJ4Nll1bVlNYUxhVU00bmJRaXk3RkhQbnY5bFF0?=
 =?utf-8?Q?+V4ONmotggjcsXZk=3D?=
X-Exchange-RoutingPolicyChecked:
	MwZM9CJ+T6BZonSTLTCJN8Ih134yrVxEKtxlQO1g0fSNMKELW92avXmKJ1V1alea2yKb62l7Swu3iX5hhvkvUUAD3IwyzBBzlai0NbvmeE9fiyU2+jqzPdJ3Nruxt1Y6RUURVdtkWEaiz/nK3401eWA5shwUDibe62B0T1fHj5RNl8n5x8g7uzcpvuPxLICsf2aOcDHNRV0VXYrACFjSWQEcKCo0SzGZlgAp6sDivaz8Ao8775/sZriUzGebU+L1S75t8oPTO/QMYuJ4wmQmcdQs/DawQJiIneq+6QnhM+7Z8fhhNAvzLhTNFGK0/eBEkCohHrhGpm3ANFR5hqQbnA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	AnKEMKg/65wMgx61ra22xJdEJyFNuL9w2Ef7YZf5SROJqheIqwc7fu+z6oMaIUw1qs1FlTDxP8wKdLMoDWEnQrX/2OQ215/rfm+P1LjOHo6dm2xzhX1IOBI53qLeGao+oRLlyAurT1ZBJr1RPJddokc5qDNQPxUCKE4iuVcDeXY6oHflUia/stZ6mOtzdBlkP7eyw/5dGFzReUzR/3jFWqdX12UVVKSTR9Po9qlUsFR2pw7PASn1Z05fywtH+TSM1hWKr01e2BA1giat3Z/EXiuyUudomk62XXuk1swJtWBlxqn/iWr0QtS33U6Zh91CvGxPesyr1BS9ZT5zKAFjRMTJjzSk+Ac2K2/JOvMA3ngVt3eqaDAoawnUGYcbG3nkLEk7bspU47hYjxmBvSyF2VZNHIRMsqBX9P90FFi3VB81YrFQZRikEiFf5lbJmpVl+gd5x/6mI3twPhQoHe/c4Ls696KrSl1MGiO/qU/ynjrAKdqdCoRS43FN1E5ocIgijuLIdz5rANShDX3gKqDPDagMDH93OhPSYDNjpwV2H9wbB9LSt2tjU61XXXqaGc9tAvxTT6QZqRCgpZYFHVQ3JsO2Fkv6inTLrJPnpDNKao8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 183ff6f9-9bf7-4751-6eba-08df6176f41c
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF905D77450.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 04:32:44.1550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0iz5H5sdAh4fOyIjqCZ7D54gs6l869JJt83UFzEl9wjTXjHE4h00eY8aI8m9/FTtCF/XqnLLq6Ga476fcKiYbboC6TaeJujqfKrlAfRw2Xs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7789
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 suspectscore=0 mlxlogscore=774 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240017
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxNyBTYWx0ZWRfXy64rRS/vhWyz
 K4bFF0mc0tTS9WFqTqfKsdrr1Vh6bY3W3uhFi5rr9uXpaYnq4VmHIo+NDKoA6IbujzS9zfXRzVt
 yvhV4FVO4cVCeGK+uO1uIy2AZM+UIhkgck5rUL/kZZmQ8QWpE/Fz
X-Proofpoint-GUID: pSapwr9459PxezJqU2pZK3msla9AoDU9
X-Authority-Analysis: v=2.4 cv=XqVvqlF9 c=1 sm=1 tr=0 ts=6b2ca070 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8
 a=VwQbUJbxAAAA:8 a=YFupGW8QBP34v-TpnQUA:9 a=QEXdDO2ut3YA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13473
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxNyBTYWx0ZWRfXyt/bqHP4xhas
 cs+nDM42Wofzks8P+kg48EJ9eZ9AfYoz3xVkiEJ0C9IWd9bE/0e++ho2sjwGaufcwtM5sUra4BQ
 ej5sYjIhi5ordSJ4HBv8OyFCOpCjeH7mJ+74WzLPtJXyeQDy/KpVzTeLmvgRrtGhHOVq6P8KMkX
 rnKH/iUVYViclOMJnjJUaDfdZNRWmweqUTXeo2KTT18LW/kM5vOpLhy0z7TtpYknDPGm0KMpxWW
 vzVWYnFVoUJzT7R/67riCrjfzLLeKUEp2wshTzbnbU/T8rWXOQ0w8BNU+PkY+BsE79O3rFA/LQW
 6+DG2Ll69yU/rdnZz6yndlg6TEvdwvPk78IoIZ7wQ3LLyld3/RvRU66znCVY2bdsbuYQWgzsMxp
 M+hwRP0+SxgqZsADewBYnxrn69QYkeOyskACcy2aH8Ez/F6AB4LvkRIFb7ghi6VXIsC/BQAfQ/S
 bENbL/DFv45XJMqJRHggFEfK2iMQ0mN4W0oznG3U=
X-Proofpoint-ORIG-GUID: pSapwr9459PxezJqU2pZK3msla9AoDU9

On 11/25/26 1:38 PM, Praneeth Balasubramanian wrote:
> From: Praneeth Balasubramanian <praneeth@ucsb.edu>
> 
> With recv_from_iscsi_q=1, iscsi_sw_tcp_data_ready() queues
> conn->recvwork, and iscsi_sw_tcp_recv_data_work() runs the receive path
> under lock_sock() only. The data_ready path runs it under
> read_lock_bh(&sk->sk_callback_lock) and returns early when sk_user_data
> is NULL. The work does neither, and that causes two problems.
> 
> First, on teardown, iscsi_sw_tcp_release_conn() calls
> iscsi_sw_tcp_conn_restore_callbacks(), which clears sk->sk_user_data,
> and only then flushes recvwork in iscsi_suspend_rx(). Work that runs in
> between processes a socket whose callbacks were already restored. If
> the socket is in TCP_CLOSE or TCP_CLOSE_WAIT, iscsi_sw_sk_state_check()
> then dereferences NULL->session. With a delay added at the start of the
> work to widen this window, a target-side connection close gives:
> 
>    Oops: general protection fault, probably for non-canonical address ...
>    KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
>    Workqueue: iscsi_q_3 iscsi_sw_tcp_recv_data_work
>    RIP: 0010:iscsi_sw_tcp_recv_data+0x219/0x420
> 
> Second, the receive path was written to run with BHs disabled. For
> example, __iscsi_complete_pdu() takes session->frwd_lock with
> spin_lock(), and iscsi_check_transport_timeouts() takes the same lock
> from a timer. From the work, BHs are enabled. With lockdep, an
> unmodified kernel booted with recv_from_iscsi_q=1 reports as soon as
> reads run:
> 
>    WARNING: inconsistent lock state
>    inconsistent {IN-SOFTIRQ-W} -> {SOFTIRQ-ON-W} usage.
>    kworker/u10:2/55 [HC0[0]:SC0[0]:HE1:SE1] takes:
>    (&session->frwd_lock){+.?.}-{3:3}, at: __iscsi_complete_pdu+0x4f7/0x2420
>    {IN-SOFTIRQ-W} state was registered at:
>      _raw_spin_lock+0x2e/0x40
>      iscsi_check_transport_timeouts+0x4c/0x5d0
>      call_timer_fn+0x19f/0x630
>    ...
>     *** DEADLOCK ***
> 
> Take sk_callback_lock with read_lock_bh() in the recv work, as
> iscsi_sw_tcp_data_ready() does. The receive path then runs with BHs
> disabled, as it does from softirq, and is skipped once sk_user_data has
> been cleared.
> 
> The unlocked sk_user_data read was found with an LLM-based tool that
> checks callers against the locking rules stated in kernel comments.
> 
> Fixes: f1d269765ee2 ("scsi: iscsi: Run recv path from workqueue")
> Suggested-by: Mike Christie <michael.christie@oracle.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneeth@ucsb.edu>
Reviewed-by: Mike Christie <michael.christie@oracle.com>
