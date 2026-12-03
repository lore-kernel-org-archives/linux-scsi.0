Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335435;
	b=wMUkDtm5fX4/T2lZ1HcVuDAdA1J0zTc9zi0Ooh8ZK1CSeVu9Eubt73YeZG+xE2yhs0kJ
	 v7FpAAOdcsg7/H05Uh3SjlvZUxsCP9klKVIBveyQkzIH/6dz5pBQrbCTKar6YkpJUU9+0
	 WNtTN5mbPzNKc0GBcUdWRil2BxDtqcCwJXmqaOsYrNh+Je+9C1FXM8KlUFa6oekRt+0n0
	 VxxRpskBxILQVnhmOpcSlMb6YnRQPl4hxc/x0LrAtlbNiSBRiCdCyQSzodbXt7s50vE9z
	 dIdVNnEtOkYcdp/clow7pUsndwhT9HS3lFMD7aVOfn1WE3MrJAnhzxQtmF9WARPLvvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335435;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=1WQpq+lAxKAdPBcKFtbFaW7Fpf6pc71HTtjpIXprb2g=;
	b=CQ1kERVw8gNHhs5e7f7v6RILE1iC11eRIMe7kPwoHidXR+ruv56sMabBJQ4GBAsM6Y+A
	 WNLEIXGUNPg2H4rCXebSViHMl5VN5a22T9rrTGNutOPheNCNGtnhkW/1bZVXyKLYUyQ+H
	 TppzqS77YzmuSY/OB8KcYr3RxlJs6tVN2vrO0lAYIDvti9llCbgWovQhBflUgXTXyOpSX
	 aDWtQCw+MncoW6N57ktkEBcsJqtn6L3P00Zt/vl6T53Pyi/kmkFvUn01zPU+XcqVxwptf
	 vMLcbbJFvCCogAVfxRM2jz8ZbaR49cBY4hQyn576GGqHgDNZ7pPhexyYUUlu3fk+Ccg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Cs66Jml9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.91
Received: from alln-iport-4.cisco.com (alln-iport-4.cisco.com [173.37.142.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD60606A334;
	Thu,  3 Dec 2026 22:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Cs66Jml9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2526; q=dns/txt;
  s=iport01; t=1796335434; x=1797545034;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=1WQpq+lAxKAdPBcKFtbFaW7Fpf6pc71HTtjpIXprb2g=;
  b=Cs66Jml9MAv/t0FEBUBIkvkuflLMWRl68K5hNkygOr1tQLXDCNrfnNFo
   rRwXk+P11Vw2OQ/Ai+kr+Wm07pxq5XbeH9bwJnZydEJc08u2ET/80RsHq
   FHr+cA/kosZX092B2/1Ep7SfcJN+LVNYg24zdBxZT7arORoEIARpn1lOu
   Ts1VuUgUUwbDHU/FwhOTe/Nd0NF8xnUNe81ghjcgyfKlva7baiao2LGxV
   lk3MND3sURAyi1UMhYoRB3azvb7QRKGQ4g43fhzZ/bCbzyTj0E4st36iT
   yGXNJeIP35ymIzXoTLs+4uPtZT7rsCj5VuTcpnKW7OloBBayLEXMZwGhW
   w==;
X-CSE-ConnectionGUID: HQY7Xzd1SdOzorhqLsClwQ==
X-CSE-MsgGUID: mp9Gm9S3TcK5U0jHKmuywQ==
X-IPAS-Result: =?us-ascii?q?A0BtAgD75RFr/5MQJK1aHgEBCxIMZYEgC4FuUxZzgRMSS?=
 =?us-ascii?q?YglA4UriHoDi2aSRIF+DwEBAQ9RBAEBhQUCjiQCJjQJDgECBAMCAwEBAQEBA?=
 =?us-ascii?q?QEBAQEBAQoBAQUBAQECAQcFgQ4ThlyQEgEBAQEDEhVSEAIBCA4DBAEBLyARH?=
 =?us-ascii?q?QgCBAENBQgahRsDNwMBAq03cwKKHXiBATOBAd1KDYJaAQsUAYE4hUKDAB8BA?=
 =?us-ascii?q?YQ/gSQZhH4nG4FJRIEVQoI5MT6CH4FrOQKEFIIwBIMujmUBAYFIiUxSeHgsA?=
 =?us-ascii?q?VUTFwsHBYElQwOBBiMPPAUtHYEjEikXER5YGwYFEiAqQENbgRKBA1uBKyZdA?=
 =?us-ascii?q?QIfRC0VgXYCglGBI10CAUZBDgdFUwkWDz4FEkckIggSCQETGiwKgRo1PAkmP?=
 =?us-ascii?q?xUMWwwLGgUaRwgCCwIMcigREBMdHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELG?=
 =?us-ascii?q?gUHM209NxUZAwSBNQWUbIMfFkMiE4JFYaQ7oQxxCoQim2SGMheqc5kII5Fzl?=
 =?us-ascii?q?wgCBAIEBQIRAQEGgWg8gVlwFYMiUxkPji4W0Vd6PQIHAgcOAwuRaIIAAQE?=
IronPort-PHdr: A9a23:F4KxoBSk4hRjTTwRlijtebNQatpso47LVj580XJvo7tKdqLm+IztI
 wmEo/5sl1TOG47c7qEMh+nXtvX4UHcbqdaasX8EeYBRTRJNl8gMngIhDcLEQU32JfLndWo7S
 exJVURu+DewNk09JQ==
IronPort-Data: A9a23:2St7NK/Tw3DglkX8gPChDrUD6X+TJUtcMsCJ2f8bNWPcYEJGY0x3n
 2ccWGnUa6rYZTfyftoga4219kwO6p/Wx4dqQVE6+ylEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDpPs/jrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kWBLxHyvR7WFpC0
 u4fMjAUSguog/2PlefTpulE3qzPLeHiOIcZ/3UlxjbDALN/GdbIQr7B4plT2zJYasJmRKmFI
 ZFHL2MxKk2cPHWjOX9PYH46tOGtm2L+dTxwo1OOrq1x6G/WpOB0+Om0boSJI4HTGa25mG6dv
 jPp+jXCWS0RF4GikTil0Xexl/D2yHaTtIU6UefQGuRRqFmSwHEDTR4bT122pdGnhUOkHdFSM
 UoZ/mwpt6da3EiqSMTtGgazu3+soBERQZxTHvc85QXLzbDbizt1HUANSjpHLdhjv8gsSHlzj
 hmCnsjiAnpkt7j9pW+hy4p4ZAiaYEA9BWQDfiQDCwAC5rHeTEsb0Hojkv4L/HaJs+DI
IronPort-HdrOrdr: A9a23:XbRKf6Cexpd3k37lHeiqsseALOsnbusQ8zAXPh9KOH9om52j9/
 xGws576fatskduZJhBo7y90KnpewK7yXcH2/hhAV7EZniphILIFvAs0WKM+UybJ8STzJ846U
 4kSdkANDSSNyk6sS+Z2njELz9I+rDum87Y55a6854ud3AXV0gK1XYBNu/vKDwMeOAwP+tAKH
 Pz3LshmxOQPV4sQoCQAH4DU+Lfp9vNuq7HTHc9bSIP2U2ltx/tzKT1PSS5834lPg9n8PMP4G
 LFmwv26uGZte2nyhjT7mnX755HstrswNlOCaW3+4gowzPX5TqAVcBEYfmvrTo1qOag5BIBi9
 /XuSotOMx19jf4Yny1iQGF4Xij7B8er1vZjXOIi3rqpsL0ABggDdBauI5fehzFr2I9odBH1r
 5R1W7xjesTMfqAplW42zH7bWAtqqOGmwt6rQfVtQ0GbWIqUs4XkWXYxjIPLH5PJlOh1GltKp
 gfMCiV3ockTbrdVQGbgkBfhPqxQ380AhCKBmIGusCTznxquUoR9TpE+CTa9U1wq67UjPJ/lr
 j52qgErsA9cuYGKa16H+sPWs2xFyjERg/NKnubJRD9GLgAIG+lke+83FwZ3pDjRHUz9up4pL
 3RFFdD8WIicUPnDsODmJVN7xDWWW24GTDg0NtX6ZR1sqD1AOODC1zOdHk+18+75/kPCMzSXP
 i+fJpQHv/4NGPrXYJExRf3VZVeIWQXFMcVptE4UVSTpd+jEPymisXLNPLIYLb9GzctXW3yRn
 MFQTjoPc1FqlumX3fp6SKhEk8FunaPi66YPJKqiNT7krJ9Q7GkmjJl/WiE2g==
X-Talos-CUID: =?us-ascii?q?9a23=3AcFpLG2mqpZMbkiAQRfl+Za9wUGHXOV3k/SjgMUP?=
 =?us-ascii?q?hMmpOWrqPSUa044hgjPM7zg=3D=3D?=
X-Talos-MUID: 9a23:pQ2RRglE52PHKPEnfggPdnpnLJZH5vWVU3wGssg748ukFiltKiik2WE=
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-10.cisco.com ([173.36.16.147])
  by alln-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 03 Dec 2026 22:03:47 +0000
Received: from alln-opgw-3.cisco.com (alln-opgw-3.cisco.com [173.37.147.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-10.cisco.com (Postfix) with ESMTPS id 952131800015C;
	Thu,  3 Dec 2026 22:03:47 +0000 (GMT)
X-CSE-ConnectionGUID: sEJULYWhR2OtUYLR1xrNtA==
X-CSE-MsgGUID: G9jcpYzQRt+r7UEUT2wgrw==
Authentication-Results: alln-opgw-3.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,77,1794873600"; 
   d="scan'208";a="73062618"
Received: from mail-westus2azon11012028.outbound.protection.outlook.com (HELO MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.28])
  by alln-opgw-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 03 Dec 2026 22:03:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vaBMvWNtI1vaRssRnXhEXg4Z/k/WRvsygnOI5KtoVPmlZzjAvKeH/ByMiAVlBIG/Qaq9t71A+9MJKGKkEoMN85J6DegsLORA1LE0datALVEo4IAj28VpVQ2tvIaPOqqsO5s76765E/i+JTDFjfVXFe92OTBtTM3ErNDX7dwFhTLE1nWFmAQe8cPGXrXTupDXW5wqCGA3CaFjpwLV/HkWiNPGvzPa5GTMSrqw2hJV5oqPyfJtILKw1+T5iFkWswzaGPvIRt3H1yNjiK6dcZjJQk1q3cBVIhuO3nPGC68jcR3oE0YWnvsZZjPa+dP2jBS+vT0JvwT6cF74hP/W+3WZYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1WQpq+lAxKAdPBcKFtbFaW7Fpf6pc71HTtjpIXprb2g=;
 b=cXwouOrwfstQ/uF6ljrJPrPjloQEkuSFOLjnRpC+5PSm1ae4mJCIKWnqX8rVnwwr+phxgmk7/mOQ1L9PXBDlGDRIkqOhnA3SWFjnKDZu9OESjRrGuW34p9GvQpp10JRniGEmfEWmtPuCX/WPje+NmklzRnojf+cJcH9qiQCsTLm6Ou9gX5fIQb4vDepZOuErKvBZzUU5oS+/M+CTcFAjvU2iglssCXQ/4SKVoC2lltDEaD0GJCAdDr0zkoZYRaBXdU/QO7Fp5z+hDhd+W13yKqKHZ7UV/sCiHGNoyQhQOGsQazWa4ha3CMCNFOMVKWoYs9D1Tkcx6Z5tbyFJFX5bKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from LV2PR11MB716723.namprd11.prod.outlook.com
 (2603:10b6:408:3ad::19) by SJ1PR11MB6228.namprd11.prod.outlook.com
 (2603:10b6:a03:459::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 22:03:44 +0000
Received: from LV2PR11MB716723.namprd11.prod.outlook.com
 ([fe80::3d53:51a0:aea7:61e4]) by LV2PR11MB716723.namprd11.prod.outlook.com
 ([fe80::3d53:51a0:aea7:61e4%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 22:03:44 +0000
From: "Narsimhulu Musini (nmusini)" <nmusini@cisco.com>
To: Yuho Choi <oss.patchbox@gmail.com>, "Karan Tilak Kumar (kartilak)"
	<kartilak@cisco.com>, "Sesidhar Baddela (sebaddel)" <sebaddel@cisco.com>
CC: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K.
 Petersen" <mkp@kernel.org>, "linux-scsi@vger.kernel.org"
	<linux-scsi@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] scsi: snic: Disable the devcmd2 WQ before freeing its
 results ring
Thread-Topic: [PATCH] scsi: snic: Disable the devcmd2 WQ before freeing its
 results ring
Thread-Index: AQHdfD4M+l+uA5p0gU+h3vK3mE3TGbdL60sH
Date: Thu, 3 Dec 2026 22:03:44 +0000
Message-ID:
 <LV2PR11MB716723AB425744D598732C9409AB4B2@LV2PR11MB716723.namprd11.prod.outlook.com>
References: <20261124180234.400564-2-oss.patchbox@gmail.com>
In-Reply-To: <20261124180234.400564-2-oss.patchbox@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR11MB716723:EE_|SJ1PR11MB6228:EE_
x-ms-office365-filtering-correlation-id: 9b2a72b9-5711-45dc-3ee0-08df51894c79
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|376014|10070799003|366016|38070700021|261021135927099003|10067099003|56012099006|261021121427099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
x-microsoft-antispam-message-info:
 onwCBRWjJdh7igAlSZUBuIVVT2IHku3b1GRQYweIzF0jJ9dVPOE7wBUSqmdJ1Qdzc/A6bhx9yBpKor5HBRXiHIv7e2jrOpNg11pFDK9u1QFDXfY7vdGZUuk0GShI9oAwax+m/AdknV3KKSEcJeF/yoUlky7EyAE1NG3TqqtM+K/Aji7Kuk4Y6SngMDCEvXY/SM8rusVQszJyR7N32eTFPtUHsGKVhG1DSmbHO1I49Djt8FcThvkhNLBi4bwPo97taaY5aR530RFarwTL/KzrAR+gBlWsX5xF8oxrp8HSoOmEPiQXeCl6YqzGuCuuNAab2k8dedJY8PNR3VcYenv7nXs42y+O/NUebfmRMZBZH34LJ1EUaa3mWr7dPqvbyel+zabg3J4tSlTtoPiIn8wiwZM+wMp2regP6JGNro2X7eUkePMz6VFHd1UIOvVxT4pmnUw3BIe5h64Y9egPbHf6kuL8HAMxRV32/cXCmTxokF4nc0aEhPCkVZl8gUQoN+3D4nYbXwL/NH+GSJgWPzHQl4XizTwVTJbvJiGS4xOw4jBVVhj9eI+wCA9V1ZaYoz3yX8vZdGfYgjJumwWEan7qOj/ttjrNJskEczA1w8XRbKMfI5Mr6xdt+fCBz7GkdSd/5ysqc7i7HtJt/kjMzDv/3YZElaJUmvXgOr3jpvi+8+pe4lZN0VGG/4f+lGbRps9HrDcPF7VR15PY5igtkEMbPg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB716723.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(10070799003)(366016)(38070700021)(261021135927099003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?A5FXw8Qf+hXaPwgLqY9KJvuP9c/BWyUh1JxlZkjzgPZv2egO2xjhqk/xbB?=
 =?iso-8859-1?Q?xk8r0/5i3DpLls1AFre5QzL5AbPO3gD5NDlfldUzrge51MC83TFLikfRKS?=
 =?iso-8859-1?Q?s9Rv0jdfqhgcYYK7bUrPbhiPgaQri/yXB1h/9yvZq8gYsgOF+dc4yxELKt?=
 =?iso-8859-1?Q?eMk3YLDIu/+ahUH0oku9JHDdgWTaKlfHfU/D2R5gE+RUOgd/02ScY21jUt?=
 =?iso-8859-1?Q?U4qx44fBHxikbiDZJR5xKvvtoNukJI/0RtKyDnAFtz4A7cRxmSBB6kZv5t?=
 =?iso-8859-1?Q?nZqIN8GHsf9jRMfQgKCJuBuG3JFpwMS6IiHs0PGKFsswEjz4PAxk9j7TYA?=
 =?iso-8859-1?Q?iHQsUauGF6mBF3iGfZgjU47Ub6M/fDOMoAgRxkxo+5xqtUsv99zxK5Ij+5?=
 =?iso-8859-1?Q?0dPAPyGsW6cCtsWqx3tZY4KDoQ5Y1eJz3NsOPxabCgN/zdeNsY8OOM+iQc?=
 =?iso-8859-1?Q?UUnwJ6OXOwqTizxv9YfxdPonUIxGnuVgYrD8SK1AilOCwjKInK0zPLWfWr?=
 =?iso-8859-1?Q?3kxBJvrOMEWK9IUvDb7BkOxCrFSolmn/10ZsXluVqPuqY8j3mBkuXfSyaO?=
 =?iso-8859-1?Q?E+gPhwoiu+NGCcIGV+/HefPCC9mPRA4YLkjiyUkim0KHs8TnGkxNofUuvz?=
 =?iso-8859-1?Q?2shPtCRo+GZq4O6cW2OTolmzxFlES64hRwsAiujM5TbBzQadMVUKNR0T7m?=
 =?iso-8859-1?Q?1SFbIdGEjU4PpwKPYa5ZNlpMaayIVbexQZxl+vWY+lxM+87WHlU/oCfnkz?=
 =?iso-8859-1?Q?yAhegyu5fPHO6ctZZhp6L5OEJAt2uG8D1pBAS28eiulnRWtYmlcP48Zl/Y?=
 =?iso-8859-1?Q?GJZOFbYzTuZdFF7+mJ+P0u6RtqozjLIeqIiUuIGiiaLSSYV2ItHP2Ap66p?=
 =?iso-8859-1?Q?V/0afF0f0r94Yfiv1IMCpyou58ecWnVtb7fS7JZYV53paTxRWok5dCPIYC?=
 =?iso-8859-1?Q?uwg2gzMwCL9vD1Y/ltymd0zu+mNA8JSEMXfGlgxWepRptUe+vS1b9Qw3JL?=
 =?iso-8859-1?Q?+kIFxorh0XS1gTdUf7X76B8P+LM+b2ImLsaT8fSFlcY9DH4UdLXCiQYeuB?=
 =?iso-8859-1?Q?+Y3F0xcH1PJlJ1YKD7FmAObFb+uVtKGmmK+ZUWcl0l+MwZSLHl7CCTbvED?=
 =?iso-8859-1?Q?mnYJ7ARX3kIYvGNMhyp8upinM6MRQt2IbovSDhZfbq5f4iuqc/z1djxaLs?=
 =?iso-8859-1?Q?EaVtI5RS2x/eyBQDsIl/GS3KiHlpgN6TG/fYZ5cW3367sePQDoniSg4kXZ?=
 =?iso-8859-1?Q?ESBACZnDbOMcKx0hHOA05a9pYmst6GX2hVyUWczh3oT927W6yURFIUwyvx?=
 =?iso-8859-1?Q?7b7h2WNRmWZchUp+CYuslbDUnaL82XMAUxOqQQUglR/Pznpz++b1vAHVI3?=
 =?iso-8859-1?Q?u4y97vHPVP3z/k303yq+UHH/TMsG/iKQYXbmRp+3v+hcyFuvT5UnhG8OYE?=
 =?iso-8859-1?Q?XDgKSPKW51VykqAN6RRuhKWqZzgJZ93IgoOm2H2oKXmpitmDWzoc6v89Tg?=
 =?iso-8859-1?Q?IwjpWjc5lLe1vyKfyvPWhpqGT5lteTHt09mZPu7DNY0fIhXGbx4iPNpObH?=
 =?iso-8859-1?Q?Kj1gEpkNwM1UuL4Bt0q73Iv+EO0hC+3+QRlgBzrxxwxEdD1tWZB9q/i0s1?=
 =?iso-8859-1?Q?KxGHLMvbgtEStXHH/dtuQBpHJ9S0XSZjZ2swg0wnqwZE8MnLeW7iaLyMow?=
 =?iso-8859-1?Q?xBejmcxR19hGLAUEZBx87NtS+mBkfQ3nklgAsI5drrYuHswLtOd7vuzHCX?=
 =?iso-8859-1?Q?PUD7Ep9gtt8alNZ5L/wc9cDCybLfm6CbGXa6E7sm4ftvK9o6bhJTz7tt3t?=
 =?iso-8859-1?Q?TFDQT2rxM7E91YP0QhXCu8Yk55+dpdyK2eG9Uhmo3FwyYSbrT1MB?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	iaU+QYEdmVIz3dNj+0+xArNlPHxTbpAndTzdAi+Fy2ettmo+fJz7NWt1/GWjvrdPLfN6Aq/BkfgGnFI/uyABTM0t1RG2KugI1cz01ontKdPSV/KLMSvIUsa3XddxcYh89JEjEVaALUxfzThHFseL5X+pclbAtAM/TLHqXxut09cYYkLsvrViavUyHTv9SLCxUSem9SV8vWZEwEzZ9uJHukbRkwO72M66Rt+y2fmihkC2d9g4mVkeAd6R++a92DvRmOhwxYQdhnJNg3IpHXZCTT7A4/KhHOfcMWem687uFa+mx9anubrhivuIz7sNClqL/20cpCnWFxmk7RhlAkj/og==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB716723.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b2a72b9-5711-45dc-3ee0-08df51894c79
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 22:03:44.4707
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: b+Z7vpn8CHiQXFUXWv0FfWeImbcwt2+wwlBqyGYjkOZ8KWPqZ+77BbDJ4HsNBZdjKQ2PQBnSsb5vsj8hAoURIQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6228
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-3.cisco.com [173.37.147.251];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.251, alln-opgw-3.cisco.com
X-Outbound-Node: alln-l-core-10.cisco.com

=0A=
=0A=
________________________________________=0A=
From: Yuho Choi <oss.patchbox@gmail.com>=0A=
Sent: 24 November 2026 10:02 AM=0A=
To: Karan Tilak Kumar (kartilak) <kartilak@cisco.com>; Sesidhar Baddela (se=
baddel) <sebaddel@cisco.com>; Narsimhulu Musini (nmusini) <nmusini@cisco.co=
m>=0A=
Cc: James E.J. Bottomley <James.Bottomley@HansenPartnership.com>; Martin K.=
 Petersen <mkp@kernel.org>; linux-scsi@vger.kernel.org <linux-scsi@vger.ker=
nel.org>; linux-kernel@vger.kernel.org <linux-kernel@vger.kernel.org>; Yuho=
 Choi <oss.patchbox@gmail.com>=0A=
Subject: [PATCH] scsi: snic: Disable the devcmd2 WQ before freeing its resu=
lts ring=0A=
=A0=0A=
vnic_dev_deinit_devcmd2() frees the devcmd2 results ring before it=0A=
disables the devcmd2 WQ. The adapter writes the result of each devcmd2=0A=
command into that ring. When a command times out in _svnic_dev_cmd2(),=0A=
its descriptor stays posted on the WQ, and snic_remove() ignores the=0A=
error from svnic_dev_close(), so the adapter can still complete the=0A=
command and write its result after the ring has been freed.=0A=
=0A=
Disable the WQ first, so that the adapter has acknowledged stopping the=0A=
queue before the results ring is freed.=0A=
=0A=
Fixes: c8806b6c9e82 ("snic: driver for Cisco SCSI HBA")=0A=
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>=0A=
Acked-by: Narsimhulu Musini <nmusini@cisco.com>=0A=
---=0A=
Compile-tested only (x86_64, SCSI_SNIC=3Dm, W=3D1). I have no Cisco VIC=0A=
adapter, and the late write would come from the adapter, so I could not=0A=
reproduce it.=0A=
=0A=
=A0drivers/scsi/snic/vnic_dev.c | 2 +-=0A=
=A01 file changed, 1 insertion(+), 1 deletion(-)=0A=
=0A=
diff --git a/drivers/scsi/snic/vnic_dev.c b/drivers/scsi/snic/vnic_dev.c=0A=
index 22303f827583..44a2cc59821c 100644=0A=
--- a/drivers/scsi/snic/vnic_dev.c=0A=
+++ b/drivers/scsi/snic/vnic_dev.c=0A=
@@ -421,8 +421,8 @@ static void vnic_dev_deinit_devcmd2(struct vnic_dev *vd=
ev)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 vdev->devcmd2 =3D NULL;=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 vdev->devcmd_rtn =3D NULL;=0A=
=A0=0A=
-=A0=A0=A0=A0=A0=A0 svnic_dev_free_desc_ring(vdev, &dc2c->results_ring);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 svnic_wq_disable(&dc2c->wq);=0A=
+=A0=A0=A0=A0=A0=A0 svnic_dev_free_desc_ring(vdev, &dc2c->results_ring);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 svnic_wq_free(&dc2c->wq);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 kfree(dc2c);=0A=
=A0}=0A=
=0A=
base-commit: 8dac6df92a2e66e2098bbc69061964cfe7e8375b=0A=
--=0A=
2.56.1=0A=
