Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933240;
	b=a7C1SrtAJ/3RfwV+xjsB29ZuxdNbH2zNhSAb7BnehVPlAFEZ8mhLG/muZEZpse0FfFVF
	 FUJeoAucHsWccRBOZCI4l0Sl3w9BdPwbOmC8WyV4LtxTbe141Iy+a6OMAnLMWIEAiC5gl
	 xjYlBQWCdBHxVl5vc5A0R7RGL8H6PRK/197pvGf663W2LktTYqfvvODyy7A985WDmeOyk
	 ZXX2skjSkk88rOyRjTnOvUGqb19fh2hMPK5G3iJ/RDIPAOtY9lVM/j9KHX8oRvMuNe/9D
	 OW2rl6PMGhhpQCUMrya5+zsO4AOAUMfEjk0WDP+FfgU7FUMpP1PfvtJfmUoHgHiakRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933240;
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
	bh=qbIu+U6RsobZ0fAHZDeC9Abewb7u8Whj5OfPL0S9490=;
	b=pppuihCCWWQ1N7G9amke1oXJSv/RWoqXAixQGmR7fp/2dzubMfkWLeGD+YJC9UgDslLI
	 2aRqN2tPnIoWw84vFfpACuEe2x7oWD47V9EDVlUq3ShJJVR5RyVLeHYoq/qzc+YZVF60i
	 uTVQXkRnjL6j9FHVvBkW8a8pZVfzkT/TA8SnA4uX8UmBM2GExuqp9pxQxigIToVK0Mm9H
	 9mA+1Gd4QnJLbUD2K6pnikdHg7tbF0B6Lz0L22z717LIDiaX2zRRI/Z/OiWzIl60nPBd5
	 vun7KvSrUFIpbeTIOFkjSTCqhJYJm5mQ8nXMextiYNlMj/aIrg5T/vdIxeDRdk68mDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=M++7zUDd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.72
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013072.outbound.protection.outlook.com [52.103.7.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796FB606A33A;
	Thu, 10 Dec 2026 20:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 796FB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=M++7zUDd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oku3yELv8QS9+C07BKVYQqVbXo8CNiXtez1wUh++w+TNQqP2ZJsLOtYLBveYuLn8HkbACXfOxRlTLKbMsXsJU4dCpa3n7srIUyWwHGo3Yy2s/42kiBAAzFiITDypIxFqRRY6mEc3SONqDgCt0p0KAbqV/j037PXt00ET8VR8wMEFhCryWcCMVp/0hPYlGONqYFIXVLnUKHDfbTpqd4L3YrowTeCojkm56nqt/wvZYivUivRRQlwcAJiunlwaHGwBavgutNlVYGz/D9hSYbLK+xNK3HS9jBU+P6Sgs2YTz0Rxz6ppeCv8lVH/mkhHxzF6fIwBKskwVHMI8y2dDeU4PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qbIu+U6RsobZ0fAHZDeC9Abewb7u8Whj5OfPL0S9490=;
 b=vSCrR5Ym8BKCPBWxeGwxdLZNpztDeTRzs/WIpNebKEqXxIoMTQBN2418AevnY3l80a0HOsnsoclkwTC7MMqg4ZuBgxhOjItEVjS1QXpFYmF2TUvacD9+Cb7wuPXMi0QiPxqO9CpMZWMYBiEP1reQJ/NPbkSD8yOJv/mMo64eMO3Ad+YxnlD/8acTGseOhJL0v3bdwmSKq7ADFqWI5Sac8UYsHgqYBmZuzDS5wayQao+dUMR7nBfCu2MpwYxlxsSo71brBhy9+CZGYFE6/LOqzYPKucRQAWvVsSL1doKcf2YWq3o2YEytJRPk2ZFZtW5/0mcvekw7aEmlx5NMZ4Vu1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qbIu+U6RsobZ0fAHZDeC9Abewb7u8Whj5OfPL0S9490=;
 b=M++7zUDdkve09NBcDAAwbcttDH2g6WKWdRF4YMfE2F2MGE7lUc8SCuObhdI56cM+ZiNjYHPtSdgI4x1ispXyGODPstDbLQGqw7nhdkQluPOSAiYHmemPJJkMj2de0WcmRpy8AwjHANcktsOx1/SXMRsSkJCTopDcJgiC7N7twqZbPaZ+bPygYcxUJ3vvqzdnGpBvPxKiLlI33reyoIJ6Z10FEWASitm4gkpIidNkZnf0QKW6qeCOB2TTgMtqMGzcIOAwlKKK5l0UULyReLryvBD081hgn/ifDi6PGs/c52X9grlHwlVFDsDfeTL6wwNv459VIhCgMgNsRWqahiCbJg==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by IA3PR02MB411403.namprd02.prod.outlook.com (2603:10b6:208:710::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 20:06:39 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 20:06:39 +0000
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
Subject: RE: [PATCH 2/2] Drivers: hv: vmbus: Reject oversized packets and cap
 storvsc transfers
Thread-Topic: [PATCH 2/2] Drivers: hv: vmbus: Reject oversized packets and cap
 storvsc transfers
Thread-Index: AQHdhtstgk5s+QGp60+e+yFlpH9G3bdWtjdQ
Date: Thu, 10 Dec 2026 20:06:39 +0000
Message-ID:
 <MN2PR02MB6863B3F4176D71F691D0EC6BD4542@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
 <20261208061254.755309-1-shradhagupta@linux.microsoft.com>
In-Reply-To: <20261208061254.755309-1-shradhagupta@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|IA3PR02MB411403:EE_
x-ms-office365-filtering-correlation-id: 24517446-e239-4be4-9231-08df56f91a34
x-ms-exchange-slblob-mailprops:
 WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRy/Ws7BRWO4Lr+0yZeUbIfUj+Obisc9mYBskRIAlhbsb7igPdWou8gMorCSmH3JwrJjZxtvR0IBTfuBNWcnYg4yIMnhgyouwaC6fZWn5muYuFSiM4KhDFEsjhgQgPSNgTts8p1b0XJptYTF127K9MtZFGGgvufaUw1LiFEaAnkEz8n37yjaQc3r7NYwIP9JqKldUxJ2pSfPNN46Ylv9IuRu7MKEgweoi3jszg3fjgtSq50ndKMbfDNZLe6DpN5ivjGOHGe9ClUiuNIMDYzWZJG/d8M8J5DBSApifLUF4HHoM4GOf1r6Eaq0Rl5nI1pPOVLmwb4BzbB1RLiX1bKa2STneD5kPF15AyY2DmcFg77on22qLRQv6Alwe2g6+fXQv4H+kuubz0dO2Y4byI7so2AUy4XG6l4u0DYw6DC0Fm1zUxQWOckwwe25mkgnyk2sH9FbtZ4nTdnQ+YQEn3TsMP1P0uuurx4uDSl42lLIDuFXCKUi7sk76/v/IIVcHaUlNBDfalIa2En5WfPg6+R/gmzkEm9wyve9LmfC3W+TtZU+VbC47CQPeBqrv/GDYEUw+F/DVPsUg99iSEllDqUiuU07tJDeCxnVSAPTKj6LbtZ0z/6h5FkzrCG04uBBsn/z7MZ0iFmZyHLEYHPmFJnU4IYB5VWYk8Sxy93nzSrPjqznR0AB6Rqej8Z3I3nBHVbmtfJkw26JZqcr45ZiW4uO6GNBgu5+bQu0l+g6QbgQ5sD6g=
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|24021099003|12121999013|25010399006|37011999003|19110799012|31061999003|8060799015|8062599012|41001999006|13091999003|51005399006|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?e/z32vR5miWhgNaOV9gGagPOTwtWm7VfAIOniUZoxeW6zo4H+siCEYrTkiHy?=
 =?us-ascii?Q?WxATfm3JE/r2ewsDeXMkaLW+2LKsOp8Ap5SRJulsm1Rj2r1rgY6IXzVn85dd?=
 =?us-ascii?Q?N/NTzrYTivz2gvJskE1rBxrhJu+1hRqL9omO0m3KHzdglpv+maI52IohKeT1?=
 =?us-ascii?Q?obKENMwsnvFSXycaWTB7kczqo+dzBxXQfkjdqR+9rUMOIlbZfSFsdasQFSO+?=
 =?us-ascii?Q?U8ACLiF9Y5KGkWBYLF50CYBbaUY1XfBNcEsohjmj43q86PlUETHpS4J0cQgf?=
 =?us-ascii?Q?5NC/vp7jQAzFYDYlE71YPAjc/hpiwWUmOP9Cw+Jop/g9oRMQJOlChUVADsg9?=
 =?us-ascii?Q?12kd3lnECA9KbCWRnxl64D6hi1v742rPJGCXImAdVFHqqms3ohpeV5nNRJ/6?=
 =?us-ascii?Q?SDw9h6csM0CdgpPt4EW/WTP5AI7aoKTr0P52xqLqQnpItswX26PtItcqWotm?=
 =?us-ascii?Q?CSPgqdzuY9Gby3g9jn93nqI74ak8ZHH1yLbCpTO8muWFCXK3jnKoqN+peb3o?=
 =?us-ascii?Q?x0XqHEiKu/kP4d+U7+omHo1JuK5scSwZ/1kh2Ar5pwanFq9Yb24VaJsOTbAU?=
 =?us-ascii?Q?f8jPX2XMxXB2V8EC8f8n1MW7mcdguIdmIH4u4BY8RV8wqGdLbUZLo12bZ2ld?=
 =?us-ascii?Q?XYMD+mmFz61pTMolczC72FeMBAoCfZuPiCEejiS99LLzdqqHImTfinpLoQFl?=
 =?us-ascii?Q?odCsGtLjs3lpQLwGNKMFET7auvvdyzypAQCMM52syaDi97NkyBr1LGvZYjrF?=
 =?us-ascii?Q?Ped0B9WXxfEpb4PdzbpnniPrBVPuZuEZw/d37uGBksSQF4j+ioZOSRGWwgsW?=
 =?us-ascii?Q?bs72v63gAzZxoaz6YTY/fUc3Rngseexn5WLtv/I0sibqoYHAhDLZjMkfMtcj?=
 =?us-ascii?Q?Q8mnJhBmye0U73Mnz/qAWZAZTcqXHhxId4IG/9zRvBwQkHCdVvgDRTIBOh0r?=
 =?us-ascii?Q?ewdpU0iCxufDxi0rDn6corVzqwK9i5KPnq0PBTBMoALzqm2NHYPT0sBi/NdB?=
 =?us-ascii?Q?FwUR+0/by8pYNNOcFcgGgNM81Lo8PAGhcXAsqF43e0kDaGMiD0eLaH0GypCK?=
 =?us-ascii?Q?70Z07aVK?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?kN/b0IDsA8UmRimio27axrFEUyj9nkotBwLu3vgOWeHbTX3ZyElsbphwl9Im?=
 =?us-ascii?Q?DpPx/gweNIpC9/1Oc+sVEuyI1W2zSRM2nGlnvUsU1Ww4Ka0NQaI/cPI9DsDO?=
 =?us-ascii?Q?Yw7a9KOoeJTINvht/BDajh/DXlIwcLyWmvHNcGNxqOnBDCfa/pOpzBA50Vrs?=
 =?us-ascii?Q?FLykcCYigug1ip2cMInxbuAXwxUL5Q6hk7M6xiM6mmBZ5b7Zcw5+0d7K8BZ7?=
 =?us-ascii?Q?pC0rVefuJQpDPBYdWVCS2knK3BEee4yt7rlWtl46m7Yhv3QT94UYfIL7FUOv?=
 =?us-ascii?Q?M63Qha2p9fCEgRjahkxLaKIBCGfzQdc8wKzNYAtOe862XlffgKtuaYquZPtd?=
 =?us-ascii?Q?5+/yYN065TXVXEa+FDuNYGVlnfV6U/wxKTfUD6qSwJvnJpUFSDWc+Vtl9NsR?=
 =?us-ascii?Q?dhWiVIOHeGBGX2zfL7OROmnJNaQ/qp2m/tegGkZFL5vzpf6n+9zIw9rbRZw9?=
 =?us-ascii?Q?23PfhaobngcludtTiV9lnt8dAboKNleKeUCHDydozqUPoWQR+NueL3SEfRH/?=
 =?us-ascii?Q?/NV8PfiJkyl9VrD4rI6OGMv4XAI8lhT5YZYbeeFppVC9rxMZqRgMbEFIOZON?=
 =?us-ascii?Q?YFI7ucRTb06glQTauIS0C58XuIhzSxkoLxfvzUPFYjDznStWj8GDkTYgEWsC?=
 =?us-ascii?Q?Lv2S0L8yVvMt5g6bLb0HR6J46CxQ+8Ir55EBhZMGQPXvOpKlHAndPNQxyD8/?=
 =?us-ascii?Q?V6S69aURhy6+RqWXcsIA+ExfT7K43PNZV3ZHYxPcoaqCi4A2vwTIf9GMmL6f?=
 =?us-ascii?Q?l0HpE6/rRBvLYC0xaLR2mTlO9jxwPVg//PAAPEgCsoX87aj754ACmefaAs9E?=
 =?us-ascii?Q?FTUInm7BDVTBrVbHug1J3f/YlpvrS15LG2epbJPWfIoRhJPmMmHpcjuadHXO?=
 =?us-ascii?Q?LD+bVGxhPC0w5noS04RSqLrot0JdG/B5ojVpPH8Q2sUCLDPquCciDVZrrjem?=
 =?us-ascii?Q?HjrU/3Y2FOFrsKm4IaYqvtnO2EQSOWg67Qp491s5fvbmzugg8qXum1aROR6L?=
 =?us-ascii?Q?mwjc/3FVZxIWxVMeN4spoQTqP8Z22sxDD3I2VYnDU4QKUE4n6RJimjrrPnWI?=
 =?us-ascii?Q?K519K+6xzcqDKOcPU9MYyg6qOuWnT9AWaIT911XcfeDjaqVfBHfkf3e3ZkFc?=
 =?us-ascii?Q?AbFYMn6TgaE1U6oETDugJ9eU1aH3BrbdJrJ3F0IET9JPeAY0aw/40jdlt1NS?=
 =?us-ascii?Q?tFMne9w64rusA7H4IYqpAbJIqfaPk+f25qz0gzkrxcjh+mFyM6px0Ugebj7J?=
 =?us-ascii?Q?eTOuy9vgxtPO4FKpihc05MDP0mfM5jMesjNVojGJnKHNZGzyQWeTx3jP+R9u?=
 =?us-ascii?Q?/4qZXR39qadg74gfBlmPpuUNMm5BbhpWOceVaCyqQA4RAKGgIXe3uns9UJ9L?=
 =?us-ascii?Q?UrrDZEw=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 24517446-e239-4be4-9231-08df56f91a34
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 20:06:39.6352
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR02MB411403

From: Shradha Gupta <shradhagupta@linux.microsoft.com> Sent: Monday, Decemb=
er 7, 2026 10:13 PM
>=20
> A VMBus packet descriptor stores the packet length in 8-byte units in a
> 16-bit field, limiting a packet to 524280 bytes.
> vmbus_sendpacket_getid() and vmbus_sendpacket_mpb_desc() check neither
> the u32 length calculation nor this limit, so an oversized packet is
> written to the ring with a truncated length.

Same discussion from Patch 1 of the series applies to the above
paragraph.

>=20
> storvsc can build such packets. Since commit 1d3e0980782f ("scsi:
> storvsc: Correct reporting of Hyper-V I/O size limits"), max_sectors
> follows the host's max_transfer_bytes, and each request carries one PFN
> per Hyper-V page in a single packet. A host limit of about 256 MiB or
> more therefore allows packets that do not fit. The derived sg_tablesize,
> unchecked since commit be0cf6ca301c ("scsi: storvsc: Set the tablesize
> based on the information given by the host"), can also overflow its
> 16-bit field.

I don't think this justification works. Even if a malicious Hyper-V host
were to return a very large and bogus max_transfer_bytes, the Linux
block subsystem limits the max size of a single I/O to 4 MiB
(BLK_DEF_MAX_SECTORS_CAP). storvsc will never receive an I/O request
exceeding this limit. The difference can be seen in /sys/block/sda/queue
where max_hw_sectors_kb shows 8192 for a Hyper-V SCSI device,
reflecting Hyper-V reporting max_transfer_bytes as 8 MiB. But
/sys/block/sda/queue/max_sectors_kb is 4096, reflecting the
value of BLK_DEF_MAX_SECTORS_CAP. The latter is what
controls the max I/O request size. It *is* possible for a root
user to write to /sys/block/sda/queue/max_sectors_kb to make
the limit larger, but capped at max_hw_sectors_kb (which is
read-only). But if someone makes such a change, they take
the risk that something breaks.

There's a similar limit on sg_tablesize (SG_MAX_SEGMENTS, which
is 2048).

If you really want to add a check, maybe it would be sufficient to do
a compile-time assert that BLK_DEF_MAX_SECTORS_CAP is less than
STORVSC_MAX_XFER_SIZE?

And again, backporting seems like unnecessary overhead for
the people who do the backports.

Michael

>=20
> Add VMBUS_MAX_PACKET_LEN and return -EINVAL from both send functions
> when the packet length overflows or exceeds it. Cap max_xfer_bytes in
> storvsc_probe() so that a request, including one extra PFN for a buffer
> that does not start on a page boundary, always fits in a packet. This
> also keeps sg_tablesize in range.
>=20
> Both changes are in one patch because storvsc does not complete a
> request whose send fails with -EINVAL; the VMBus check alone would leave
> such a request hanging.
>=20
> The cap is about 256 MiB, far above what current hosts advertise.
>=20
> Fixes: be0cf6ca301c ("scsi: storvsc: Set the tablesize based on the infor=
mation given by the host")
> Fixes: 1d3e0980782f ("scsi: storvsc: Correct reporting of Hyper-V I/O siz=
e limits")
> Cc: stable@vger.kernel.org
> Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
> Co-developed-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
> ---
>  drivers/hv/channel.c       | 28 ++++++++++++++++++++++++----
>  drivers/scsi/storvsc_drv.c | 13 +++++++++++++
>  include/linux/hyperv.h     |  6 ++++++
>  3 files changed, 43 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
> index 6821f225248b..762e2a07342b 100644
> --- a/drivers/hv/channel.c
> +++ b/drivers/hv/channel.c
> @@ -19,6 +19,7 @@
>  #include <linux/interrupt.h>
>  #include <linux/set_memory.h>
>  #include <linux/export.h>
> +#include <linux/overflow.h>
>  #include <asm/page.h>
>  #include <asm/mshyperv.h>
>=20
> @@ -1026,6 +1027,18 @@ void vmbus_close(struct vmbus_channel *channel)
>  }
>  EXPORT_SYMBOL_GPL(vmbus_close);
>=20
> +static int vmbus_calc_packetlen(u32 hdr_len, u32 data_len, u32 *packetle=
n,
> +				u32 *packetlen_aligned)
> +{
> +	if (check_add_overflow(hdr_len, data_len, packetlen) ||
> +	    *packetlen > VMBUS_MAX_PACKET_LEN)
> +		return -EINVAL;
> +
> +	/* The limit is 8-byte aligned, so rounding up stays within it. */
> +	*packetlen_aligned =3D ALIGN(*packetlen, sizeof(u64));
> +	return 0;
> +}
> +
>  /**
>   * vmbus_sendpacket_getid() - Send the specified buffer on the given cha=
nnel
>   * @channel: Pointer to vmbus_channel structure
> @@ -1048,12 +1061,16 @@ int vmbus_sendpacket_getid(struct vmbus_channel
> *channel, void *buffer,
>  			   enum vmbus_packet_type type, u32 flags)
>  {
>  	struct vmpacket_descriptor desc;
> -	u32 packetlen =3D sizeof(struct vmpacket_descriptor) + bufferlen;
> -	u32 packetlen_aligned =3D ALIGN(packetlen, sizeof(u64));
> +	u32 packetlen, packetlen_aligned;
>  	struct kvec bufferlist[3];
>  	u64 aligned_data =3D 0;
>  	int num_vecs =3D ((bufferlen !=3D 0) ? 3 : 1);
> +	int ret;
>=20
> +	ret =3D vmbus_calc_packetlen(sizeof(desc), bufferlen, &packetlen,
> +				   &packetlen_aligned);
> +	if (ret)
> +		return ret;
>=20
>  	/* Setup the descriptor */
>  	desc.type =3D type; /* VmbusPacketTypeDataInBand; */
> @@ -1113,9 +1130,12 @@ int vmbus_sendpacket_mpb_desc(struct vmbus_channel
> *channel,
>  	u32 packetlen_aligned;
>  	struct kvec bufferlist[3];
>  	u64 aligned_data =3D 0;
> +	int ret;
>=20
> -	packetlen =3D desc_size + bufferlen;
> -	packetlen_aligned =3D ALIGN(packetlen, sizeof(u64));
> +	ret =3D vmbus_calc_packetlen(desc_size, bufferlen, &packetlen,
> +				   &packetlen_aligned);
> +	if (ret)
> +		return ret;
>=20
>  	/* Setup the descriptor */
>  	desc->type =3D VM_PKT_DATA_USING_GPA_DIRECT;
> diff --git a/drivers/scsi/storvsc_drv.c b/drivers/scsi/storvsc_drv.c
> index 58b6ae96d03f..3ee526788f7a 100644
> --- a/drivers/scsi/storvsc_drv.c
> +++ b/drivers/scsi/storvsc_drv.c
> @@ -390,6 +390,18 @@ static void storvsc_on_channel_callback(void *contex=
t);
>  #define STORVSC_MAX_PKT_SIZE (sizeof(struct vmpacket_descriptor) +\
>  			      sizeof(struct vstor_packet))
>=20
> +/*
> + * Each I/O request is sent as a single VMBus packet that holds the PFN
> + * array and a vstor_packet. Bound the transfer size so that the length
> + * of that packet does not exceed VMBUS_MAX_PACKET_LEN, allowing one
> + * extra PFN for a buffer that does not start on a page boundary.
> + */
> +#define STORVSC_MAX_PFN_COUNT ((VMBUS_MAX_PACKET_LEN -
> 	\
> +				sizeof(struct vmbus_packet_mpb_array) -	\
> +				sizeof(struct vstor_packet)) / sizeof(u64))
> +#define STORVSC_MAX_XFER_SIZE ((u32)((STORVSC_MAX_PFN_COUNT - 1) *	\
> +				     HV_HYP_PAGE_SIZE))
> +
>  struct storvsc_cmd_request {
>  	struct scsi_cmnd *cmd;
>=20
> @@ -2063,6 +2075,7 @@ static int storvsc_probe(struct hv_device *device,
>  	 * protecting it from any weird value.
>  	 */
>  	max_xfer_bytes =3D round_down(stor_device->max_transfer_bytes,
> HV_HYP_PAGE_SIZE);
> +	max_xfer_bytes =3D min(max_xfer_bytes, STORVSC_MAX_XFER_SIZE);
>  	if (is_fc)
>  		max_xfer_bytes =3D min(max_xfer_bytes, STORVSC_FC_MAX_XFER_SIZE);
>=20
> diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
> index a2b484679eb4..714f43c36703 100644
> --- a/include/linux/hyperv.h
> +++ b/include/linux/hyperv.h
> @@ -362,6 +362,12 @@ struct vmpacket_descriptor {
>  	u64 trans_id;
>  } __packed;
>=20
> +/*
> + * len8 holds the total packet length in 8-byte units, which bounds the
> + * size of a packet that can be sent on a VMBus channel.
> + */
> +#define VMBUS_MAX_PACKET_LEN	((u32)U16_MAX << 3)
> +
>  struct vmpacket_header {
>  	u32 prev_pkt_start_offset;
>  	struct vmpacket_descriptor descriptor;
> --
> 2.43.0
>=20

