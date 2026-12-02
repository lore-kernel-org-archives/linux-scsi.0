Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208282;
	b=TobwgQUuAaCjVwpxQKmDyoLytGIkw61x9GCIY3/ApG7QNjeTyLsE0RmAmcXh2+/+RY7b
	 byRlRBIUBkPDGu9FtV3HcMzTDobGwM2udGfbuEQJjmYXzBz8Vz7kum8CYlA7s4dPFcR7c
	 jDJQkWw8SW68TWqBYQ1Fqkb17J14bdMAVqNEDcrO/mNA30P/us7lV8AizP3RTKgbodgHw
	 sF8+yoiMhEEA4s0X0lEndQbKDO7PF68YJ1DGmEtMIjJlQQ4HNLXXWoROpO6pZhi3Fb5qx
	 ZJSbQ2wowhRNCnbE6EUUlMtICMiZ80mw4rfTlQOLAIPSxdxRLUEGZGwTQdMzAd8FjJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208282;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=kpFFNYM+JCmbzyHzbClWwIGAn7JjXT7+JjyCByY/XyU=;
	b=L08bJNsVwNtpr8ENtFD327cqXYTx7k7SShP6vPVJ53HuDLhYZHNQXPn9H6TMmJQbXHV2
	 ZH8HLLosrJY/hRrkwh24WrciKuM2HYpLMxYx/MHe6/8OeQCQ3WbKOJJi4UYgN9K/n77Yi
	 k0ZDgjXO+DGkcHoyykc0+WJkAUQqgKuLRWrrDq4U0j5HEcOHaEkr36BO85shvaK1WAcYY
	 astS0Zx9YB4l9+g5qLXOYl+wHMqAo5bi2wG2j6ChYuhrv7AVR6V2pAm+GMljzaNOglgVh
	 aaM8CBQN8SnkY1DvSMUAhCMsvCFkdHO618SkMGJD5H0bI8FSJ2E/uf2r5XX/ku+u17A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=VlQfBv+t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.76
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013076.outbound.protection.outlook.com [52.103.35.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DE8606A68B;
	Wed,  2 Dec 2026 10:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DE8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=VlQfBv+t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W9IgEi0bNpSBLX5YxUCSvI6+MBCq3QyscL7ESIUV21L/HoW2Gz7SBxppvJjaaUVkdE1HEfj8vrT7ffy/aP94X/zkj9sEfVuWJnB6Hz6XljVGL3psvZycD2skSr4a07yEru0pOWenLxUyX10sFQTRywoF5BCCxvSlpre+9YZy8ypFWnzHLSlSCVNoNDeyTrwsJ3x9ktB5/6hDj0xDE/yCmSAabH696e5KTU1b77/YuF+jMcwtLgmjdFHNIRbYmFmfzvHHLe1D1jtnV1DtvsJrG2BQma5nV4N4AB5JX9XGGdZSTlVmdbgwnIuc/yO6oEQIwqIOe4o+fMUw2eC/fEPq4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kpFFNYM+JCmbzyHzbClWwIGAn7JjXT7+JjyCByY/XyU=;
 b=e/XnpWbLg16P3x1tyEE3YKb4tFMPmoJnhMFgRUtS2rBQsJ6Fg0rA4aYOVIQBweDoUtEqh7Me+6LEX+kbCNnqp0y9neAbY14XTtbTWcVLFCfc9cT9UTYoWSBmtxGPRIOPiKqEKTPNTStXpRj/8HWSHTbb5T5bBOXe83ascgNO2lUHUPkFvGA0HfR2anK3wXASVxNSz2I+5kQk3BNOJqzvw2CbOtJVHEMtjtOh7BO/dQIjq5RUeqlk4pD0cZ7k+O1FcYTQ9BiUbtPtmQwQIdSzXHK2oLAsxQzQigXo+scb4QRI7fX5fU0IJeGPP1WnLXTR1Gxn0k+TXBxTepA3BqhLbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kpFFNYM+JCmbzyHzbClWwIGAn7JjXT7+JjyCByY/XyU=;
 b=VlQfBv+tXHGfWb9AMTqp41N6Td4h/mU8SiDUZ5abMN07RIQlIvMX+w7KWTJdi82hsG4vx/FipsUZkcv4pf8FDrJxDYZgKfOO410gT4jCKnGywsy4ATsHWoDMstFZzFIEzs1bk7v8niOxjeNuM/Q02gzBkfWtvUOO7J23PQVYo9uG1HhLSjVdE7JrkhAmDEiw9W/MqJBntkt0qGb/Psj/1SyYdFzjlynhfaYMgpoBZiCWlKP23GmJtualOXiJDGqr6obcBHeQbI7TWeFJZLna7Dp2oq2fJLG9K62TuON5iYYqLL3zuvTJpT/LuFmmQ74G6ANRzHJ2CQG+6eEkeNKdvQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by PA1P194MB2283.EURP194.PROD.OUTLOOK.COM (2603:10a6:102:452::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:44:39 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 10:44:39 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
CC: Carlos Bilbao <carlos.bilbao@kernel.org>, Dmitry Bogdanov
	<d.bogdanov@yadro.com>, "Martin K. Petersen" <martin.petersen@oracle.com>,
	"target-devel@vger.kernel.org" <target-devel@vger.kernel.org>,
	"linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>
Subject: Request: 2f3835771dff ("scsi: target: iscsi: reject invalid size
 Extended CDB AHS") for 6.12.y and 6.18.y
Thread-Topic: Request: 2f3835771dff ("scsi: target: iscsi: reject invalid size
 Extended CDB AHS") for 6.12.y and 6.18.y
Thread-Index: AQHdgkohaqH/Mnznl0mW2SltLen1Mw==
Date: Wed, 2 Dec 2026 10:44:39 +0000
Message-ID:
 <DU4P194MB2971C69E19F58BC6E04576E9A74C2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|PA1P194MB2283:EE_
x-ms-office365-filtering-correlation-id: caf8c34d-79a2-48d8-8b0c-08df50614401
x-microsoft-antispam:
 BCL:0;ARA:14566002|22141099003|19110799012|8060799015|8062599012|38102599003|24021099003|39105399006|25010399006|55001999006|37011999003|24121999003|22091999003|25031999004|12121999013|15080799012|4140399003|31061999003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?CaNsUd8IptuaVrtGcvew7fPkmBuIjWPW4le7kH9FwD/ib34GTLX20PcqTRVu?=
 =?us-ascii?Q?vTeNgyhnZBjKbilaY+8zCET+cyIhbYK7yPI3VuC3TlCDE863Ka6GOV2A4ca4?=
 =?us-ascii?Q?XLZV7jZggN3ORr+bshBNmoDvAwlkhSBx/akTLBKsUtmUd/+2sbYrxgwhJPDg?=
 =?us-ascii?Q?TKWnRKjB/RhAXSzwpE5TS11kl86sZWU1DuKATK+SFNhoe8EbT1SU/ZWh4oPD?=
 =?us-ascii?Q?PzhaL2xu/bqQTARvptQH7uftIxa/nG4er5DG2tsrAwydHDO0ixA/LzpoYUrb?=
 =?us-ascii?Q?bnx2AJvF1frLGU3iByqSLT6K9MXpFlMk+N+zEBJiQ+R2uPKURlM8NHyErOYH?=
 =?us-ascii?Q?bG7GqhJKxWB7aSw1/K1KpIbCwKxfCIRHSAnJ0zfly2ckEfB4sRLX3m5Wv4lx?=
 =?us-ascii?Q?PnnVz3fbqAk1peF8t/AHG6QwZ7XoesXkiIBoFQyUYRqgayM8F01+lKxNFf2y?=
 =?us-ascii?Q?TylqkiIJFZTbyhDdLF2kYF67X02aGlJ58HcnS+V25Vqkk0WMyQXG5yT31d0F?=
 =?us-ascii?Q?/mT2bcI0qO1KJf+ViprVBEUm7XDNN/yme4bP91gbO5Tl5jr0nNO5ZDt5bTkc?=
 =?us-ascii?Q?sZyM/Uxd+Ru5QkTJPIxCjPZFGmmwaJ37Ez//wIMjLZ+JxF9gwHJCx3sEhGZw?=
 =?us-ascii?Q?XN/v/KR5j5RzwWFRztR2YWXhpyk9exbyI0cC1HPt8ynB/R/gXBd3tnqhKSTr?=
 =?us-ascii?Q?RYnwYAfjzbdrDCVtsQFKNYSqHQkcb051ai/VWtUjdTZODEHhpDaj7BY0OZC2?=
 =?us-ascii?Q?doVVbXdZA3HU1BkXmAee3MztvZPQkuSGLFBXxoO5g8dCSN+iZAXE0SMtFrML?=
 =?us-ascii?Q?jvOyMc6fhnYaRgN9QBp5945aGMRQE/psjgnXln6Zz8vuwyc9LsQE2fv/Gpk4?=
 =?us-ascii?Q?aq/N3RvSV3uagboXwu2cgTV7zcOQOTTmIUITfF8eIx0yc5ExnmcnGko6DEHh?=
 =?us-ascii?Q?fM74jpb7bsEdxFhyr5cujFb3S/zbU4xi2MdWPs1pcpOJV7WQ8fM1sMnaQo4O?=
 =?us-ascii?Q?fHNy4d0Npu5aYLPCeeHYiIdb3c/29Xk9yiP26afR1nuGl+YWuk/zMdA3Rrzj?=
 =?us-ascii?Q?LuMi6kfMoUB3IV6Vw6Stf4PWFHp7Qx39jUYSW4eoF96J2HamqQamgBgxkojo?=
 =?us-ascii?Q?OQ71EZAQP8en41JqunJ++pdAsNJepHSULI0EJcVNL4AKEcbp2Cj1+9cG20bn?=
 =?us-ascii?Q?7w+9Qh2GDcihI60p?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?g/HS3uhbza/1VCX/1N9KmOiaLcsCqT+O+Ob/yioN0Q7yJRfjKX+6tP80FjWo?=
 =?us-ascii?Q?x5RgW4YDRJigui7RJ3WSF35TGbgLJfKe0DY6cygLPqKq4b84UyMdW9RGATgR?=
 =?us-ascii?Q?xO1Xw60fJDKtv/IEi+gacC3EAAnH9f6JakcTPh76354CyZM/86+s/XZP8BqN?=
 =?us-ascii?Q?ZgiIsSK29BlvvsU0gz4KH/4AtO3nYTFEQwJS+gE/FMrroBS+7wDGZ5hUmV6V?=
 =?us-ascii?Q?vBBHEH7iL/D+8ftFFLXLYLx6bfjAcBDF58B0C1bTOs5261iOg7S0oe9rDijW?=
 =?us-ascii?Q?1vkcWDjgbmBDEsJh1nYZBWnYK5cyuGgrzpEHYcnnwho546TCi4F0CMyZ98Wh?=
 =?us-ascii?Q?t6O7+BBOP/qjyrJreekGgv5AXTeGw+Ep3FBDgkOaczdPdeOZijHlKhTYWyo1?=
 =?us-ascii?Q?3hGkVRcn++3dk/pr+0Zw6JVxIbxi2GihozqVIrPfjLKPh1JuGj1Do8m35YFH?=
 =?us-ascii?Q?8wjdZVeA3IIuP4qKgkyDv7iQsWcWYTQj1V0uY5x6Bd1A5ZjH+gmc6kfmwdPl?=
 =?us-ascii?Q?lhN0RnVvYAQrQaSYxApWJo18WVjBhQVdGX7kciaxfLRYwRe8JX1cFW/MoVcO?=
 =?us-ascii?Q?6h42opJRBtnVa7HpjZjFWPZMRKuqTN/E+gS3WlPWFcgn71LRlI1hhCDD7hH3?=
 =?us-ascii?Q?qcfp9iwmhF9pNHhqThwEcFdErS+R9r8D8mWJr0eD85QcNkwEmFhCXQmNY84D?=
 =?us-ascii?Q?S2XoLe2w4rBxb2x/0MPEgGTEbaSXIu4Ix1GAMOAnUwC5M+/ufifE1jMKmmPC?=
 =?us-ascii?Q?RZ+FZnptctDUPcLrMTum9CJJ/kZv4ceIL+YKNybuVT/rU8kjS9nHypIPeKmW?=
 =?us-ascii?Q?7KUfQEErrRnxv1YngBSvj8lTvV+v/55u0BnSFdmDx0uI7QLeGq6bT6uJMNoz?=
 =?us-ascii?Q?9PLfXxMaZYa6jPe16CMztbhO1EidBICjvaeU9t846h5uw3yapXRDy9j0i0gX?=
 =?us-ascii?Q?WYmkIc9SX9tzqO2YtGYyhbZxUqUhl14q5oNVE0JheLgD6cEUVy1fsvXUq7oZ?=
 =?us-ascii?Q?X9XvnS1gwElVPRpfpSp4IkmTx5tYj6Q2gUPVRdKWJkzpZdRdmKK5G/eakEkq?=
 =?us-ascii?Q?wReNJnkiqiiBpe1BhUfynr9sYuU2Lka7H+GJrj7yHD/JJHK25JrSddj327/w?=
 =?us-ascii?Q?/rzTyogeYlWqleqRDTUweCemo2HyEt4cdB8uPVwxS4Z0fexXBmJP94ovn3CZ?=
 =?us-ascii?Q?V1+OQF+y5W/uAZWSKOHyQek+8c2695HGa9E/9QjPgfzu/RfLy+SleX9ZOjrF?=
 =?us-ascii?Q?qWsCSQMd+g8CtJg5X02kofk/Sin9DHXOGDLPVhvkHLJTc4L2HGPP0nLtwvp1?=
 =?us-ascii?Q?zFdpAbhv1LdiYE/hBZ+6AzFuG+Rv4+5A+NsOkmBiSluh2B0O+IWHzf9aXEWe?=
 =?us-ascii?Q?+1Kh1QisUmqOr2uV9BMfbQB5lhTZ?=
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
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: caf8c34d-79a2-48d8-8b0c-08df50614401
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:44:39.2314
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P194MB2283

Hello,=0A=
=0A=
Please consider 2f3835771dff ("scsi: target: iscsi: reject invalid size=0A=
Extended CDB AHS") for 6.12.y and 6.18.y. It is in mainline since v7.1-rc3 =
and=0A=
reached 7.3.y by inheritance, but it carries no Cc: stable and is absent fr=
om=0A=
6.12.120 and 6.18.66. It applies cleanly to both branches (git apply --chec=
k).=0A=
=0A=
Without it, a zero-length Extended CDB AHS makes iscsit_setup_scsi_cmd()=0A=
allocate 15 bytes and copy 16, and compute an ahslength - 1 copy length of=
=0A=
SIZE_MAX. I reproduced a host panic from one unauthenticated PDU on a targe=
t=0A=
without CHAP (Ubuntu 7.0 kernels; panic_on_oops=3D1, oops otherwise):=0A=
=0A=
  memcpy: detected buffer overflow: 16 byte write of buffer size 15=0A=
  __fortify_panic <- iscsit_setup_scsi_cmd.cold+0x1a5 [iscsi_target_mod]=0A=
=0A=
Thank you,=0A=
James Sawyer=0A=
