Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798141890;
	b=yHucBwe0/jgun26jKyIe7oVIUzDkP942F8tZE6F+8XSJ46vcQXXL6WVsAXZtLP1IoHIo
	 CpS03eZU6xDu/m7A56aWEFCg2Kfl21jmQ0TB7AaprV4tCg/TfawZWCtrX/3XvEU7B6qh0
	 WaKpDlH23I7KEahrrCNqhDEUuDUnVI38DAPU1AtEijhomgQxVgcsx8DGnkjXL1w5IdciQ
	 0SUJuxPZWAe3pjO2dLzan4dC6MzoV5Z+6iJfcQ4NhFoWF8WBTIYiEOc3vLyU/eXiJ7pnA
	 srb/swKsrVZP4hGX82MAOwgifXbX7sEu1NadbMY7MQkSONC78JoAt1e/UQDVhwGQXrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141890;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=K/ANnuKWaomLP3oxxaZYih040SiISt0KSEa81EtVKOs=;
	b=tvGWlLOxixsHlkKNgNIgf54YeI7/qklacocHeo2i2+BdGZ7O0jmbPbND5XPHX5cWNEaK
	 M2f9DRUUwwB72S4kzf7IQBLli1nVWrZzCMHdIURfb3g+UiSE+10KX51ZK3W5xzlaxZBjY
	 GxfhEh8qSFEv62+1PabPDHzv1D8TZgFTpRiDTt8gZVLnlM4G8yvDJtJWZbzmj657Lkigc
	 0EMHKQH0C8dbvzn3tFYs/1IsIaMV8LmsJZCYz+XeEkbCWfvjycA7/FdrUhVkc+PVH+9WV
	 xO2D8EuVMpEst9P8Fa35ePeGSZpZrfPfPDh3j8EjndinCuK/XrS0IZTjPdn6YR4c7mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dIqSfOTZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.20
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010020.outbound.protection.outlook.com [52.103.32.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E3F606A31A;
	Thu, 24 Dec 2026 19:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dIqSfOTZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wS+oQLqWsooiqAqBHAomcd22iMKaOx3JCwO+0YSBLSAgrtT30tJZ3ZIZAkXtFeFfaPBR3DqIz1yWEIG1t+6bSxOzONkJS2kzBFaZKlgz86XSOWjXhns/qAT0QOPANA0i2qMU7bRBU/PN4/aXCI8PPcg1Nws6vwgnZaCzw8PTsDX/ovJ2yfwRKJ1Dkcuc9j7F0SsKHclq2gp9dm3XjtgSwU+cyCv/OUVTJ4WlX4kK7Ke45dMPRC2He5ZgyHU8Ji3oE/NhyOpvtRlpp0ee4zcVIQvjhLLZnCBs4GDQgw8MFcTYraLzaeDDT1CIWOHKqJgr4KzZyWnH1x25sVlGUgZ1wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K/ANnuKWaomLP3oxxaZYih040SiISt0KSEa81EtVKOs=;
 b=LBfgHvO2BV/JQ7SYzAgotji3fS6GBWyCQBH1fdK7nAA7NvYbvsc6AydeSHw7z7yEwz71cLfMiOY1o7Xw8tw7zrlAH8f18k+sLF5DGBOjhIDFbP9pSvomZ1AeFmBnPF1Xe4CtdcsZ1bd43tz/ioBBwVY2OQHjDV2eTuEjGbbCzTs4FUhcVZKvtNhrKR8IPq1+gwn3V2+tFGZ4myKtwzpYCfwQlYPsTx6o/3X1dqFuSnTd0zZZsQi7IAYQfOsAdHGYXJTZXSbwC5iH5i6THuLx9756CY7MJUCSOYOCGX6xo4mOjDr3j55CjJLbVLiabRufsXOpB0Rgcz4cTLUmCdvHvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K/ANnuKWaomLP3oxxaZYih040SiISt0KSEa81EtVKOs=;
 b=dIqSfOTZqx6kkkoCMJjGmQfZyCeip3gdUCEY6DOFvDO1TLtZjao2t1vqaimbRxsELueBlIc0n5xdcLd8oHzyNkol6BQGLNE5tssH3zKOMe+dp7Zjub3R8/rIBOOW/R11wf1o4yDKnTq4A3ieIyt3iG1iHzKrdeKt2G1PpXTapkjuftvoHuYICPflXG8KLIbRKyjvMH3S1/t1LiwtHC3+NWCnmWvS4wOntg+WTj+OtiHvYBp2ysHdhGiLMRgQcviBDxrcfiHUqari/+WXzmt30V5VrIS1ZQnjabbHhYSAiGu7QJlKzUPP2ilOJoxADF1y7lF/RxiUn+bpOKh6btSbhQ==
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM (2603:10a6:501:98::24)
 by AM9P194MB1252.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 19:51:27 +0000
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9]) by MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 19:51:27 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "Martin K. Petersen" <mkp@kernel.org>
CC: "tomas@solveintelligence.com" <tomas@solveintelligence.com>,
	"linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	"target-devel@vger.kernel.org" <target-devel@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Leon
 Romanovsky <leon@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, Sagi Grimberg
	<sagi@grimberg.me>, "linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>
Subject: Re: [PATCH v4] scsi: target: iscsi: only reuse the waiting Text
 command for a continuation
Thread-Topic: [PATCH v4] scsi: target: iscsi: only reuse the waiting Text
 command for a continuation
Thread-Index: AQHdk+Ap+bxvC8pBZEGES1t2GkB1CA==
Date: Thu, 24 Dec 2026 19:51:27 +0000
Message-ID:
 <MRWP194MB2957AB27F56E6DEE4AE4F41BA726A@MRWP194MB2957.EURP194.PROD.OUTLOOK.COM>
References:
 <20261224-iscsi-text-double-listadd-v4-1-44dd6962588f@jamessawyer.co.uk>
In-Reply-To:
 <20261224-iscsi-text-double-listadd-v4-1-44dd6962588f@jamessawyer.co.uk>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: MRWP194MB2957:EE_|AM9P194MB1252:EE_
x-ms-publictraffictype: Email
client-request-id: b0bcfc4b-76c2-403d-b9e0-9ea4f26e474e
request-id: b6f06d92-d12c-4251-29b8-08df61f74c69
x-ms-office365-filtering-correlation-id: b6f06d92-d12c-4251-29b8-08df61f74c69
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|8060799015|8022599003|38102599003|31061999003|19110799012|22091999003|25031999004|261223233016899003|37011999003|24121999003|24021099003|55001999006|15080799012|25010399006|10035399007|3412199025|4302099013|440099028|102099032|1602099012|12091999003|3071699003;
x-microsoft-antispam-message-info:
 =?utf-8?B?VjZKUnRIV2lndzdEbTlaT2ppcTBBZkhjajV6cWJIYmdnM0ptUWJPbllIS25i?=
 =?utf-8?B?ZjlGUHg5aEJnTzBxUlR2VVFsSGRtRzVmQTR6NW8vSVc0SGt6NlE4c3BnaVBU?=
 =?utf-8?B?ck5zc2tqRmZ2WUZFUmFXdlUrOWhOMVVOdzhuRFRpQ2wxZDlFUDlLTWo3ZmxN?=
 =?utf-8?B?UG9TUTdrOWdqcDVuMFkyM1VMSDhVUEhtSEhIRkZWT2NCOXZQZDBBTWdkbVdX?=
 =?utf-8?B?QlN4THhKRExxSDgwdFp5V0RJazdUMjV4ZE9GaXQzTnRvSGtibFRoZG01dGRn?=
 =?utf-8?B?NXgyR1lWRXVySlRqc2Q4QWJFaFJWYm5IS0FGODh0dWsvUGhnUFRxY2VEbU5v?=
 =?utf-8?B?a1FZUG4yZVFEUVFHR1RqdnM5OG8vaXh5QXNlSGo5UDl4V0c4djJ6VXF0aXB1?=
 =?utf-8?B?L2pQYnRmd2NsSUYrdzAxNTF4dXM1TnpKcENIRXRNU1F2ZGxFVUs1N091YVRH?=
 =?utf-8?B?Y1Y1TjFnS0UvNjA3QTNDZEV5a0dOemFmNUNVWjdxbEgrNE9JeWwxTjlyL253?=
 =?utf-8?B?Yy9WUy9TbzFTWXZLVGY3S05EYXRibUVaM09PL0tFM2R1Ti85Yy80bmJGMVY4?=
 =?utf-8?B?NDltU2FPUXhrRTA5cDM2ejV6dUNJK3F6WGFvNG9UWVBWTWRhZE1kdkVrY2hh?=
 =?utf-8?B?MU1PdGRrSm1WRk4xdlM1L2dPVTZpKzI0ZFRCK3kxWUlhMEFzaDlaM2JPR3VE?=
 =?utf-8?B?WFhVUDA4N2djL2NtenF5bklhK0xGYm00akdNcm50RzhMSGhDdHZ1dThvQmhy?=
 =?utf-8?B?U3gyMDVobTJ4MWdLSGo3azlkQ1hFdDVhSlRCdXNJVzRGM2V4ZWpET0tmZ2hh?=
 =?utf-8?B?M29VVy9EYXd2Tm8vNkVVZjllaWNPWjBOK0g2Zm1hSjJRK0h6VkFPL1B5M3dh?=
 =?utf-8?B?ckFwc3M1RmVDemRZZS93UFNpa3NuMVdKMmlhYjdoMmlibXJKcEdGRjFKWG55?=
 =?utf-8?B?c1VPdEk0ZWhRc2ZkTytERzZENVQvSWI4OGkrMmFJdVJYTjVZcENqeVdPdVNs?=
 =?utf-8?B?NVBwdkU4QTQxSDVHTElkTlNxa013a1FtWmE5SlpaV2hMVGg5d2FURmo2WE9s?=
 =?utf-8?B?S3UrZXNmUkNobXU0R3FNd0NhZlhHeFdCcDRKKzFSc1p2dW50RXh5aW5kUFMw?=
 =?utf-8?B?YWJmZ3pQV01yZHRhUStpQUZoSnc5RzZ1cDFjME1WcU9KSU5kNG82Zlp0a2dG?=
 =?utf-8?B?ZzBPU3V6WXBmOE5xSDBrb3ZHOHBmck1Pc3V4b1FMTW9NMER6cEF0WS9SU2Ry?=
 =?utf-8?B?YWw2UHE5VFJ4VGplMytJQmRpRGlweUxiRWhtT0NDREE4d2poQzZYSU5uV2tP?=
 =?utf-8?B?QkVsRzlvaXFEcURIQlFxZWUrTWhISFhOdnZjRnljRk1nQVFtN0pBMmJmR0ln?=
 =?utf-8?B?WTZMRnhwNjIweDlSM1VOdG5LOHI2WGJqQkdlSnlDNmtuZ3IrSjgzaUNyYnZm?=
 =?utf-8?B?ZDJ3NWJpZ2EvMGMzVUpVZjg2UlFNakRSaGtHejhacUxnc0FoR2lZcFFUWkpE?=
 =?utf-8?B?WmhnSUpRT3RjQU5PU3p1bmkwTG93ZXpLaHA3cnk2T21hcmhnY2NNMXpCejlB?=
 =?utf-8?Q?FTqsyIvOkEfGJNjyEVYTW6a7g3cb8QMDg1lToRJMlUdVob?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?a1dTMWtrNndqUVZ5RTdqZGd6U2htMTl5dzdPb3k1dDJmN1RvTTI4bjdFV3VS?=
 =?utf-8?B?NXIxbmpPcVNRcGUwSHd0UXdKcHRWRW4wOTN4czcvT0g1ZjlZYkc3eE92dDVR?=
 =?utf-8?B?V2FMZVA3RDNwS1FseDArbjlOR1VCbXA3TFFwZ21VMERvVzFFdVBDSXJBcVRR?=
 =?utf-8?B?VUVkTGhaMEcxM3c5SXlsL3VPbE1PQXZxQUVQY3d2RVN0TkVRWWl0MXZNb0dH?=
 =?utf-8?B?VmVrWGplajE3RUczN2x0Q0h3bnoyeDUwMVJkWE5tVWlaT1M2cEJFa1dyYVFo?=
 =?utf-8?B?RXl5UHlOcm9zdnltQVdOQzB6YlpTcDhVVGhiUUNuc0VjeVdieS9veTRLQmVx?=
 =?utf-8?B?VytCL1ZNWnlhbjBvKzRrN3FLM2JoNEpsSFdpNHByYmRQNVBjM2I4eU1DVzZk?=
 =?utf-8?B?SmwvZmRCcW0xN0J4VXBwYkxHWWpHbVhHTWZJNTNuK3BOaVFkeWVSb3k2UGt6?=
 =?utf-8?B?NTVGanFqWEVWNVk3UkhvSTZCSk9vYUZuelZ5YWh6VVRVc1k1ZzBISU9ZZ0VC?=
 =?utf-8?B?dU5uVUdsU1JrR2pmTDhwclU5a0hYU0hZRG9BajZVWXBxeEZ1Y1dOMytwWkpy?=
 =?utf-8?B?Szg5SlNGVjlSNUlzV3JCNHdlblhjdElnY2ZXalZRUndqeDh0cFJsMjRWNTZV?=
 =?utf-8?B?Y09JbndrMmJvTVpBQWpKa2xyOFRldkVmRXloaGpBWDVTUDhFQ3ZtT2xHMkhY?=
 =?utf-8?B?Y3pmRkk4UkFsNUV5Rmc0R3d4MzBORG90YmtTU1VCUnZPUGkyaFQ5SHdCb2tY?=
 =?utf-8?B?ZWUrTTFuYStnN0o0ZFprYzh0S2plZDgvbGZBUlpKMnM1dGFyWUFXU3RpZkNt?=
 =?utf-8?B?S0RWdmpYeTIrTmhpZUlTbk4vWXdkbS9nTklZYzgxU05naHUvZTNPQzBncmlO?=
 =?utf-8?B?S1M1bDdVdm9TNXJMb2pmRDJYVlVDeWg2RzVNU2dqbVBTenc4OVRSMUVoSng3?=
 =?utf-8?B?M2srODBPKzlXaVcraVFDUnpiYXYxRVJyQVBITU14NlF6eE42N1czNHR2OTFF?=
 =?utf-8?B?czI5bXBFWXFHbUxSem1uZ1dHSXNLZ21QRHMvdnZ1ZFNsdGorOUE2YTRINndh?=
 =?utf-8?B?azg5N2dmMGVrdHdkYllwc2NNNjVuYXAwVVBCUGVHQzdNazdQMGFjOHdEU0Fo?=
 =?utf-8?B?VW1vMUtTcG0wYVdMVEhybG1EQnJTT29heUY1K0dybkM4VXlRM1FRTnVVMVll?=
 =?utf-8?B?RlJIVDlnWUw1NFlaYWwyVkFuU1NNU2UwTXFYcUxVL1p1WGlHb3p6UHVPR05N?=
 =?utf-8?B?aXF2eGRweitYdDV0dU5zK2ZuV0pXeDNFdFFyWXdpVkl4a25iaDJjekhNNHJJ?=
 =?utf-8?B?QkxCMHNBZWd0c3QyR2RKcHVoSGdxVzFtd0toTFc0OWFaUFZVNXNGTWhkOWdu?=
 =?utf-8?B?R2N6ekdmc2VtMzltTkUwUDN4MzFWcGI0STl2R1AxUWwvbytzZ2E1QnV6bzZY?=
 =?utf-8?B?dnRYTzJBTmJjQmVQcUI5WlJTM0pXbGN2aTU5R1hjeTc5bTd6bkJZMTdoMFdO?=
 =?utf-8?B?ZmJ0aG4yZW51MmxNRzhGa3Yyb3MzRERQTnMxdnVMa3Q3UFJYSXlXZ21PRjlm?=
 =?utf-8?B?R2ZKNjB6SFYxb0hLamxNVzlKY0xpeDVZNUp0WlMxNWtnS1QyOG5hU09qenBa?=
 =?utf-8?B?UEQ5OGRIYXFaenM5TDZUMC93T1RKUis3UW96ck9vTE4wQjdJYi9tckVCdWpq?=
 =?utf-8?B?dllnbEhnZFlBeWdpZ3hlTGtGOEwxRmdPUDBZWWx5SlhNTEdOUE5ia1QvQ08x?=
 =?utf-8?B?TmpTd3hHc2ZkYktqUFdsNm5LeloxR3lITFJBSlJvZDBGMWhPZEVPM3dXeEpt?=
 =?utf-8?B?S2VMSnhhdktpY3hxMCtDcFFaZEhmYUkySlhJRXR5ZGc3N3FyQkxOOU1YM283?=
 =?utf-8?Q?FTxSR+HmXZxBj?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <434C489593F5D543A14D426A8F016BC9@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: b6f06d92-d12c-4251-29b8-08df61f74c69
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 19:51:27.6240
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P194MB1252

SGkgTWFydGluLA0KDQpQbGVhc2UgZHJvcCB0aGlzIHBhdGNoLiBUb23DoXMgUGVyZXN0cmVsbydz
IHNlcmllcyBmaXhlcyB0aGUgc2FtZSBwcm9ibGVtDQphbmQgbW9yZSBvZiBpdDoNCg0KaHR0cHM6
Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTIwOTAyNTU0Mi44OTc3My0xLXRvbWFzQHNvbHZlaW50
ZWxsaWdlbmNlLmNvbQ0KDQpJdCB3YXMgcG9zdGVkIHR3byB3ZWVrcyBiZWZvcmUgdGhpcyB2NCwg
YW5kIEkgc2hvdWxkIGhhdmUgcG9pbnRlZCB0byBpdA0KaW5zdGVhZCBvZiBzZW5kaW5nIGFub3Ro
ZXIgdmVyc2lvbi4NCg0KU2FzaGlrbydzIHJldmlldyBvZiB2NCBpcyBhbHNvIHJpZ2h0LiBUd28g
cGlwZWxpbmVkIGNvbnRpbnVhdGlvbnMgd2l0aCBhDQpDbWRTTiBhYm92ZSBNYXhDbWRTTiBzdGls
bCBmcmVlIHRoZSBjb21tYW5kIHR3aWNlIHdpdGggdjQgYXBwbGllZC4gSQ0KcmVwcm9kdWNlZCB0
aGF0IHdpdGggS0FTQU4gb24gMzAgb2YgMzAgY29ubmVjdGlvbnMuIEl0IGhhcHBlbnMgd2l0aG91
dCB2NA0KdG9vLCBhbmQgVG9tw6FzJ3MgcGF0Y2ggMSBkZXNjcmliZXMgaXQuIFdpdGggdGhhdCBz
ZXJpZXMgYXBwbGllZCBJIG5vIGxvbmdlcg0Kc2VlIGl0LiBJIHdpbGwgc2VuZCBteSB0ZXN0IHJl
c3VsdHMgaW4gdGhhdCB0aHJlYWQuDQoNClRoaXMgbWFpbCBhbmQgdGhlIHRlc3RzIHdlcmUgcHJl
cGFyZWQgd2l0aCBBSSBhc3Npc3RhbmNlIChDbGF1ZGUpLg0KDQpKYW1lcw0K
