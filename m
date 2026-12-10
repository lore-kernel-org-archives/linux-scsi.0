Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933204;
	b=4BS4MIxR72h/wwozC170G/XPuiBlOG/6zU2R0UuAKWibZWl6cOiOANzRG87IMwOAQlUZ
	 7C77dpTCbA6oMYC1qF9YH/rFwX0eHKREPRqep8FktOg/JhYSh4vTUqSn5Rg1/Q7Ap2Oxw
	 YWSk5uM5W4ixRS3ltKokDU8Y+04HJvnZ1kYD2OeA7fvDPjwQuM7rMs2ItdxYru2IFGtDq
	 3sNZB0BZwYqpZaKHfgkcwVMmzUB7Sr+iGofnI8OTDIV6KHUDH1yD5u4oJOqm5Yt+qOcMC
	 T8K5H6rutow4zyJ6ORH5TV7u7P/jbtf8sqU+cBemmfHD7N2vIMu4U0EHJBgbO3LaYeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933204;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MV2aeM0dh7bNKdBGMpxJoqkzJWv7rzIXuU0VHRz2VWQ=;
	b=X92/7oRv41M5dXEtuwQ07+67yyvco2u6D5GFwG2/nerOJvvI6nYDJ1LCW2Bic9Ox6jlb
	 M8+ckv+fFXTywj93w6PykyiIcr6lpph7uywpaHrALt4Ln4YDvJCbmMoCsdXbKLa3qb/Ys
	 SN8xU9yBwi39iTcDqD1oO6EOfmbNC2yrZTjvl2cZZbW27PcTiO+zB3qgZaDt6t8XsS2jk
	 b6OJ24yohEh6n3tue1XmJCJD6Fcp3eO/mpc53Y8q03P/3uDW7jo4WjFy43zVYt98eSDQm
	 5wUdMkXweUAwfQc7deW/+058gsxc7J6BW2hKPR1zExdBUU9s2FJMt7qoOw1XAy8CnKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NVH0wXj+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.73
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013073.outbound.protection.outlook.com [52.103.7.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3FE606A68B;
	Thu, 10 Dec 2026 20:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3FE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NVH0wXj+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GBmvF45qKWMz94RpBfNedx1sGm8nO3vo9gTiL3Dw9ZhpUnnTyeqXv8nOFgL2Oot+i9OkPbceX3HZ/Q+M7Scamcs3lOggL1Kx7sE/CXK65NmnrNCg2isyuv1VwybVm9LkEyvrrVIB+qo+oF5uOdMf91q9xxzgSyE5IM9VJHL9KycBydwxTn2DGAg0/vEgxyE3+dAgcjZgORvZ7NLFLoEK9WEjfMp1m2gKzYM8OJwtkTu5EO6kPi6c22+WuRxnXSOA83m/EwOUOFqilO1Je8pPVg6UchIxEWR6rugWsR3wP9LmiHYNPioCGI2b9SXAg437NrCuOEROVJIkxqFYE4KxIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MV2aeM0dh7bNKdBGMpxJoqkzJWv7rzIXuU0VHRz2VWQ=;
 b=yOKtl3OnWrbONgnMQcSAZb8OGMyaklhPtqSlpKlqHPtzLdIEvBhlzXn9LBxxZZ60UdaGvNDskGegFdYo1VmSoe/TdWglALJd7+SsoOJJQv1okK7MxzqrO93Q/q3BndlhCR5oM4AzGPsuKpI6wtZQOlrivsuNSL8qPZZuHdq+1wPc5StvDodmL3onFsjZU9UeCdVzd54YKD9/+un9SvuJCsGJiTqY4lu/BmfL9Jt3JNc6op1A6Ala9Be4MbOqsisEBHaLFVm5bHABEgOqvhIs74kOAKmrg/qXFAJnGmBTXklTH/a+tbshb6CPoT+fkqByhElag2RmDedWKtIJqoP1WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MV2aeM0dh7bNKdBGMpxJoqkzJWv7rzIXuU0VHRz2VWQ=;
 b=NVH0wXj+4l49NCffoEZyxNEmmkPJeY66YEtNHQo9WXwDGDCwUoAJIyD+hgxGy3mRe8NrG0aw5q/82Ebbswxw/Unn0WbmiP0oEQHtZs5wJuT4k+mh758smE9plk2uXbqmrq5QA7SiwBb0NGUrc1aFmNN+EpLtPr+O6kwUgIaYF57J7J7hirmr+RnVyT/QKV4fn7ebeTGbdfzyx6xlRJMY2I0XNVpyH6hrspEpjt8ir5bH/Cneho5eHTJd8ajskq37+1GT1O56TuE9ko9jjPc0Y7jzkr1Hxcxfg062gKhBmo2DvTWHbAiNid4qRteTEoe6R0Ep/dEzjq6320LemuDsJA==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by IA3PR02MB411403.namprd02.prod.outlook.com (2603:10b6:208:710::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 20:06:35 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 20:06:35 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Shradha Gupta <shradhagupta@linux.microsoft.com>, Haiyang Zhang
	<haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui
	<decui@microsoft.com>, "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<martin.petersen@oracle.com>
CC: "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Saurabh Sengar
	<ssengar@linux.microsoft.com>, Naman Jain <namjain@linux.microsoft.com>, Erni
 Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: RE: [PATCH 1/2] Drivers: hv: vmbus: Prevent overflow of ring buffer
 write size
Thread-Topic: [PATCH 1/2] Drivers: hv: vmbus: Prevent overflow of ring buffer
 write size
Thread-Index: AQHdhtso1C53y2+22kiHCrgl9BdOqbdWtjEg
Date: Thu, 10 Dec 2026 20:06:35 +0000
Message-ID:
 <MN2PR02MB68631688540AE7B0D75A14BAD4542@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
 <20261208061240.755167-1-shradhagupta@linux.microsoft.com>
In-Reply-To: <20261208061240.755167-1-shradhagupta@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|IA3PR02MB411403:EE_
x-ms-office365-filtering-correlation-id: 337f3f2b-92e7-499b-f854-08df56f91787
x-ms-exchange-slblob-mailprops:
 AZnQBsB9XmrTkIzDOCxR6E7nJ4I/6XZ7YOlNrmjJtH1XiqxrueGwzJr3DjZGWn9tW9hwH3n0iATc/DytkEGpOpwnMuiSPQDpyx/5hsYYMHgPBLO28WcWKSsWRNmC4tqLtKKwBKDG8Wkdz7yhc4flEOYR9n0Q7rxdClOqHqcSAhdLQwjdxpOv19BKXXw9n5f+V6QU/ycVEbgYNZyO4FUbpmZfHBoP8kzcDlGhkVYuM4V3bA/zya8LJFN5pFDqnI0uHgr9HkKoPnRDyY7/Krf6BRv3clbxBU3XR+jBKr/9me9JXN44Ct1PYgIM0DJuZ4qCCXKxhQxBPIzC+FTpb/D6/Gi9Fr7UJmcY54H/0aLVxKVZiEthY7hSiCrnJ7taO159lK+MyFXOKIboJqkPqQjp4yiqYqCTWiHcP+ojTn2hfHWC0mlZ8fWZV3ldtASgrq2hYdUJSpdNW8qX69gikoGY5BEH1grvcd31gZ8o01awDF365+eycDPTuzbNGHsVphy1YwGjxMkQ+SSoC+I8zq273QCcbj0hc+cMgNPodG9vUVqZ5X/5+zn3dG2ugNqibsxWQtILUU8JV9Vw7fMOjFR3fE1epgXRN5gKOtyOPSmfKbLIrxPaAT+We5kdoQsgjlUigPdH4aPaeMYRnLN8hAbuHrMHQIv7gI5B7uy+JxEArlspW5jQaXeGdyb6jjRk3Iuvg/yGlh1GQeyqJ/rAgSgRGcXHV0H86DbanIiPwP1Q6dCBBkU/B/vNV+ZP74j627vd/qlRPFJsfgc=
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|24021099003|12121999013|25010399006|37011999003|19110799012|31061999003|8060799015|8062599012|4140399003|41001999006|13091999003|51005399006|12091999003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?yS+G+p607FcYbL8bp/XbeKDoMqpRD0uQpaRo7YJcg5lcARBgyWeDwu7vUkUj?=
 =?us-ascii?Q?EJpa5rjAuVjdEF4se5c/H0sqU55SYM4ge446t2ToVATvwQBYw7m1uROOaPkw?=
 =?us-ascii?Q?b8Wa/6EfkhfgQxfJuJxpkeOirfnpTmURa2UgziqGH0MN+iVyJP0tD/7X4yZs?=
 =?us-ascii?Q?d54xme7K5PQhHUzaQ417tj2RXRCID2vpyeJJJM9IT2rAetLsR2kiJxiIyv3z?=
 =?us-ascii?Q?FN3bFErMuzM9bCOEjYMVyTOi1p7wImdWt7BBikGikhnXYm0684+AMtJrQn5e?=
 =?us-ascii?Q?FFq9hU4hveTfpViTFuzM4b2nRMNSdwnRxCS8G3PzVHIwlWLIoagMvRR4FWD/?=
 =?us-ascii?Q?Z7eJxFsBKQC2q5ckWuJebBmsgBJRfzX3K39en0VY8wXRyPb0/KpIYLTiqHHd?=
 =?us-ascii?Q?i5eElxaPNovqnvSki1SfRM56QI1XSaTRLE8G67HvOow0ZiFKNClTcbg3ROqG?=
 =?us-ascii?Q?fDe04DLs1Brt1MD8L3LVFavMR0xMDdZ/VOERuX1LZSq+WborwrXo59okVNeI?=
 =?us-ascii?Q?1h7rFgT1jnaWQthNNK7AGLBJ6JJUyWCrQkqzMOSJ9ASFAd5/ANbMv5ogoBYI?=
 =?us-ascii?Q?p6uplZkstqyvHSSoU2P8a7UXq6pMJIBd10NwVURAMmtWMMcIIjr9paQxFlne?=
 =?us-ascii?Q?cto42RSPWiGjRDsU3UT77RTpqCK1caAkHcLHntb55ai5muETG3l43y9PogrN?=
 =?us-ascii?Q?LGYzB3xhChY95CyJskrWKAa0gwNa3u7ECWuRbyPFlwZSFseXlM5raX3T3aO1?=
 =?us-ascii?Q?LSYvh5c8rsq8qOXITmQA+1D48rJZwM7sKpC9kJ31DtoFwC788YhRukhOfvTO?=
 =?us-ascii?Q?p6cr3mM4nNlRWi2KgSjf9rMpgPladBNjxe15aA0TVdkLtFSPmWQBlkZSQGod?=
 =?us-ascii?Q?UzKgvRF6Tnoc93RPGJ8rGZeJQJIClJuvMSkyeypv0aFVj1Kz+1WkNT6RNliW?=
 =?us-ascii?Q?nZMPYjK+wfjmnAZp+LlVNfDxHiEhXR3Z4pFEQPYrJPa5dcAGxS7ktjtxPvFq?=
 =?us-ascii?Q?FeYR1xw0tdR4AQRTrIBO/TFFSOylCwSMF4hu7Wckf/nFwCAz/l0pgz2K8B2O?=
 =?us-ascii?Q?ZcyEu7LDggGIcjSB06P5u357c7G0C8GmwE+W3gzg5Etk+wSBSZs=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?4t1Cu1YCsWq7WXiOqNjkQMcwMw61mu0ZICZ2cg+TfVZjofW9ZCCvgTARnNaE?=
 =?us-ascii?Q?5XdqJwa4AJsonSBcRHLNqJhbuRTq4lCZGV66+yaOYwCd8Kij1TNgbdkg91qz?=
 =?us-ascii?Q?UmmK9tB+2B2b0Jz/TemkpYV81H2QU9pHY3EekGOimztENfG9PddPfoFHulzi?=
 =?us-ascii?Q?9ukHcDzDsCQmbtDIED4IfLLeojGrQULcspu+GhZTL0EnUvHm9s15yJTx+J2M?=
 =?us-ascii?Q?b59QnRJjvT1U3KqfXoOU27JqRZBRihf/y3nkDBE5jp01hYNNWREEPMQDGBG8?=
 =?us-ascii?Q?nE8/AV5cyJ2u2MSZUAp6ifWIYerCVfAoXG5z3g+2ji6/lrEj57gUXQic+WTx?=
 =?us-ascii?Q?XGe6iESYXtN15htWO0j/BHiMnKi2e4wZkKejeNlyRRMezwWypcndbxAGaXv4?=
 =?us-ascii?Q?WY3LGA/A3bi68Au3lJHWEKFRUUcvMkQTJqnGPj18KmnBO+B99mGff0vgZOD9?=
 =?us-ascii?Q?f15I4OxJZk9PQ56Am5bILB9eWIgqlBG0yHVzCGI2Zlu1Omh5x/TzHFfm7rn1?=
 =?us-ascii?Q?WEdllqxfX75PaxVxymaR2sUvHbRahWYWeSYPUIlxg0qzynze1VYMF+KbcwpG?=
 =?us-ascii?Q?p2qtRTyw39JSh0Gp6Un6FqyJIgjLwmBOoslEWoupnzDaAXoYpb/7qRGWSoTy?=
 =?us-ascii?Q?wUgZUkN3vZQcfTLjpxlhqDzJJBk2q9Gg49uzY17Qr9K2Cz21wfLlolqpjsMU?=
 =?us-ascii?Q?7ckQTwG5pfc0I+PAWpmwdUtxL6R0ByffnXHqOrT3MN2O6wHe1CIlBnofeFlx?=
 =?us-ascii?Q?LIQP6e0Evy6aqbHH15jUB6GNW/FRNfrntTa/HudEYHxQZQsevHKPoKCIcI9C?=
 =?us-ascii?Q?HaY1hZxdozUR1Qi77BGHjzTQc9yWSV0KXRiWYbp1MJSiiH8rYgEBIWPO4tjS?=
 =?us-ascii?Q?jWtZ/NiK8E8gA+ZKFC6mupmHWL+Ckl4xa0lg/U7OVkM60Jb88WVN0tG3W7T1?=
 =?us-ascii?Q?m76JHq4k+JaRJ511pKQRhV5lo1nA/XSLgQmSdl7LUv71SSwycNejzsgE1+1j?=
 =?us-ascii?Q?j8lK9bP0dWbAbVPKAihh3y0GX6caeIk/dsnbbCmuijiAQ/NfH/tx+7I4YAG5?=
 =?us-ascii?Q?bjrJIiHDSC5pDP9tfjEHZW4zPrNgxIrH/tHyDhXD1k0juyuNLdHkyxCXK83B?=
 =?us-ascii?Q?iX0RWqhDSEf/gIKQKe20NB3/BfXNW2lCyTVoKh1rS10kR7ll+KXwcj+HYTNV?=
 =?us-ascii?Q?Ow8I96mlqZPOA16SgOqWPZ69cUkXhVzrD7qJmU2airf5kLS6guMg2hlcUOqO?=
 =?us-ascii?Q?5rAdaqFIYWJ5BKmB46t2qGMUdhxO8oGHgZDkT28jdPPNc0SgXgm0CQURZMfn?=
 =?us-ascii?Q?TSkcY2qIqjupGUsv8Zz2NL4MgLHq3q47P59zsNNbas5CwTlrQ2efqWxvaBq1?=
 =?us-ascii?Q?HcAf59k=3D?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR02MB6863.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 337f3f2b-92e7-499b-f854-08df56f91787
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 20:06:35.1365
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR02MB411403

From: Shradha Gupta <shradhagupta@linux.microsoft.com> Sent: Monday, Decemb=
er 7, 2026 10:13 PM
>=20
> hv_ringbuffer_write() sums the caller-supplied kvec lengths into a u32
> and compares the total with the free space in the outbound ring. The
> kvec lengths are size_t and the sum is not checked, so a large length
> can wrap the total to a small value. The free-space check then passes
> and the copy loop writes past the end of the ring.
>=20
> No in-tree caller passes such lengths, but hv_ringbuffer_write() is the
> single path through which all outbound VMBus data is copied and should
> not rely on its callers for memory safety. Compute the total with
> check_add_overflow() and return -EINVAL if it does not fit in a u32.

You've provided the reasoning behind the change, which is good. It is
"defense-in-depth" to double-check that a calling driver has provided
valid values. However, I'm a bit dubious that the additional checking
is really needed here, mostly because VMBus drivers are confined to
a fairly narrow use case, and it's not likely that the broader Linux kernel
community would be writing such drivers. But that's just my viewpoint
and if the Hyper-V maintainers want to take the change, I won't object.
Regardless, though, backporting doesn't seem worth the cost since
existing drivers have been around long enough to know that they are
well-behaved.

With that overall caveat,

Reviewed-by: Michael Kelley <mhklinux@outlook.com>

>=20
> Fixes: 011a7c3cc3aa ("Drivers: hv: vmbus: Cleanup the packet send path")
> Cc: stable@vger.kernel.org
> Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
> Co-developed-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
> ---
>  drivers/hv/ring_buffer.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/hv/ring_buffer.c b/drivers/hv/ring_buffer.c
> index 592a9601faaa..7bde90796908 100644
> --- a/drivers/hv/ring_buffer.c
> +++ b/drivers/hv/ring_buffer.c
> @@ -19,6 +19,7 @@
>  #include <linux/prefetch.h>
>  #include <linux/io.h>
>  #include <linux/export.h>
> +#include <linux/overflow.h>
>  #include <asm/mshyperv.h>
>=20
>  #include "hyperv_vmbus.h"
> @@ -290,8 +291,11 @@ int hv_ringbuffer_write(struct vmbus_channel *channe=
l,
>  	if (channel->rescind)
>  		return -ENODEV;
>=20
> -	for (i =3D 0; i < kv_count; i++)
> -		totalbytes_towrite +=3D kv_list[i].iov_len;
> +	for (i =3D 0; i < kv_count; i++) {
> +		if (check_add_overflow(totalbytes_towrite, kv_list[i].iov_len,
> +				       &totalbytes_towrite))
> +			return -EINVAL;
> +	}
>=20
>  	spin_lock_irqsave(&outring_info->ring_lock, flags);
>=20
> --
> 2.43.0
>=20

