Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970487;
	b=2WtfOYXuZ7dZDAncywCLe5qwMR0loym83IfBb2Evuy6FSM5nXG40HLb04OTCLb38cg3q
	 h9UUYUD97wXAV9wX+JqLrCyt1x1geLDHZeX7VtkyxS8cliShVIX1WQYDllrmQnRxsAyZY
	 8UZZzZOT80JJhajnroE+/QInDJCzgswCS4Nb3IjzeFnhdJozZ3TOJenCYZLo+DTedQ1N5
	 Ff8mh6MGk5nEy2NTvWZiy9ASt9kiZpEgIZqFaQi/ShCrz79nqwZpxV4mSj+O/OgfbiQmS
	 +E9t1rax/zkaltUP0641AlKO5qJzrgYYRaa1Nc6sY3EETEsbOo+DBNy4N5KkqNCrihg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970487;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=2bJczhXuQjAYf7bQUtufiRUExqGcgTyrWeutJ5+WpRc=;
	b=uMBG5bSZSV0u8B/CDs2LyevVOP5/cFlDsBuUt+XXXYnRNXtvVHIMTMmAvmt3/hKyOLoz
	 81+1sbU/CT9oU/06Vg2KVNid5NXiTN3Z3QPLldkkA/WY+6dwZ8OlUpsRmigaTgXoXgYri
	 s0aFlcwmFKfpz2cP9TnJctR3/d0Q1E17FvH4Oa+zeZK6Cf5FkEPNzh10U5Naio5ao75rH
	 2y2gON37GoJ+mAq1qv+3UH+34aJ2ED2NheEGz3w/8eia20sAfR/cqfu+o5VdckRRcnyFe
	 rFwrCdwvOzY62NL0nGYuElShCHNUzm3UTkJ95Gd5hptUELGGaC1tc71qDoIQf8O3ccA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zoNecKUW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.22
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011022.outbound.protection.outlook.com [40.107.208.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40D1606A31D;
	Fri, 11 Dec 2026 06:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zoNecKUW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ceHneZ3pH2r6qYexGDh7rFHfjhGpLL5yRd0pAlc80K0Z+Wv887LJkR+sfgofX0GtYOUdZhvnNBkGI+omhoJoTWA48VyBbnZNt/6HA+6OSW+bRuPnvoEUezE9ub7Hk6fm8vJi7uaWdWgWs0f0iJp/0Bprf5HqWLegHWhIl6JOsSf1n0TCSj73viEn66fMHGgbJDPfphhc3fvhprQzNamBCzrTUCKQffWKGblnf6PUZA7SHFZaHU9rRs8QiL2i8v9QtaCKiuGvOHSPzegcZrtabiCPClFa+7Q4wqJV6lzEGaMkmJw5fIYP0G/KZZk3S4c1UYHW7fYIt4cyNjhxLlJaTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2bJczhXuQjAYf7bQUtufiRUExqGcgTyrWeutJ5+WpRc=;
 b=Re9yyeMKICWTiwNa2lSdhY/yrKXjcTQsz8Kp2azi0oViH1TF1Omyja/Q5kSGwdBZGNiHOG6cW6zJh1igeISTYiuWrwOcQhvPvXkLUOEplZ67Z4H+JGUoiuNoasohCM5KC7Px9OM6L994Pd471Sa4SWfD/Fo8cp7w8C/KaeOSO1amNhR+7x+c/sVN1P0IVpaT4Fh9O+SujiDxhxXFbjk5rTRyg1gQmv2TPLZYIMgK2NVw/E7wUA2qNUYRIdRyATzJRNjlRaRzCaMgKp7abK6zkuXHjNJCyUi4vhkghXCpv11ArRD7ocjC+jaioVRA4OO6Dy+zxEtv8OurneTDyvABAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2bJczhXuQjAYf7bQUtufiRUExqGcgTyrWeutJ5+WpRc=;
 b=zoNecKUWVlh9TQY9jGEKC3ob49io+3nOG8EpawkeeG7pFr9zAGbd4N3dHgeaQQzjR82RMwh95dI6CZ+GAH53ntzndn2UFTObIvNAz+QNA+2FtEDZjZz/Rcm5vjCCq1J9nPhW9IJcRiBJQCIAGn055hBnpZkP0crk5qPpQzNrACg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from FT1PR12MB863618.namprd12.prod.outlook.com (2603:10b6:170:e::18)
 by IA1PR12MB8587.namprd12.prod.outlook.com (2603:10b6:208:450::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:27:52 +0000
Received: from FT1PR12MB863618.namprd12.prod.outlook.com
 ([fe80::9c1:e17d:1a5d:e5fe]) by FT1PR12MB863618.namprd12.prod.outlook.com
 ([fe80::9c1:e17d:1a5d:e5fe%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 06:27:52 +0000
Message-ID: <48227f3c-9a5c-49b4-a369-32227ef123a4@amd.com>
Date: Fri, 11 Dec 2026 11:57:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] dt-bindings: ufs: amd,versal2-ufs: Add reference
 clock
To: Bart Van Assche <bvanassche@acm.org>, "Neeli, Ajay" <Ajay.Neeli@amd.com>,
 "mkp@kernel.org" <mkp@kernel.org>,
 "James.Bottomley@HansenPartnership.com"
 <James.Bottomley@HansenPartnership.com>, "robh@kernel.org"
 <robh@kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "conor+dt@kernel.org" <conor+dt@kernel.org>
Cc: "alim.akhtar@samsung.com" <alim.akhtar@samsung.com>,
 "beanhuo@micron.com" <beanhuo@micron.com>,
 "stanleyjhu@google.com" <stanleyjhu@google.com>,
 "peter.wang@mediatek.com" <peter.wang@mediatek.com>,
 "can.guo@oss.qualcomm.com" <can.guo@oss.qualcomm.com>,
 "Potthuri, Sai Krishna" <sai.krishna.potthuri@amd.com>,
 "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "git (AMD-Xilinx)" <git@amd.com>, "Simek, Michal" <michal.simek@amd.com>,
 "Goud, Srinivas" <srinivas.goud@amd.com>,
 "Pandey, Radhey Shyam" <radhey.shyam.pandey@amd.com>
References: <20261208092123.740245-1-ajay.neeli@amd.com>
 <20261208092123.740245-3-ajay.neeli@amd.com>
 <447c4dbe-bda2-46ef-ac37-9d8463ef2803@acm.org>
Content-Language: en-US
From: Ajay Neeli <ajaneeli@amd.com>
In-Reply-To: <447c4dbe-bda2-46ef-ac37-9d8463ef2803@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0006.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:80::10) To FT1PR12MB863618.namprd12.prod.outlook.com
 (2603:10b6:170:e::18)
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
X-MS-TrafficTypeDiagnostic: FT1PR12MB863618:EE_|IA1PR12MB8587:EE_
X-MS-Office365-Filtering-Correlation-Id: 59cf6cf8-01af-4880-a537-08df574fe267
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|4143699003|11063799006|22082099003|18002099003|10067099003|56012099006|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	+wmt6zzJ3YG8v1u25AbyfGV9xAQJwHnnNpQWrcvTEb4VGctFs1KcqPRAz4dUZTECZBDwXFyXTAXHpieja3QTC2ttCnvQsNiPu+3NmgC/9p8xXlqc/oWGpvxK4Z6RW87J3jafN5i6Ij89CAJ6JCL+hU3ATQY72x1Hb/VZTZumvQlJQby316Faz7Sx5FD2b8U7eRnZmvAzzMH75QID/NYw2aqBAqTbBNrM8pahh0I5THvriI41c2wQmSUtzahC14TAt8rVNz43B7/5cPCKBXSpwh3XYd9G91ah4218cMONpgSTM24YMhBiuDLCiskNBID5ECuUGq7I1ExGBkNR4TRVUbrPlvO+A25XsIWZUjUq/hcAGGvKYMXjKf0GHZG194SdV3ey1gjflqR+uljbalV1opEd8Y3pzKMxMnC/cpFTKEEcm9n5y9t5hB3D+SVwHS5IrMOshCLvBhHSdQcZrbEQQcpI7rbjvyFsF3KA3D3FSzKs4vD7yDmO9cdNUixUKUgvh6IScSOtXI5a1ANWIBAPWNQxobcf0NX3rZ2kAXm5qUrtRxw8fSk6v7HrNPpEr60E7HnzcHvS0ZK8lq6E+PFFRFScRRIBxcWINGOonBHLNhfLwZbehnsFsfF5Qq4zOpTJf2T4Kuie/4L2Ul4gsipxGiUokyBZFwIElFtqTkDf89I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR12MB863618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dEJBSG9yWDFoNVhlT3hGZWtJdUV1aHpqdzJsV2ZCazVJMWppdnNLcU5SSjMz?=
 =?utf-8?B?bHhYUjZTc1lyN2JFMXg4RjYzdWw1UzN5bVFRZVFTNFlDMHhsMExVVFBrelN3?=
 =?utf-8?B?VlVKdzNJek9LV3VqVStSRjF0SXBYS04yQnpyMzN1S0RoUGQzeUtDd2VJZHhB?=
 =?utf-8?B?bjM0WTh4NVExdzVwZFlodk9TRCsxRzdtVHRianF5TkpGb2t0NnRwV09aL0dm?=
 =?utf-8?B?SXBxQlk4UHhkang3NENuS0VxYnMvT0daaXpPbUt3VUtCYlM3MGNLTDhiQ3lO?=
 =?utf-8?B?eUtZTjgya0E0ckhqNyt0empvMmU4NElhVTc2R2ZkZE1vaTBJVEIrZzRJanB1?=
 =?utf-8?B?NnQvTnNxZ2VsTWpEdXlIVVlpSlk0TTBVOXp3YTAwK29hRm8zUUV2TVJ0MHAv?=
 =?utf-8?B?ZmVrSlJwdVRXK2tJNTIvU0J0V0ppTWRVeFhnYTlsZ1dlcG5PazNadDhWRlN4?=
 =?utf-8?B?cSs4dlpNVDIxaHQvcG5NZ3pwWHZaZnZqRUpwMUVIYVdIdUxuRlV3NUltaE1V?=
 =?utf-8?B?TTdoMkovNFRwL0EzbTgrbi82RFF5UitwTVdYOFQyb2prMVk1T2RjVHBvKzRx?=
 =?utf-8?B?TENkdzQ0Wlo5N3NaajZpVHFVOGcyNnRzMkY0Mk9ocVA5V1VWM0hPNnBmcjcz?=
 =?utf-8?B?OXhzNURtcFRUc3BIQXRSRVlWNE1EUjE1c3FoZzhGMXRBSEZGZzZWTldvRGds?=
 =?utf-8?B?OTRrcndpSVZ0dE5wNUluNWNQaWRsbUZnUjRJbkttTFpHRWpTYzZvejJ2VEs3?=
 =?utf-8?B?dWU0LzNxeUZac2pYN1RqN0dXQUhzSFpjelplQXZ6ekJJWmVPdUpMMEU2NG0y?=
 =?utf-8?B?SGdxVVRKZWN5NkpqTnhqNk9hTmMzNG40ZGNWS2dua0hTOVVjWkVod3lmdXYx?=
 =?utf-8?B?ZHhkSU1WTnlYL0UxZWpLSzJDKzFHQld3ZmdmRjFxS0RNRVFmU3o0REp2WlBK?=
 =?utf-8?B?SXhQWCtaa01FREQ1emFyMTZWeEtRVWFnUjZJMFZCODZXTXpXMEZURXhxT2M1?=
 =?utf-8?B?Y3pWeGxGajdLbDhHcjdkMnArb2hETVVTZnlmTXk4bnJDL3h6VmM1YlV0Q3VF?=
 =?utf-8?B?cjZCNGh6cEJGb0FpVnAwS2pkV1R6enBVc25RUlk2QlVwZFFpR0JXSlFYcDZM?=
 =?utf-8?B?WWFZRVhuc2MzL1JIc1ZkWWp5TEFSdnNpS3h1aERVYnM2bjQ3ODZXTUwxQnov?=
 =?utf-8?B?YlF4ZENOY2dITEpSQlNpV2FPd3hUUTNGWHJ1cGNJajc4RDhzZjlFQ09XdWNv?=
 =?utf-8?B?UXdLWXU2WUthTHJYbXVOUE9vMFR3WnhKdlNEeTVWbjFaU29qN2RDRzAxWDRl?=
 =?utf-8?B?UzRjRVFjc2F0MWxpYkdGUzk5bitRd09CSDFPZTYycC85SHV6MzdtU05LVUN1?=
 =?utf-8?B?aDYxYXBOcFBrY1YwSWh1djE3ZGNSNU5ueklwVVFGUGV1NmI1NDB4bysrN0ts?=
 =?utf-8?B?dnphZW9TZE1USW5SdVhNcjRDamY4ZGdQSWRrTmQzVklFSDhHWUl4T1hPeDdL?=
 =?utf-8?B?WEU0ZmF0eGxMb01sOUh3R2xBMUlYa05iSDEvQWpqN0xiYVNPbm41ZmlaRUx6?=
 =?utf-8?B?dDhzaWwxYXAvNjlkLzhaZ1ZKb0lXNlluTXo0MUV4cm5hYUNhNExZbHN6elFk?=
 =?utf-8?B?Vi9EL1I2RDRGNHlhcEtURUdualJKeHN1MURUZDhhRnRnN0p0dWtxVk1rbm41?=
 =?utf-8?B?MmRUYTZvOE1HSXBlYVkydTNFSzg1aEpEMURPajhlREdWNXl1K0k4Vm5ZVTdL?=
 =?utf-8?B?dG1Kbks5aVRlblBIRy8rMnlrQXhnSjFDdWx2dkdPb1FvUWhoZTBSbHVDT3ly?=
 =?utf-8?B?aFl0TTBvVHNqN0crN3VGaUYyMnU0aDFwTCs0N0lGc0lRamtRSUJmeUhqN1pa?=
 =?utf-8?B?NnU1ZW41eDEwTFJnRmlMRngyN3NFYjRabjBJWlR3b1o0QzdUWWhJY0Y2Y21F?=
 =?utf-8?B?VGJ1ZktqMy9xcnFoTk5qV1hDM2ZVdkF0U3RvU3MrdkJGbHEzYXo4MGQ5WXhN?=
 =?utf-8?B?T1Z4U3FITGh0eVVmVVpqRXFRQlNXRm41bGd3aWlSajRhaFU0RzMxcnRPem5a?=
 =?utf-8?B?YUVTaWhiSFBDQjc3U1JDU3lWeXJvZkM4WEhLampqdTU2a1N4ZlNhQ2tpTklI?=
 =?utf-8?B?NkZtVmEyZCtsWFBZQjhpMVFNWnhsdFEzaGRkdEt0NDBNRG9yQ3cxMWNrU1lP?=
 =?utf-8?B?YnBydStqcXM0Zkl0a2RZRlVTbm9iYzNvKzZpb0J5OGdrbU5Pck9PdXRKcjlD?=
 =?utf-8?B?S3kwcG9VVzV1dTYxRUJrL3V5QTlISE9OcVgvV0c3OTV1V0svbURQY0U2TU9O?=
 =?utf-8?B?YVcxYUVoVGFZbVFmTlh3d2xvUEZWSjNUNHMyWVcvZkMxRGtDYnRYQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59cf6cf8-01af-4880-a537-08df574fe267
X-MS-Exchange-CrossTenant-AuthSource: FT1PR12MB863618.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:27:52.3092
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zjvJ0Gsi0IuO2gVU4FBwYe3kFStfX8Mj4eAkd7soYbJ4xqKiw3/zmNqFmgpCFrLMsF7kGxci7WxVPBsQc5olJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8587



On 12/8/2026 8:28 PM, Bart Van Assche wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> 
> 
> On Tue, 8 Dec 2026 14:51:23 +0530, Ajay Neeli wrote:
>   > @@ -52,10 +57,10 @@ examples:
>   >      ufs@f10b0000 {
>   >          compatible = "amd,versal2-ufs";
>   >          reg = <0xf10b0000 0x1000>;
>   > -        clocks = <&ufs_core_clk>;
>   > -        clock-names = "core";
>   > +        clocks = <&ufs_core_clk>, <&ufs_ref_clk>;
>   > +        clock-names = "core", "ref";
>   >          resets = <&scmi_reset 4>, <&scmi_reset 35>;
>   >          reset-names = "host", "phy";
>   >          interrupts = <GIC_SPI 234 IRQ_TYPE_LEVEL_HIGH>;
>   > -        freq-table-hz = <0 0>;
>   > +        freq-table-hz = <0 0>, <26000000 26000000>;
>   >      };
> 
> Per Documentation/devicetree/bindings/ufs/ufs-common.yaml, <0 0> should
> be used in freq-table-hz when the frequency is fixed or configured by
> the parent clock or firmware. On the other hand, if ufs_ref_clk relies
> on freq-table-hz to set its rate to 26 MHz, note the ordering issue in
> ufshcd_init_clocks() mentioned in my reply to patch 1/2:
> ufshcd_parse_dev_ref_clk_freq() currently calls clk_get_rate() before
> clk_set_rate().

Agreed, the reference clock is a fixed 26 MHz clock on Versal2. I will
use <0 0> for it in v5.

> 
> Otherwise this looks good to me.
> 
> Thanks,
> 
> Bart.

Regards,
Ajay

