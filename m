Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533065;
	b=OFuopuFFx5ZsTT2q8yWiHctdO43IPSim9uvjCflZDd/rP2DO9N5zSfdKg8P6z/G2O70R
	 VVQlTlSDU5biifVZ53Y+rWu7o4ebElgoSme+1xOdAgXX3JHC2VObXEIUaRDw2VzfNVniL
	 wjLn2x5UiZxBf7IPsXnIU96bk0Xo5BOz72O/E6RHe/jwgbHK79ozT1nvke7Yg1jt1PsLR
	 UYJQFZkWoHnzeZRj0DJXUFzbQEMqs1euMG0adnFNNRy379ct4RngSbYqQTp79DJJSPUUE
	 cvhPLfkGpqCPDBWeL7qhLH2kAHslJE3fGkIZlq6D+ldeVwO2ZTIdoa+8ax1elIe9EYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533065;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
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
	bh=39Vur/Sgq4PFHrWdoQLRqSfMUbjiWqCoUCWSVRX8p04=;
	b=GtzYYbEEzQZAdFRio1r8konq1XQGI/eXxNRVPGhAVU1GnbsWyPepdJaDyoDN5wpFzGqH
	 TQFoxRU8x7aJJoOoFphmjnYIEpmvd0POPKwGskQHQQBINuvnaytZ7PYeI5GVq/09kUPG9
	 bvUESV6lGnaFF1GoYzvOzlhPuGpBqxoZtwqmSK0zj29WIfoOJsDfCdU+waH7mFnAPptBb
	 IQXXSXNshkX2Mq0dR6RMDyM0ZDmqeDtQa6DY9X2AN1tzfAYW87MCBq2dgQsbpfbgGbUC7
	 mb8Qh7hUFm8wM2PKwpNCyB1LCXq619sg3I3W0wPNpR4mfjK8WtvZiTrMvJyRWuJZ1yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dEpzUtMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.27
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011027.outbound.protection.outlook.com [52.103.14.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A458F606A31D;
	Thu, 17 Dec 2026 18:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A458F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dEpzUtMA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EJrek+0iKw/yXdux0PcP+/YYFyN8HSLv0X1sFW295k7uy4F8As0C9u2WaeRfsmEIJKy5BKKauv0uRuMYgTbr/UZ3zpgLghjdPOw15iQ4qV3L5X879umPmdDfq8kpyKHniOfX1Eq6aEm09FvCC6YuQo36uLzJbgwZRUw45bdI5tpgi3G4bgaZVfkvMUQeFpbcsK64BUvYECZnTqdFq526U+WnSY0lH1MxaLsSm5JSVVdAK2bAYIXMS1zHTUqkd0heJ1c2f74kLcNrvHMchaTQqnv2VVsdDet66EsfxXxRL5nGT3A2NIUFjq0HNvvJFkG2cIuC5WV9Pr/KJr5i41Y63w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=39Vur/Sgq4PFHrWdoQLRqSfMUbjiWqCoUCWSVRX8p04=;
 b=byaittf5C7qdUCpU6XHM50t5ujaHSaGOn/Pbqtx4E5W6sxuzKQjRvLqzJbHbPNzqt0EAo0WQ7cY353wnOy8HZyZ4/gaTYqTIdx0ZCzVuRhYSxmNXtVnIui2Vng9feWX82HhTKV2ny/w3qHk4oJxrAGiR026jnoRJFWKOcXOcT4QezmXVxbk0KmJCk6eJh2dwnUTaQiGxLrN8iPRANmRe/ZuR6LlOQATIQPotZmNLrQOrWhgKsDTydxcPRtr3kf6hydOzpsa9ETqU165tP78v0qoOzxjd820hjSBTNcDnKcZuvGJ3JCXal3134PQBzHsyU/8btTHygNLB6J/phERPTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=39Vur/Sgq4PFHrWdoQLRqSfMUbjiWqCoUCWSVRX8p04=;
 b=dEpzUtMAow2qf36W+dQCRZTlWHG3OOIARJANoIfuvPWOMTRcIIOHH7Bs6Qu0RwO6oDTiLTtdtJ8pdH50eN7/y7K8ltnFsVT3rsTcENHMWkpboO/vaR9JhastZfcH7qxsqhPB4UqS6l585n6UseTO+M0I9mdrKiTpo6Y1+UYBGa3BtqLEO+6i1y5SfGXEkrATgy0ZUd/UWGYZ16RJWWEFV4SZtwdtTqpX7Wk25BWdnwWqtfSUaHN2MOGQ0ZYFeYcBx+IaZ+5SFd3YtYpUI1yHZCLPZRlDvVnLyBmp6w/cIUl1mDHkizmPAXeBEmuWNkg2gHekrlZfLn05eeQbYnz/mw==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by PH0PR02MB7382.namprd02.prod.outlook.com (2603:10b6:510:19::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 18:44:21 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 18:44:21 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Shradha Gupta <shradhagupta@linux.microsoft.com>
CC: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>, "James E.J. Bottomley"
	<James.Bottomley@hansenpartnership.com>, "Martin K. Petersen"
	<martin.petersen@oracle.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-scsi@vger.kernel.org"
	<linux-scsi@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, Saurabh Sengar <ssengar@linux.microsoft.com>, Naman
 Jain <namjain@linux.microsoft.com>, Erni Sri Satya Vennela
	<ernis@linux.microsoft.com>
Subject: RE: [PATCH 2/2] Drivers: hv: vmbus: Reject oversized packets and cap
 storvsc transfers
Thread-Topic: [PATCH 2/2] Drivers: hv: vmbus: Reject oversized packets and cap
 storvsc transfers
Thread-Index: AQHdhtstgk5s+QGp60+e+yFlpH9G3bdWtjdQgAh+B4CAAmkkAA==
Date: Thu, 17 Dec 2026 18:44:21 +0000
Message-ID:
 <MN2PR02MB6863D1A87C78517B319CA7A8D45D2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
 <20261208061254.755309-1-shradhagupta@linux.microsoft.com>
 <MN2PR02MB6863B3F4176D71F691D0EC6BD4542@MN2PR02MB6863.namprd02.prod.outlook.com>
 <ayImA5v6wigpvXcK@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
In-Reply-To:
 <ayImA5v6wigpvXcK@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|PH0PR02MB7382:EE_
x-ms-office365-filtering-correlation-id: b3f1ca2f-2b2c-4fb5-2a7f-08df5c6dc3c6
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|24021099003|25010399006|51005399006|8062599012|8060799015|37011999003|19110799012|31061999003|12121999013|15080799012|13091999003|40105399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?YzMzVE41TVR4L1hXUEg3U0lqRTlIaHA2TkRXQ2pad3pjVllyenJ6SVdxOHdJ?=
 =?utf-8?B?NlJVdUpGcUZtZmZYbDFDZUhNVlBsRmk5b3NUTjhhNkFHaHk2RmM5cEVzWjdh?=
 =?utf-8?B?UU5KN3dGTjNWeG5PNzB1RHF3RXZGZ1VUUjNKSjBzRUhiSy9yV29TcDV5VE9y?=
 =?utf-8?B?ZFYxUm9iTy9ZWG8yZFNMTEZKVjB0UWhCTXc1WGxQaHFrTTBVSEZkMEgwdkVw?=
 =?utf-8?B?ZEdMY1YrRCtQYXAwdXh1Z1kzZHhFUWhDWUZNdGVKMUZYTFhrYWVBWGlSaldk?=
 =?utf-8?B?U25jL1lZMFI5Z0hGRlI0aHZBQTlncXE5TzU4UkVnRktXRkVGK2hiQTZ1M3p5?=
 =?utf-8?B?Nk4xYkN6aU00d0s2S01XNFg5WS8wWjkyUzY4TnV0RUJVS1FQOGhmVmVyUm1E?=
 =?utf-8?B?aUp0VjNOMnBuc1U5NHk4TjU0R1JqejFVTHcwdjNvbjVkc0tDN0prVmg0bVlG?=
 =?utf-8?B?TE5SMFpGOXdNWUF6ekRTcHVrblJLWXJoSmd6bk1yek81TDZLUEYrU3kwWUh4?=
 =?utf-8?B?Qk5CR2gxM0FvV1F2c1VURDNaMzA2VklvSUtWZCtYMUF2R0plVHdoYWw0SjRm?=
 =?utf-8?B?NEFkSHhjWXE1bmFjZnBOcTFOZnNWZlMyVzIxYTVrSGJKcFNOVkVtUWYzL3Bh?=
 =?utf-8?B?bWJQU0dvUHNJTnhTdTBiaUk1WlA0bUx1L21QOGRjU1lVd3ZuWVgzaTI5TjZK?=
 =?utf-8?B?bWMxVzlpM2NFYXh3dXAydE5qWnpDRlFqMjI3VElSUWZoeUY3UndQWUFZQzNv?=
 =?utf-8?B?TG84dTBGVVJ6ZFdFbnJtL1BCSSs4ZDA3MkRzVFFqc3AzV1BYQ1M5WHJPVWFX?=
 =?utf-8?B?b1A5NkhGTEVlNm1RYnN6UTJ3dWIvb21tUVVVOG1sK0hZSTZNMVlFYTZCOGRG?=
 =?utf-8?B?MHpWQ1pTOVlCSUF5ZXRmOEorQzlLK1pJMzVITTk4cGdoSllNR1E1VGZDVHNa?=
 =?utf-8?B?Q1lmOGIxR0pNNkdlNlVsREdHbFZTVW5YRmRpSTlzelBnaFUyWE9HMzBKQ3BF?=
 =?utf-8?B?TE1wN2Nwa3NrWXFkRFlpRkVocEo0Nm83bW93OFhjUGh4Y0dQNU5rWkNaMFl1?=
 =?utf-8?B?Zk80VzJmb21INCtoMzVTQm80UTZac3IydWNGVFpiK2JITjRWN1luSTI1SDFI?=
 =?utf-8?B?UldUQm9iVFBJZDlIUElJRkEzaGtaNXBvZE51YWVUMHFDNUprUk05Q2VJR29t?=
 =?utf-8?B?SE5qV1JzRWZOcWRlMngwOWtHOHJJZUdhSERkTHNTeUlVTFovcC9uZTdFMFF4?=
 =?utf-8?B?TmQxa3dKdzhFSXhrUkV4YVI1bWlEcTBtUjk5NDFIajczaXJnRElNWUgwVXB4?=
 =?utf-8?B?WjVwNTU0ZzJtQktjTWdla2JEWDhtbVd1Q2hOeEVSM0I4ZXBWR0dDYTEzcXRW?=
 =?utf-8?B?V21sbWd4RUQ4R3BBdlFRODRZWmFVT2U2bWIyYU9FRSs2cUo0QmhjS3lNRXhG?=
 =?utf-8?Q?fSaMVnu4?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?djNucC9GMDVqRXRUb0FEZGhCN3Ayb0tzR3l3UmVoRlpEcHp0NDZmenUzSHlq?=
 =?utf-8?B?dk00UjY0WlNqbWNoZnJicUhIWEN0TlBxd1llTUVZQkpraGR5RmEzcXo4SWR4?=
 =?utf-8?B?VS93M2FvRU1KdjRQMHd2VmVEWlo5T0VGdWVGdjh6biszVUtZenFhUVpIUTVK?=
 =?utf-8?B?UG9YNE1GR2VzKzZHOGJMU2pnUEZraEkxcFp6bGFvcnlXbWQ5VE5Gdm5wMWt3?=
 =?utf-8?B?N2RqbEVGcjR3Uk5XZzBtMjZLMmRHKzI2Y0RnVnU2b3ppdW9FTURQeG1vT2xl?=
 =?utf-8?B?eDlHUXRNanZuNkdhUncxdW1yeE1oaDBmZDNPY0FFUUJmd25ncGE5Y3ZMNWFi?=
 =?utf-8?B?bjNLYVg0NlpON00wUmsvOVQra0ltMWdnZVNsWkNwUkJLWFdsSlRxTEtJbmNL?=
 =?utf-8?B?ekV2UVFOL2UwcUtpeTErZzVnUDZ1aDh2d2hNU1l2Z1ZXUm5Fc0V6WFJWL1Nh?=
 =?utf-8?B?S3EzUElDTk1tOTB4L2w5R0RoZzVWSWllZ3BybG5CcjBCNXpCUmxtQkFuYWxM?=
 =?utf-8?B?N0hUTGZaMG5YYTJnaWttQncrVzhIV0tLYTNkODA5TTZHeGhLQzI5SjQ0TWdv?=
 =?utf-8?B?VmZ0cWYxNXVjdVBYVDRKWUhTVGs0NklPcWZDSGxiMUVKZWpTU2U0amRVZVhG?=
 =?utf-8?B?YnZZc2FyY0Q3dk9ZUkdCZjdUdFNDTHF5bGU1VFpxYWVURyt0NUFCMjYxL3pS?=
 =?utf-8?B?RHhBUk1CeWdyMnBTdy9adW9ncFo3M1pudXlvL3VnRW0zUVA5b1RHaUFDMWJR?=
 =?utf-8?B?cFQ1T1pxeWZways5K0FrS0dBUk5LZ25PaWZVVjZ5QU42RnJ4cmJ4a3RPRWF6?=
 =?utf-8?B?c1djcWZ2ZVRnelhpeHJqVWdwcnkxZTdsbGNaaXlIbmRETWhZRFVvMlo1Wi94?=
 =?utf-8?B?OVJRMmhRSGpRbEZObXBIMFJrR0NyQ0FoK0xock5uWWFBZWZPckZBZWxZOTln?=
 =?utf-8?B?L2hZbGdXWG9aY3E5S3AxcTJLNUZFeWN4MVZmeDlMZGZHU0QwZHdwSDM4NnRm?=
 =?utf-8?B?K09nczR5WHY5RVJGODNlYldkcVZPSUhmemdxUTNPczdqd21XOGRGUTRKazlh?=
 =?utf-8?B?a0pXZVZEVkZpQVVHTWxMZHFrbzJKcDJOK0V1Tnl3NFE5bTRWZGh3V2MzTmVu?=
 =?utf-8?B?T3l0clkvWFI4b2JkNzF2bVdlK2N6dWhGVXlSdGcwTVFHMm5hTVRVV1pXK25p?=
 =?utf-8?B?eStUL1dUamJYb0gxVy80M01ZTGRmRVBOSEVnaGZMK0F4TUlodm9zaGdZQUhz?=
 =?utf-8?B?QXdobU01NGp4YzhQVWZNdkZpOGdCSFhqSUdmNzNLRHNSWjlWRVllazg2MTMv?=
 =?utf-8?B?SzEyODBETHpXN0lWQ2pSZ2xra0hORDF1aEo0Q3p3akdpeUxENmVlSTk0NERq?=
 =?utf-8?B?Q1BxOFBsNXJUWnNqNlhLZ2VqU3FlaCsyd294M20vanFnaU4xSkN2cW1HakY4?=
 =?utf-8?B?Z3R3cXNUcWxCcjIxNTF6SHRUVFhTMmlrYU13NmxsWHFpUFZ2Tlg4ZWtZR3Bp?=
 =?utf-8?B?YUp4NXhNUjBud01rTVlKbzRkL2phejVmOUxkS0pibHh4QjJ0bENtV3lSYnQ5?=
 =?utf-8?B?R0M3WkVQemZuSWwvQnBYY2tPR3pISXRiR0ZkRHFXejA2S0NCcXN6VmQxeFJY?=
 =?utf-8?B?QmJDM1Q3RkJDZlphV0ovS01RQmZLSGtGdXppRjM4LzdJVGlkYUxnQU5mZFRI?=
 =?utf-8?B?ZVRWQmc5Vk85cE1YbzljRTArN05XZ2prNDA0TDJXSWxSRWJEenNzTExhVW5o?=
 =?utf-8?B?R3QzL0NoM1locEdqOGJ4d3B4aXJvQzEwUzhvWW1hemFuWVlNREkzU3diQTBs?=
 =?utf-8?Q?Ku7fFa7Bi5ZP0Ob795LoZnFi/3aogRF06Ik4Y=3D?=
Content-Type: text/plain; charset="utf-8"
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
X-MS-Exchange-CrossTenant-AuthSource: MN2PR02MB6863.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: b3f1ca2f-2b2c-4fb5-2a7f-08df5c6dc3c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 18:44:21.5318
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7382

RnJvbTogU2hyYWRoYSBHdXB0YSA8c2hyYWRoYWd1cHRhQGxpbnV4Lm1pY3Jvc29mdC5jb20+IFNl
bnQ6IFR1ZXNkYXksIERlY2VtYmVyIDE1LCAyMDI2IDk6NDggUE0NCj4gDQo+IE9uIFRodSwgRGVj
IDEwLCAyMDI2IGF0IDA4OjA2OjM5UE0gKzAwMDAsIE1pY2hhZWwgS2VsbGV5IHdyb3RlOg0KPiA+
IEZyb206IFNocmFkaGEgR3VwdGEgPHNocmFkaGFndXB0YUBsaW51eC5taWNyb3NvZnQuY29tPiBT
ZW50OiBNb25kYXksDQo+IERlY2VtYmVyIDcsIDIwMjYgMTA6MTMgUE0NCj4gPiA+DQo+ID4gPiBB
IFZNQnVzIHBhY2tldCBkZXNjcmlwdG9yIHN0b3JlcyB0aGUgcGFja2V0IGxlbmd0aCBpbiA4LWJ5
dGUgdW5pdHMgaW4gYQ0KPiA+ID4gMTYtYml0IGZpZWxkLCBsaW1pdGluZyBhIHBhY2tldCB0byA1
MjQyODAgYnl0ZXMuDQo+ID4gPiB2bWJ1c19zZW5kcGFja2V0X2dldGlkKCkgYW5kIHZtYnVzX3Nl
bmRwYWNrZXRfbXBiX2Rlc2MoKSBjaGVjayBuZWl0aGVyDQo+ID4gPiB0aGUgdTMyIGxlbmd0aCBj
YWxjdWxhdGlvbiBub3IgdGhpcyBsaW1pdCwgc28gYW4gb3ZlcnNpemVkIHBhY2tldCBpcw0KPiA+
ID4gd3JpdHRlbiB0byB0aGUgcmluZyB3aXRoIGEgdHJ1bmNhdGVkIGxlbmd0aC4NCj4gPg0KPiA+
IFNhbWUgZGlzY3Vzc2lvbiBmcm9tIFBhdGNoIDEgb2YgdGhlIHNlcmllcyBhcHBsaWVzIHRvIHRo
ZSBhYm92ZQ0KPiA+IHBhcmFncmFwaC4NCj4gPg0KPiA+ID4NCj4gPiA+IHN0b3J2c2MgY2FuIGJ1
aWxkIHN1Y2ggcGFja2V0cy4gU2luY2UgY29tbWl0IDFkM2UwOTgwNzgyZiAoInNjc2k6DQo+ID4g
PiBzdG9ydnNjOiBDb3JyZWN0IHJlcG9ydGluZyBvZiBIeXBlci1WIEkvTyBzaXplIGxpbWl0cyIp
LCBtYXhfc2VjdG9ycw0KPiA+ID4gZm9sbG93cyB0aGUgaG9zdCdzIG1heF90cmFuc2Zlcl9ieXRl
cywgYW5kIGVhY2ggcmVxdWVzdCBjYXJyaWVzIG9uZSBQRk4NCj4gPiA+IHBlciBIeXBlci1WIHBh
Z2UgaW4gYSBzaW5nbGUgcGFja2V0LiBBIGhvc3QgbGltaXQgb2YgYWJvdXQgMjU2IE1pQiBvcg0K
PiA+ID4gbW9yZSB0aGVyZWZvcmUgYWxsb3dzIHBhY2tldHMgdGhhdCBkbyBub3QgZml0LiBUaGUg
ZGVyaXZlZCBzZ190YWJsZXNpemUsDQo+ID4gPiB1bmNoZWNrZWQgc2luY2UgY29tbWl0IGJlMGNm
NmNhMzAxYyAoInNjc2k6IHN0b3J2c2M6IFNldCB0aGUgdGFibGVzaXplDQo+ID4gPiBiYXNlZCBv
biB0aGUgaW5mb3JtYXRpb24gZ2l2ZW4gYnkgdGhlIGhvc3QiKSwgY2FuIGFsc28gb3ZlcmZsb3cg
aXRzDQo+ID4gPiAxNi1iaXQgZmllbGQuDQo+ID4NCj4gPiBJIGRvbid0IHRoaW5rIHRoaXMganVz
dGlmaWNhdGlvbiB3b3Jrcy4gRXZlbiBpZiBhIG1hbGljaW91cyBIeXBlci1WIGhvc3QNCj4gPiB3
ZXJlIHRvIHJldHVybiBhIHZlcnkgbGFyZ2UgYW5kIGJvZ3VzIG1heF90cmFuc2Zlcl9ieXRlcywg
dGhlIExpbnV4DQo+ID4gYmxvY2sgc3Vic3lzdGVtIGxpbWl0cyB0aGUgbWF4IHNpemUgb2YgYSBz
aW5nbGUgSS9PIHRvIDQgTWlCDQo+ID4gKEJMS19ERUZfTUFYX1NFQ1RPUlNfQ0FQKS4gc3RvcnZz
YyB3aWxsIG5ldmVyIHJlY2VpdmUgYW4gSS9PIHJlcXVlc3QNCj4gPiBleGNlZWRpbmcgdGhpcyBs
aW1pdC4gVGhlIGRpZmZlcmVuY2UgY2FuIGJlIHNlZW4gaW4gL3N5cy9ibG9jay9zZGEvcXVldWUN
Cj4gPiB3aGVyZSBtYXhfaHdfc2VjdG9yc19rYiBzaG93cyA4MTkyIGZvciBhIEh5cGVyLVYgU0NT
SSBkZXZpY2UsDQo+ID4gcmVmbGVjdGluZyBIeXBlci1WIHJlcG9ydGluZyBtYXhfdHJhbnNmZXJf
Ynl0ZXMgYXMgOCBNaUIuIEJ1dA0KPiA+IC9zeXMvYmxvY2svc2RhL3F1ZXVlL21heF9zZWN0b3Jz
X2tiIGlzIDQwOTYsIHJlZmxlY3RpbmcgdGhlDQo+ID4gdmFsdWUgb2YgQkxLX0RFRl9NQVhfU0VD
VE9SU19DQVAuIFRoZSBsYXR0ZXIgaXMgd2hhdA0KPiA+IGNvbnRyb2xzIHRoZSBtYXggSS9PIHJl
cXVlc3Qgc2l6ZS4gSXQgKmlzKiBwb3NzaWJsZSBmb3IgYSByb290DQo+ID4gdXNlciB0byB3cml0
ZSB0byAvc3lzL2Jsb2NrL3NkYS9xdWV1ZS9tYXhfc2VjdG9yc19rYiB0byBtYWtlDQo+ID4gdGhl
IGxpbWl0IGxhcmdlciwgYnV0IGNhcHBlZCBhdCBtYXhfaHdfc2VjdG9yc19rYiAod2hpY2ggaXMN
Cj4gPiByZWFkLW9ubHkpLiBCdXQgaWYgc29tZW9uZSBtYWtlcyBzdWNoIGEgY2hhbmdlLCB0aGV5
IHRha2UNCj4gPiB0aGUgcmlzayB0aGF0IHNvbWV0aGluZyBicmVha3MuDQo+ID4NCj4gPiBUaGVy
ZSdzIGEgc2ltaWxhciBsaW1pdCBvbiBzZ190YWJsZXNpemUgKFNHX01BWF9TRUdNRU5UUywgd2hp
Y2gNCj4gPiBpcyAyMDQ4KS4NCj4gPg0KPiA+IElmIHlvdSByZWFsbHkgd2FudCB0byBhZGQgYSBj
aGVjaywgbWF5YmUgaXQgd291bGQgYmUgc3VmZmljaWVudCB0byBkbw0KPiA+IGEgY29tcGlsZS10
aW1lIGFzc2VydCB0aGF0IEJMS19ERUZfTUFYX1NFQ1RPUlNfQ0FQIGlzIGxlc3MgdGhhbg0KPiA+
IFNUT1JWU0NfTUFYX1hGRVJfU0laRT8NCj4gPg0KPiA+IEFuZCBhZ2FpbiwgYmFja3BvcnRpbmcg
c2VlbXMgbGlrZSB1bm5lY2Vzc2FyeSBvdmVyaGVhZCBmb3INCj4gPiB0aGUgcGVvcGxlIHdobyBk
byB0aGUgYmFja3BvcnRzLg0KPiA+DQo+ID4gTWljaGFlbA0KPiA+DQo+IEhpIE1pY2hhZWwsDQo+
IA0KPiBUaGFua3MgZm9yIHBvaW50aW5nIHRoaXMgb3V0LiBJIGFncmVlIHRoYXQgdGhlIDQgTWlC
IGRlZmF1bHQgSS9PIHNpemUNCj4gbGltaXQgaXMgd2VsbCBiZWxvdyB3aGF0IHN0b3J2c2MgY2Fu
IGRlc2NyaWJlIGluIG9uZSBwYWNrZXQuIEEgbGFyZ2UNCj4gaG9zdC1hZHZlcnRpc2VkIG1heGlt
dW0gYWxvbmUgZG9lc27igJl0IG1lYW4gc3RvcnZzYyB3aWxsIHNlZSBhbiBvdmVyc2l6ZWQNCj4g
cmVxdWVzdC4gVGhpcyBpcyBwcmV2ZW50aXZlIGhhcmRlbmluZywgd2UgaGF2ZW7igJl0IG9ic2Vy
dmVkIHN1Y2ggYQ0KPiBmYWlsdXJlLg0KPiANCj4gSSBjb25zaWRlcmVkIHRoZSBjb21waWxlLXRp
bWUgYXNzZXJ0aW9uLiBJdCB3b3VsZCBjYXRjaCBhIGJsb2NrLWxheWVyDQo+IGRlZmF1bHQgdGhh
dCBleGNlZWRzIHN0b3J2c2PigJlzIGxpbWl0LCBidXQgaXQgd291bGRu4oCZdCBjb3ZlciBhIHJ1
bnRpbWUNCj4gaW5jcmVhc2UgdG8gbWF4X3NlY3RvcnNfa2Igb3IgY2hlY2sgcGFja2V0cyBmcm9t
IG90aGVyIFZNQnVzIGRyaXZlcnMuDQo+IEnigJlkIHByZWZlciB0byBjYXAgdGhlIHRyYW5zZmVy
IHNpemUgc3RvcnZzYyBhZHZlcnRpc2VzIHRvIHRoZSBibG9jaw0KPiBsYXllciBhbmQgY2hlY2sg
dGhlIGFjdHVhbCBwYWNrZXQgbGVuZ3RoIGluIFZNQnVzIGJlZm9yZSBlbmNvZGluZyBpdC4NCj4g
DQoNCk9LLiBJIGRvbid0IGZ1bmRhbWVudGFsbHkgb2JqZWN0IHRvIGRvaW5nIHRoZSBjaGVja3Mg
aW4gdGhlIGludGVyZXN0DQpvZiByb2J1c3RuZXNzLiBCdXQgdGhlIGNoYW5nZSBpc24ndCBzb2x2
aW5nIGFueSByZWFsIHByb2JsZW0sIGV2ZW4gaW4NCnRoZSBmYWNlIG9mIGEgbWFsaWNpb3VzIGh5
cGVydmlzb3IuIE9uIHRoZSBmbGlwIHNpZGUsIHRoZSBpc3N1ZSB0aGF0IFNhc2hpa28NCmZvdW5k
IHdoZXJlIGEgYmFkIHZhbHVlIGZyb20gSHlwZXItViBjb3VsZCByZXN1bHQgaW4gbWF4X3hmZXJf
Ynl0ZXMNCmJlaW5nIHplcm8gKmlzKiBwb3RlbnRpYWxseSBhIHJlYWwgcHJvYmxlbSB0aGF0IGEg
bWFsaWNpb3VzIGh5cGVydmlzb3INCnJ1bm5pbmcgYSBDb0NvIFZNIGNvdWxkIHRyeSB0byBleHBs
b2l0LiBUaGF0J3MgbW9yZSB1c2VmdWwgdG8gZml4Lg0KDQo+IEkgY2FuIGNsYXJpZnkgdGhlIHJh
dGlvbmFsZSBpbiB2MiBhbmQgdXBkYXRlIHN0b3J2c2MgdG8gY29tcGxldGUgdGhlDQo+IGNvbW1h
bmQgd2l0aCBhbiBlcnJvciBpZiBWTUJ1cyByZWplY3RzIHRoZSBwYWNrZXQgbGVuZ3RoIGJlZm9y
ZSBzZW5kaW5nDQo+IGl0Lg0KDQpUaGF0IHdvdWxkIGJlIGdvb2QuICBUaGFua3MuDQoNCk1pY2hh
ZWwNCg==
