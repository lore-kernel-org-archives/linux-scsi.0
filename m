Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798141891;
	b=qV2iqiRiIl94qeeNfxFKpb2YlUEF40I8sILYpZi0m8fAGPEFjiJv/Yfe1pTvFHVVVlGs
	 qW1vxzqACVlmcPTWOXv4fi6upMGSpljFn1yw391cZgfO16KXRNb5V83PYsJ4erLsvyHGB
	 I9S3apSTgr4q5oQCe3FWlpe33y+LjAYw5kbZxMlKP95hDqzerbWUy76HtX1M3cTCW9U1h
	 alJjRfpw4kfw/8RjvAmvXdialja7LW1fe6Oi6EHX/nWYD95SxfsFmHcCf5BE4Z75Cyyu3
	 DuYKPygiwGP79Uz2paDAn+PughLxMReuSRlTWu4rJ9GO639cnrJR5ikWHnB222jKRvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141891;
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
	bh=DbWKWQw1s9KCska3FY+nzoACiWYNqQkt0hxcdacXvNg=;
	b=oKrsVmAugLUYf859ntyhEz3iOt0oteGMhcsddpg3QGHjGBvUfqQX2U/EwjGUV3AvFkai
	 HU2HjLpjveGPT2lpmip5+h4Z5zcEND//jkkWxzUxyAE16w6KGjCSssbKODhiCWq9kHbB9
	 bIynE2oAA9EE3xw/uKuXcDx+o+NrK3RgdNDAoZUWH4nNj9cCimjBhlbq17AABC7rc2DBz
	 3C6fBJA9KYKoMgYLPqy5xC4knKapPQffC2muVSDBgfaoTxcY+3ps5YYAeTWnfM9ODaTcs
	 vHqvqCG4CQM3/JjHK2VEgl9cABdlThw6623JmseNS638XJ4hS8gc7mJ8464GHy7rNAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="hpZkvuQ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.26
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011026.outbound.protection.outlook.com [52.103.33.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC08E606A324;
	Thu, 24 Dec 2026 19:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC08E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=hpZkvuQ/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RyjQc45iYP3mXNdAFVPYHVZtTm2RfszCQeZS5w4qKhe4ru5nk1eqQhs+dawbAhUBZD6pTUt1EK5kEIg4ezhqQ4eMsSx32PAw64jkQOunn7uIeaDBSF4YjOZeU1VJJvgeYaRKrD+5LsfpZWSvARrTxscKT3utmcR4DxLM+S7UiY1XZo3hm+TI+HTdjN1nbxc6Kx+mPcv8JwNSU9grqtr6W2ey2yXx2i8P4JJRfl+phhA6jZrBoTwV99N2juuvsF/CqjDJ6H4Ck/wVsRfZ5/hVyhfq622PoXwRynmE03tvTvD5fJInCKcimzqkAYE0TwMsL+B9K2dOAwRFVwCA5/ckag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DbWKWQw1s9KCska3FY+nzoACiWYNqQkt0hxcdacXvNg=;
 b=vN6Vpo7n/nwt3yHehQo3inpll6r8D8hyFs7vVVQm0DA1Eridl952uNpjyl0A03mP2kUFUwCTlLL/BbxG52/tW5SZOZlpmRWa4qiDppegsOsjElIdZEFsf2EuQMhOzKcWq584icR1JkLMwzxVgX9LtPehljLhoxD8b75G8rmdkDQYiHA/slu42ya1JIQcjXu+ymrnXQ3n5tHAkGwxF0y2ZW7VwlNUyyzMTzvPJg3y7Ah/xKGcqXZn2nouYa4q5Amd0KahAkzpeTpZvzNZqH1Z8WrEHaNYZxjhASAxC8agCC7ZMXdE7tp7holNIWJ1yDr0yv0Wgpip9Lg1vPBVXUSThQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DbWKWQw1s9KCska3FY+nzoACiWYNqQkt0hxcdacXvNg=;
 b=hpZkvuQ/jhcpZrXS6T8S0SUFc2Aov8hg6w1SyYsvHnbz3v7alpgqXIJnT9YGje8jKgKf1M3KdZbm7V4vNbg07iQmGGifW77ZftaMLy8RiY+YMNKPTvjCniodhulJBUqt8tn4rTmHWNzlZmHO0iGUwr6l0w4UvuMaRr11j/TCRq31lw7YjEwKxXNalKlVjWiWq1/M/cr/VXqpuNz2ARJVmXAMk4ZjUKcwb+tNG+N1HrRs0fZqRkL7PY0cv92j04bb+7+0lPYsgdt8XAbZoO8VSjZgZIBsf4SHNwNYZ4A8ek2XwWKQP/5N0h2s6aT8th2i9dus5l6YIM5iSTErP/u7YA==
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM (2603:10a6:501:98::24)
 by PAWP194MB2031.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 19:51:28 +0000
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9]) by MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 19:51:28 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "tomas@solveintelligence.com" <tomas@solveintelligence.com>
CC: "Martin K. Petersen" <mkp@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	"linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	"target-devel@vger.kernel.org" <target-devel@vger.kernel.org>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>
Subject: Re: [PATCH v2 0/3] scsi: target: iscsi: fix Text continuation
 handling
Thread-Topic: [PATCH v2 0/3] scsi: target: iscsi: fix Text continuation
 handling
Thread-Index: AQHdk+AqaDe36nbTb0C4HY4bfYO4wg==
Date: Thu, 24 Dec 2026 19:51:28 +0000
Message-ID:
 <MRWP194MB29573B2A9413012B90D3456AA726A@MRWP194MB2957.EURP194.PROD.OUTLOOK.COM>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
In-Reply-To: <20261209025542.89773-1-tomas@solveintelligence.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: MRWP194MB2957:EE_|PAWP194MB2031:EE_
x-ms-publictraffictype: Email
client-request-id: 165e89a9-fc30-4318-8817-63b18e2f9b1f
request-id: 7d9acf76-87ec-4009-fa8b-08df61f74ceb
x-ms-office365-filtering-correlation-id: 7d9acf76-87ec-4009-fa8b-08df61f74ceb
x-microsoft-antispam:
 BCL:0;ARA:14566002|2604032031799003|8062599012|19110799012|38102599003|31061999003|8022599003|8060799015|25010399006|24021099003|37011999003|25031999004|24121999003|22091999003|15080799012|55001999006|261223233016899003|12121999013|12091999003|3071699003|3412199025|440099028|102099032;
x-microsoft-antispam-message-info:
 =?utf-8?B?TEZYUnZuMmJnZ1JDbVl5TGl6Nll5NXliSXNiWkpCZVFDc2gwTjk0V2E2ZWc2?=
 =?utf-8?B?aitDeTdIZlFuRkpEZkYvaGl3MzFWcUtFTmwrYytRbWJoNEE1ZS9iNWh0VDVm?=
 =?utf-8?B?VjFJRytJdnpCR09HalZoSVowbWxJbjd1VG1JL1B6V1JCQ3A4c3dJb3FYNVh0?=
 =?utf-8?B?WVVQbStyUHQxUzRCRDE1SFZvZ2tkVE82SXZ1Y1hBSEFoTnBwV3V3U256R0cz?=
 =?utf-8?B?TGpJdGl1N1BFRkZaNGl6Q05UNllvWkFaeE1aQmh2bXF2aVlESmRPUmc2Qkps?=
 =?utf-8?B?WDlmQVRIbWVaS0R4aUxURm1Gd0dPQ2Q2azVUMFUyRmhmOUxKcGg3Y0hZU05Q?=
 =?utf-8?B?L1dDcStpbFpKekVlTEM0K25NY0VUOGhSVFdqRTVkRXpQN3hhOUVpOUFwSDRp?=
 =?utf-8?B?Yjd3eGNaSVh2U3FkUkVFcmFTTmw1OTdYc0QvQks5S1RNQk1LQ3ZLczl4Y3NO?=
 =?utf-8?B?MTkvLzlnNGRXQ3JSVEZ1Mk9Qc2ZNTDJpbVJydjkxZm9UMlNjT1MxaXlqSlJP?=
 =?utf-8?B?Y2VLMEZDS3lZSG4yN1B4c3p4ZU8zVnAwaUM2ZUhoYzJtejNlUk4wejlZNUp5?=
 =?utf-8?B?WllWQ2d2Y2Y2SXA4MGdtY2hnenMzVk9QUVEyUDFIUC9MRk42Nmc0Q2JEclpD?=
 =?utf-8?B?eXRkOWRQNVk1K09XVEh1Vkg5bHNoM0NVc0VUdjFJQzMwMHpPK0o5YXBoYnEv?=
 =?utf-8?B?cXRRSXpOdmN1OCtCemttemFWMFN4dEVXN0FJRENFbGFYWTUxa2hXb3VaWXVz?=
 =?utf-8?B?MHFOWi80ZURaRk9PY3ovcUsvRlNJRjFPMk9mUXVwT0tTcGNOQm54dnhUOU81?=
 =?utf-8?B?dEFITXJRbXAzSnp0T1JVaC9idnF6UE9HSzdQeWFJVVQ1b01xVUhVSjd6dXoy?=
 =?utf-8?B?b2FxclY4NGthRGFCNEVyeWZ0dUlEMmlkOVY0K0Ezc29RdHZNOEdnMmdDY1N2?=
 =?utf-8?B?UmF0N2tmdVdQai9oT2cxTi9mNzBpRW92K1hraG4wOHc4Y0xWVFJ2TVR2M092?=
 =?utf-8?B?c0lIWHA4aDkwZWFWWWtBckJpY3dOcVJXYkRIcWJCT083RDB4ZTJsVHErQmFC?=
 =?utf-8?B?SnBhNUF6Y29RZE5BbTFtV0pQR0pXVHBmVU1ocVlpN0tua2N3UDdmRTFkU1VM?=
 =?utf-8?B?YnQvbkNxcSt2eVNhMnhnZy8zTlpBdEEvL00xY3Nvc2VlbGRkVFNtYzVBRkYz?=
 =?utf-8?B?ei9Dd1l0eUE3VWwzZVZBVVc3TVdxQ1ArcXc2Mmw0YjhLLytIYitrZW5iUUVa?=
 =?utf-8?B?a3hqVys4SjlwbGM0RkpIQUlxdXNTNlAwQmM4SnRHbC9PckRpR3lndEdPK2hx?=
 =?utf-8?B?V0Z5b0hNdzdESlFxMWVkYWV3NFdwdXZDUmtXdnY3M015aUVmV3lWQXU3VzlR?=
 =?utf-8?B?TzlXT05vdTFMc3NXbmhNN216MTd5M290cVU1MXhxSHJBRDJ2VlBFUExSVldj?=
 =?utf-8?B?WHFKWXpPWXV1Q2RJSStTb1lLL1FzTlY4WmhxTElXRW9CbC90ME9mTkN5bGVB?=
 =?utf-8?B?MzI0Q1V0anlZeStwMkdTYkpwbnc5TVBsM0hiWG54L2d2ZnErWWY5QXBWb0E4?=
 =?utf-8?B?czlJUEFseXdLU0EyRmt1aGsxTm53MWZhUDBiL2Nibmc2WnJkTWwzckduaXlk?=
 =?utf-8?Q?bHxtMkKK7gWwZ/f2EASIYeey+kXUB8oNsUf7ySvXasio=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UGpHbHQ1Q3ZYYmdyWUhVMzJ0dWF1eTdaVlNHdmhWR011RG43N0dRTXJ4WTZt?=
 =?utf-8?B?TFYvd0tSQzZxL1p6TmE3cDJ2TzlmaFhyQVNMNHI5UnliRjJuNGhza0lNTEZP?=
 =?utf-8?B?NGNwcW8weGx6bGlsbDRhQU0wNXQ3VE5DbzIvRjU2dXp6TGNGSW5MZHZKdSt1?=
 =?utf-8?B?cngySzFmQ25Yd3M4U1RJZWlJaC82N0NNd0xrU3lzNHBHVDlBZU9zTnlOb0Q3?=
 =?utf-8?B?WVEreWoyRjZsbWk5dWhBL2ZMOWowdWhQcnpiYUVVd24xQ1pxRkV6RGhtZ2VH?=
 =?utf-8?B?YVhHRGltQWFKN09DL1E1SFVaOGl2RHZySVVoY2FWSThpZDhVaFFOTmNkMFhW?=
 =?utf-8?B?VThmUjFHblg3bU9EUkxxQWJBc3llOXFid3Y0UnoxMDRDVFRVRzA1NkQ4Qitu?=
 =?utf-8?B?UmozSkNraE1lUW83c0hoQS8xSVUxQzdmT3htbzl1OW5TKzlPV2krZ1RITkdK?=
 =?utf-8?B?ZEI3QWw5ZVYzcXg3RUE2NXRzdk1MRmNOMlRvcnNxSzdYU09VdGcyQzFtNDhU?=
 =?utf-8?B?K0ZqbTgrUFZPSzJtdzNjTUtSNStIOGU2WnhFaURxalVha0VPdVd4WDVkMWVN?=
 =?utf-8?B?N0tDT2xlRStRWmVVaUZQbXFsMTZYeUFaM3VaajRVUFdYamZoSklPeHNwSjUz?=
 =?utf-8?B?QUJMTGp6Q2x0VlZ2Nkh1SVlPc2xIUXM0L09aM0ZaalZPWkx6dXphcUxFVEpF?=
 =?utf-8?B?THczVkVtSlEwbkx3Q1ZTNllCRk0vc3puTVhSdG8wR25oc05hZ2xDQ0VzR1R1?=
 =?utf-8?B?d2NwS2hZYkREdS9VcjVncWcyMDhCWFpXbVJOL1BIQzFZcHoyNnJVdzk4dWFS?=
 =?utf-8?B?TEJPaldFRUd2NFdrcFQ1RUlKZkN1cys2clhkdFlKWGdNRnJ1UHYyendhWkdM?=
 =?utf-8?B?MFZZek1iL2IyNUsvMjdwMU9EMmdXREUveGs3VSthOFZSbEJWTDltZ2h0Z0p0?=
 =?utf-8?B?TFVIM3pyVGQ0MzJ6SytRdzRQa1RQdUtCNVlHb2NCb29XYjRsMnFZbm14dE10?=
 =?utf-8?B?OCtBMHRlY0xkOGlTVjJjZDRtc0oxRmNCSjRGL3RCUkVZYWtmM09zaWxRNkZ6?=
 =?utf-8?B?VUtlKzNXOGxpdEFWQVNwa0VNZ2c1dUdNbDNrWjV4SXhkanduZmV0dVR1eVBF?=
 =?utf-8?B?RXU3eURNWDVyanFnYmd1YzMzaXltNnUxSGhRdmQxNnhLTnRsQkJjLytxdm83?=
 =?utf-8?B?OU82aFZoNS94MWlwMDB4OGFPaUJvYmFrODQ2NmE1OHlPWHEycW9nbTREOE42?=
 =?utf-8?B?VWZHOU5hQkRxdVV2WXRZZDNJT2N3dzJVYkkvblhRY0lzLytCemN0K0M5bmMx?=
 =?utf-8?B?dVBCSlVFWVo4SnR6SE9iR3VDc1BFTEVyVFZjWmx2TTFoZGl0dDZmL21DUGhD?=
 =?utf-8?B?MkxOcGpDMWxzTUFpUXVybGlMMWU0aEJsQWIxbTFCekx4MThaZHQ2WCsyT0RF?=
 =?utf-8?B?TmVzcEpQTVMyajBSSklnWjVVRjFBUmg5c2c2d0l1anlDL0E4ZzlBL285Y0Nz?=
 =?utf-8?B?MW9Ybjc4elM5RkdrN1ptVmZGZVByS0d0bG5CU2NqdnVlbVBuS1FlV1VoNXBh?=
 =?utf-8?B?K2RKa20raGxFdkVVSTF4OGQvS25GaExzdGN1blJwN3MwYWFaOXc3cFVZSExI?=
 =?utf-8?B?Szdvek1PZ2lsV2tKN3FVOS9FU042aTFBdUtyQUZlV09VNzU0aS93M0tyVVRX?=
 =?utf-8?B?ZGJaRWNmVjViT2hrV0pLd1N1OHFaVTY0a0xZc0xIWGR6R0hzQThGNnYwSzRr?=
 =?utf-8?B?QkwyTEVxVWlEa25YNEo0MmlQSThPR1FNRitTRnc3Q1Q0Wlo4SVhPV1ppcklQ?=
 =?utf-8?B?bEVnZFJvSmNmTE4wWHFNbkh0WHBYejlWVnVkYkFoZzFSOWh6ME1TRjdCV0ZY?=
 =?utf-8?Q?ygrceHorY/5xo?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7DB3BB4151AC1043BAD98D82E073D976@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d9acf76-87ec-4009-fa8b-08df61f74ceb
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 19:51:28.5171
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWP194MB2031

SGkgVG9tw6FzLA0KDQpUaGFua3MgZm9yIHRoaXMgc2VyaWVzLCBhbmQgZm9yIHRoZSBjcmVkaXQg
aW4gcGF0Y2ggMS4gSSBoYXZlIGFza2VkIE1hcnRpbg0KdG8gZHJvcCBteSB2NCBpbiBmYXZvdXIg
b2YgaXQuDQoNCkkgdGVzdGVkIHYyIG92ZXIgVENQIG9uIG1haW5saW5lIDgyYjJhMmVlYmMgKHg4
Nl82NCwgS0FTQU4gYW5kIGttZW1sZWFrLCBpbg0KYSBWTSkgd2l0aCBhIHJhdyBjbGllbnQgb24g
YSBkaXNjb3Zlcnkgc2Vzc2lvbiBhbmQNCk1heFJlY3ZEYXRhU2VnbWVudExlbmd0aD01MTI6DQoN
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdW5wYXRjaGVkICAg
ICAgICB3aXRoIHYyDQogIHR3byBjb250aW51YXRpb25zIGFib3ZlIE1heENtZFNOICAgICAgICAg
IGRvdWJsZSBmcmVlICAgICAgbm8gcmVwb3J0DQogICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIGluIDMwIG9mIDMwICAgICAgaW4gMzANCiAgU2VuZFRhcmdldHM9PG5h
bWU+LCAyNCBwb3J0YWxzICAgICAgICAgICAgTlVMTCBkZXJlZiBpbiAgICAxMCBvZiAxMA0KICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB0aGUgVFggdGhyZWFkICAg
IGNvbXBsZXRlDQogIFNlbmRUYXJnZXRzPUFsbCwgc3BsaXQgaW4gOCBwYXJ0cyAgICAgICAgIGNv
bXBsZXRlcywgICAgICAgNjAgb2YgNjANCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgYnVmZmVycyBsZWFrZWQgICBjb21wbGV0ZSwgbm8gbGVhaw0KICB0aGUgc2Ft
ZSwgd2l0aCB0ZXN0LW9ubHkgZGVsYXlzICAgICAgICAgICBjb25uZWN0aW9uICAgICAgIDIwIG9m
IDIwDQogIChzZWUgYmVsb3cpICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNsb3NlZCwg
MjAgb2YgMjAgY29tcGxldGUNCg0KVGhlIGRlbGF5cyB3ZXJlIDQwIG1zIGFmdGVyIGlzY3NpdF9z
ZXR1cF90ZXh0X2NtZCgpIGZvciBhIGNvbnRpbnVhdGlvbiBhbmQNCjIwIG1zIGFmdGVyIHNlbmRp
bmcgYSBwYXJ0LiBUaGF0IGxldHMgdGhlIFRYIHRocmVhZCBzZXQgSVNUQVRFX1NFTlRfU1RBVFVT
DQpiZWZvcmUgdGhlIFJYIHRocmVhZCBoYW5kbGVzIHRoZSBFeHBTdGF0U04gb2YgdGhlIHNhbWUg
Y29udGludWF0aW9uLiBUaGUNCmNsaWVudCBpbiB0aGF0IHRlc3QgZm9sbG93cyB0aGUgcHJvdG9j
b2wuDQoNCkkgYWxzbyByYW4gb3Blbi1pc2NzaSBkaXNjb3Zlcnkgb3ZlciBpU0VSIChyZG1hX3J4
ZSwgaW5pdGlhdG9yIGFuZCB0YXJnZXQgaW4NCm9uZSBWTSwgMjQgdGFyZ2V0cywgNDAgcm91bmRz
LCA2IHMgbGltaXQpLiBUaGUgZnVsbCBsaXN0IGNhbWUgYmFjayBpbiAzNSBvZg0KNDAgcm91bmRz
IHVucGF0Y2hlZCBhbmQgaW4gMzIgb2YgNDAgd2l0aCB2Mi4gVGhlIG90aGVyIHJvdW5kcyB0aW1l
ZCBvdXQuIFNvDQp0aGUgdGltZW91dHMgeW91IHNhdyBhbHNvIGhhcHBlbiB3aXRob3V0IHlvdXIg
c2VyaWVzLCBhbmQgdGhpcyBzYW1wbGUgaXMgdG9vDQpzbWFsbCB0byBzaG93IGEgZGlmZmVyZW5j
ZS4ga21lbWxlYWsgcmVwb3J0ZWQgMTQyIGxlYWtlZCBidWZmZXJzIHVucGF0Y2hlZA0KYW5kIG5v
bmUgd2l0aCB2Mi4NCg0KSSBkaWQgbm90IHRlc3QgY3hnYml0LCBhbmQgSSBkaWQgbm90IHRyeSB0
byBoaXQgdGhlIElDRl9URVhUX0NPTlRfUkVBRFkNCndpbmRvdyB0aGF0IFNhc2hpa28gZGVzY3Jp
YmVzIGZvciBwYXRjaCAxLiBEbyB5b3UgcGxhbiBhIHYzIGZvciB0aGF0IGFuZCBmb3INCnRoZSBt
aXNzaW5nIGFjcXVpcmUgaW4gaXNlcnRfd2FpdF90ZXh0X3BhcnQoKT8NCg0KT25lIGlkZWEsIGlu
IGNhc2UgaXQgaGVscHM6IGJvdGggcG9pbnRzIGNvbWUgZnJvbSByZXVzaW5nIHRoZSBjb21tYW5k
IHdoaWxlDQp0aGUgcHJldmlvdXMgcGFydCBtYXkgc3RpbGwgYmUgaW4gZmxpZ2h0LiBBIG5ldyBj
b21tYW5kIGNvdWxkIGJlIGFsbG9jYXRlZA0KZm9yIGV2ZXJ5IGNvbnRpbnVhdGlvbiBpbnN0ZWFk
LCB3aXRoIG9ubHkgdGhlIHJlc3VtZSBwb3NpdGlvbiAoSVRULCBUVFQsDQpvZmZzZXQgYW5kIHRo
ZSBTZW5kVGFyZ2V0cyB0ZXh0KSBrZXB0IGluIHN0cnVjdCBpc2NzaXRfY29ubiBhbmQgdXNhYmxl
DQpvbmNlLiBUaGVuIHRoZSBjbGFpbSBmbGFncyBhbmQgdGhlIHdhaXRzIGluIGlzZXJ0IGFyZSBu
b3QgbmVlZGVkLCBhbmQgZWFjaA0KcGFydCdzIGJ1ZmZlciBpcyBmcmVlZCB3aXRoIGl0cyBvd24g
Y29tbWFuZC4gSSBoYXZlIGEgdGVzdCBwYXRjaCB0aGF0IGRvZXMNCnRoaXMuIEl0IHBhc3NlcyB0
aGUgc2FtZSB0ZXN0cywgYW5kIGlTRVIgZ2F2ZSAzNSBvZiA0MC4gSSBjYW4gc2VuZCBpdCB0byB5
b3UNCmlmIHlvdSB3YW50IHRvIHVzZSBhbnkgb2YgaXQuIEkgZG8gbm90IHBsYW4gdG8gcG9zdCBh
IGNvbXBldGluZyBzZXJpZXMuDQoNClRoaXMgbWFpbCwgdGhlIHRlc3RzIGFuZCB0aGUgdGVzdCBw
YXRjaCB3ZXJlIHByZXBhcmVkIHdpdGggQUkgYXNzaXN0YW5jZQ0KKENsYXVkZSkuDQoNCkphbWVz
DQo=
