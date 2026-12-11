Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970476;
	b=fkOalcbQICRB5yIBThEwK0s7+xWlWHblyDrW8TcKJLRA4aPMq7TpxUH0GhkZtoqL27tK
	 WVlAIO1aAUDBrlom6t1yr8qsGlH6mFzZGRquKO7mkG4lyIXzgUNYFp3b8X3exgD+OL0s8
	 CpnG5cJjTquk0L9r0o6y4lqCIBxjZCN1K5NmK2vvEUgZg4WMgMuFgn11sBbmjH3SiFJAI
	 yzHDaXFVDd1BsEMD6IKDDq/nsccuOe/CyyY0x90aImGr7TP2xBYh7M0MogksRetnvDaj3
	 3BINfIqEa7K3BtD8M05NY8ffNvylKX5dZejHk1jAD2KEw12U6OvwCCZaWwty5UT3sdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970476;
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
	bh=3wweMQPF6L9x+T3f31vMMKSnmmG3NtobSD3c2NnPL7w=;
	b=HQlIkFTDpI1/MaxSyCCxexkdTU6LxUPhkvQjiKjq9TzedIolE83ycbwRj+oRZwdUUyvO
	 IPMTQfADlDTrMLiM+W113W37CcI+1xrVyTaY39Dh7s22GV4SifP0Ociz58/3dOV0I2v4v
	 r0adz2q0jtdQgGSOJ6UPLYyhfyZr4klw71ucpk8YNEmk17+h7LZA53gErWoUtCDbthXsb
	 LHMYCFlIdlRey8ADEUJ13SeRKh/GApFA+0Q5A1o4Xbv7NvGbTw0dGfQqo82lmXeYFFPmb
	 1v6EV22aleU5XVxIX0OmfuPRsKde6s+0QZHcRDNUmchldCUSxLv+kNqNSfgwhd22jXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vAwpfZ2o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.51
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010051.outbound.protection.outlook.com [52.101.46.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D3260A260F;
	Fri, 11 Dec 2026 06:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D3260A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vAwpfZ2o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MKEhMK0CPjycSt+OGvNJgMZ5feJ9IdUaZ1YmDkOPKIHCB0etNHxRcry5cfLO2Lo+sEnhhGvbwe8YyQvAmz+4RFmWKMzoBNxirML2INQuzS/4FmVDlRdpVKuFyTEJd5lVTdQtWNZ2lbNwdvJhNNHQUqDVVON8NWtbO1HCM4y7s0DLIKfjyD/lWz1O5cP4fWvEX27y6YWUvfh1lsUgu8t/XHqS+9KhWwmhCiCgVEaqzTFKFdnQGLo3PuTTPVqNpE0KH7gPw02WBMJk8Evscbgx4XdipZzgvcWwdVz6f8vdTpUU0H9QYwqniVoyZJuhszJATUUYGf8XbINOudx+47EZSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3wweMQPF6L9x+T3f31vMMKSnmmG3NtobSD3c2NnPL7w=;
 b=IdR/I3yGoe8QdDSGq2WoUYUITg7uwaKhdGfAloz7Iy3E+S/5u59r1SGgrdIDLe+gxS80nx4PaawLNxP8Y1kKJSjYVUSKW/0UepF4crh5yz5qEY1uD1JbSZBDTSXZ8FX0Cuwd6jptKtG5D5/xoZabm6LZnw3GXp4sT5aNP1TM1plnHAN5AdZYPzQ3W50SZAiOQ0FLyUn4oNVDhkUZiEleA6vVL07C61Xt2Ej0gxasQr+aS46Z/L8jvqyrgw1iCr/0m5ahtgK8YLR9HEHdb2hQ1xKj1Xn3AinQqylV3SmA5LwjA0Yr/rgyhlW2tDg7hIWEVtVFoVPgIgBasWk/PE1z5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3wweMQPF6L9x+T3f31vMMKSnmmG3NtobSD3c2NnPL7w=;
 b=vAwpfZ2o5sBFn3PSYLhag8ahqxsTt7M8VzeULAS2v/9sGI4qrwJcq5VyLvtc8bGM4TMk5+E0+KWrIEEiLXCh0gcvAkGbv3IUv5+94HcfYxAfz+rEcQ9vLymEsFGIzAnAYlS89XH0wOF4EMZjxvRp8xAx+NBPZfT/nvaYcf080V0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from FT1PR12MB863618.namprd12.prod.outlook.com (2603:10b6:170:e::18)
 by IA1PR12MB8587.namprd12.prod.outlook.com (2603:10b6:208:450::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:27:42 +0000
Received: from FT1PR12MB863618.namprd12.prod.outlook.com
 ([fe80::9c1:e17d:1a5d:e5fe]) by FT1PR12MB863618.namprd12.prod.outlook.com
 ([fe80::9c1:e17d:1a5d:e5fe%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 06:27:42 +0000
Message-ID: <f74bbf96-d6a8-4255-a244-9e56975c654a@amd.com>
Date: Fri, 11 Dec 2026 11:57:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] scsi: ufs: core: Support "ref" clock name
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
 <20261208092123.740245-2-ajay.neeli@amd.com>
 <33aa4195-4b10-4c1f-949e-4b2041940618@acm.org>
Content-Language: en-US
From: Ajay Neeli <ajaneeli@amd.com>
In-Reply-To: <33aa4195-4b10-4c1f-949e-4b2041940618@acm.org>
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
X-MS-Office365-Filtering-Correlation-Id: 8113e604-14fa-48f5-834a-08df574fdca7
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|4143699003|11063799006|6133799003|22082099003|18002099003|261026140227099003|10067099003|56012099006|261021121427099003|261028144727099003|261022105027099003|261009223027099003|261022075727099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	Fl/55w3bWdF7WVJ8orlttyV+LrRh65XoHPftelwtPooQqRZ75m8jpqbjPeqQGJNaAZqv2M2nENbTcuyzBJQKmMudpxY4VhQ9hUq1LwZrhrbPNJx23upMmyd+KWhWJpG55QrU9MFmnK5q+9KKU61AjkeY7+jBQmBRCwYWNO8WnJMlBf1BOedji37T/rFowYtxNjGH/O3UcfKcJe/9OeTDgC9wOgBpnt5cp2ZvLEsalA6BRxMiI6/8/jlWjIvj7DL19kLJZTlP8blPNnKNGZKsIGAjDorhdNio/hi+e6Ar2jbT4V/5G0CfnoOoSPrDtSGR24Q/s9cvRY7QCp22qm43lS2cvKul10FyqjZvFStMvsopJmCmids3YtoCqm6YMr+1f4BVfc8hZ/fT8qa8B8EeC+XLijbuo7C04iCiWN/Omd9KLZlsCzqGjILto/Ec2QR9Qbh/EM7e+MBDr5sklPkw7sAOr1StRbztfHlOFt470IrbbMo2wHrEZObTq+58vY5LDgYKXSyyHqN5LNqjwIeCoRT6UJ5uI+Jw8qNDGvctbAfpdl1Qn29TisQsfRclb/8yPFJcz9XF1xYvU7t4OS0R5uTywLXoGuWso3RfBzwJxOdi8GNqlJuH6kS7iolt9mgLIALKcWCHFuc7SfnGrIEw0cTQuH4LUkLDfliTMUhbqv0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR12MB863618.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261026140227099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261022105027099003)(261009223027099003)(261022075727099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c1hSTEQzb21EVUxEbHZlVS9uTEdGeS9WSTV1VzhaTTRPamRPc3dSWXhWOXNi?=
 =?utf-8?B?blpxakNiMEZ2MmxCaENMVi8yMkZJZFM3R3Rrb2dxbXVSSE0xTjRWajE0WXdI?=
 =?utf-8?B?MXUvdFg0UE9jZ2lrUWoySThadURxNE9uY0FJL08vZ1FHN3VTV0VrS0VMeGE1?=
 =?utf-8?B?c3JkV2w3dGJybGhDeFpCSFJiYTEvMENnbXFHbWRXNy9lbnJ6YXFOOGR5L2Vn?=
 =?utf-8?B?aC9pT3lscXRYYkpHN2o3VEJoWFlVc3RCM05GYWNjZitZUEZIeFIyYVhqTTZU?=
 =?utf-8?B?Z0p6VFJLdGVzRDNuRnlHR0k3UVdnQ2V3K25lWWtZbVUvWmUyVElVY29tcTBM?=
 =?utf-8?B?aWoxNDVDSmNaalZRRE1xREZsK2lyUFYyV1JPMTZPQmltQ0RuWDEyckJUcW1r?=
 =?utf-8?B?dmwwTDF5VkxRUWhJOWc0ODFyVDhGa0pyRk1zdHplSU5YQ1Q3c3VMb290NzJN?=
 =?utf-8?B?M3lyYzFkYTRSS2E3UjNWL2xvdWFUQm9sbTFpaGszeEswVVk0MGdKMFhZMXp2?=
 =?utf-8?B?ZjZERmtFeTB5c2pvY1gwYkR6cTJreW1wN3J1UG9YYUR6WC9lVm04VzhzdUpz?=
 =?utf-8?B?Rzg2aFJ6MWQ1QXBpa0J4cWhWTExKeEVjV2RkS3JwWmhtVE9wUkFLczcxVCsz?=
 =?utf-8?B?bVREVG5EaFRyQ1o0Q0VxQnk5aFptSmNvOER5MmI5MzZlVi9zTTRaa2I0LzI0?=
 =?utf-8?B?YUplbHBmNDNMalZpZ2tLMm9BOFRPdTlqRnF1MkI4SEg2d08vRzB0RmowVDJv?=
 =?utf-8?B?a3N1QWl0bGVQOUp4MTM2NERaZzBMTUFScEhaeWtKT2xqeWp3YUtXT3E2eHdx?=
 =?utf-8?B?cDVaa2dlQitMT0tZSDJ3UitVUHFPcFlpOTZPdUdmdFBWZFFyY0hxVmhiYlcy?=
 =?utf-8?B?SGNqL3dwaVFld24vc0JvNEl2VjFXNWtRdmlDNUNrQkYrZnI4c29TdGUzcENH?=
 =?utf-8?B?d2tCWEk1SFVlcDE4b1BweVZCMk9BN1Q2dUM5dHY4eS9hQncxWTdJUTNKd3p2?=
 =?utf-8?B?aGRYb051eUladUdFc3ZXUHRTMWFjbUg0bGlkY0ZlNUhZY01Gb0lQMjB0UWNw?=
 =?utf-8?B?dUFleUxCeXVaWHZVSjM5cGxrMDI2dGtaRmZMSngrcFNEcU9UNnNqT3ByQTZm?=
 =?utf-8?B?VEpNelZtMng1dWVscUdnaGdxWk5ET1kvT0syb3lkbEU0UHptZW5yT211ZTRO?=
 =?utf-8?B?WUhLS3VEcUgvR1J5dEVROWdQSXNQRElNZ2FpOUJTUnBqTi9qSXdJMHZadlVu?=
 =?utf-8?B?ZmxsWkJuSlN0ck1yUThIVXVUQkl4Z0drdXArYUl2YW5vZHBwZTFNdEw4TTVt?=
 =?utf-8?B?RXdjZEVmaVBnam5yejBNL2hkZFZqamNGb1ZyZGw2SE1Gd0hzdjhLZERrc1hZ?=
 =?utf-8?B?QS93NGVDbVdkcGs1dXRBNDNhODFsc3lnTmJNY0J5eXFhWCtBZjNTV2NESVov?=
 =?utf-8?B?WWFJUmFsSGFudjVhb21YMm82S3EyZGFuUWZxZ01oa0FZTlNGSVJLQzlaR005?=
 =?utf-8?B?ci9vVGp3VGtwa28xSHlPcnIvWnNMZlN2ZE9hbnQrTXhnMkY4WUVZNkpPVG9S?=
 =?utf-8?B?SkNLSEV2Q29wdjRDYlB4NmpnY3Jyd0lIUkVPSG5vaTdHZ0U3OCtmaXovWTQv?=
 =?utf-8?B?Zkc4WlptcUpxajhMYkJTQjNlUU44Z0dHNjdnNmt0NlV4UWw2RUNsSG5QSnVz?=
 =?utf-8?B?TFZ5REdRZ25sL2VYNHg3bFFnOURzTWVDelJMeFJJeXRVc1pRUGZta3hKQ2pU?=
 =?utf-8?B?KzQxTWcxK20zcndpM3FxRjZjSFUzaC8vWUZuTXBHNHpITzE3ZzNkUjR2ZTFU?=
 =?utf-8?B?Sis1M1lmUjlpMjJmWkxNOVYweDFMKzI2OTJqN2MwWFpGYnpEbW9hNGNCdFRo?=
 =?utf-8?B?WEhVOTVVUUpTRlRuNmQ5VWhUM2dEL2o0Mi9VZWZEVGN5czc4ZzE4UHllUXpt?=
 =?utf-8?B?dXBFSnJMUUphTWN6V2U2dDJibFlsWkV5S0VMQldPeFY3ZXI3YndSVVpDQjAx?=
 =?utf-8?B?VVhpVGlYUTlPd3BiS3NVcHFuYkxkeFBienQ0V0RrcmMzdWRabllYQ01iZkNl?=
 =?utf-8?B?UWVUYU5yR1FTeWg5NkFaZ29IYjJ2OFM1UmFsQVM0VGJNZWxkKzJ4UGtDT1l6?=
 =?utf-8?B?eXpsME1Ca1FaQURySWVKUDNHNVJqdkY0cUFqNFJzLzlnQU1BU0ZmeHFiS1Av?=
 =?utf-8?B?ZW9EdFRCLzJNT2R6RXhJMjFUL0FJamEzNzN0a1EvRjNWQkNDRkwxVVlLb2Rj?=
 =?utf-8?B?bmlMNUZ1aG1icTFreUt5b2pSUnJ0aXc3UUl1SkwvK0E3WjhrRDZwMUo2cWpL?=
 =?utf-8?B?QVhPZXhpaWQ3dytRNy9LSk0reWdDNy93WTMxWnRHSnFjZ3AyRUJyUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8113e604-14fa-48f5-834a-08df574fdca7
X-MS-Exchange-CrossTenant-AuthSource: FT1PR12MB863618.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:27:42.7217
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0PeG83/gjckgkvkXqeoIaV9ncaAV+uBtHFnZDiU0Oph9ogg4znzdCL9hw1zpGKO1EmXzJjWvtwPOnaSVZbzuDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8587



On 12/8/2026 8:27 PM, Bart Van Assche wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> 
> 
> On Tue, 8 Dec 2026 14:51:22 +0530, Ajay Neeli wrote:
>   > Allow "ref" to identify the device reference clock in both the
>   > freq-table-hz and operating-points-v2 paths, and when determining the
>   > device reference clock frequency. Add a helper for this check and retain
>   > support for "ref_clk" for existing devicetree bindings.
> 
> Please also update section 5 ("UFS Reference Clock Frequency
> configuration") of Documentation/scsi/ufs.rst, which currently only
> mentions "ref_clk".

Sure, will update it in v5.

> 
>   > diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
>   > index ee643830a57a..fcc65e30cfc7 100644
>   > --- a/drivers/ufs/core/ufshcd.c
>   > +++ b/drivers/ufs/core/ufshcd.c
>   > @@ -9992,11 +9992,11 @@ static int ufshcd_init_clocks(struct ufs_hba
> *hba)
>   >              }
>   >
>   >              /*
>   > -             * Parse device ref clk freq as per device tree "ref_clk".
>   > +             * Parse device ref clk freq as per device tree "ref" or "ref_clk".
>   >               * Default dev_ref_clk_freq is set to REF_CLK_FREQ_INVAL
>   >               * in ufshcd_alloc_host().
>   >               */
>   > -            if (!strcmp(clki->name, "ref_clk"))
>   > +            if (ufshcd_is_ref_clk_name(clki->name))
>   >                      ufshcd_parse_dev_ref_clk_freq(hba, clki->clk);
>   >
>   >              if (clki->max_freq) {
> 
> While looking at this: ufshcd_parse_dev_ref_clk_freq() calls
> clk_get_rate() before clk_set_rate(clki->clk, clki->max_freq) (and
> before ufshcd_opp_set_rate() in the OPP path). This is pre-existing,
> but if a platform relies on freq-table-hz (such as the
> <26000000 26000000> entry in patch 2/2) or operating-points-v2 to set
> the reference clock rate, ufshcd_parse_dev_ref_clk_freq() will read the
> unconfigured rate instead of the configured one.
> 
> Should ufshcd_parse_dev_ref_clk_freq() be called after clk_set_rate()
> (and after ufshcd_opp_set_rate() when using OPP), or is ufs_ref_clk on
> Versal2 already a fixed or pre-configured 26 MHz clock?

On Versal2, the UFS reference clock is provided by a fixed-clock at 26 
MHz, so its rate is already configured. The ordering issue does not 
affect this platform.

> 
> Thanks,
> 
> Bart.

Regards,
Ajay

