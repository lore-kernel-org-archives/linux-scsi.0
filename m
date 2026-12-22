Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916303;
	b=0WjJPVGR0GenzG+fLGC9Eiur4XfXFHQlUFTDcMKtoruTkaSPdSXVFutc68tvnyNuyDmb
	 WUUS1MZK7FAzM51RR7FcAFZ1PukMyyvWUjbkMyxTIBCTdSN1DqzZCWROonOlzAeKoaaCi
	 /CoM1ufwd5VpyuS4Nt+KOZ9TywvJho9pPlaQbn51L9czK+EDuxE2zD67YWW2F/RhnenhR
	 0I/fVqHp2sxfiOuHpH5RR0vpbM+8ioKYYkLFcHBnL7zcHYUBEm3S0PCKkPYhMkpxOdKCE
	 ttMemJAuB1wByvkNdNFRRG2dL2K/K6OXsX3wehCv0tHZcQvKMtk4G2GH3ZDHYLg1Bkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916303;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=bHQs+JtLI4NpU4+WeHM19K2hSog49+4RyliFSx8XX8w=;
	b=BFfyc4rQ7c7MrR1+QY/s5UD2hgpuj1Y6UQXtmn2HgKywUpyttEnUIZweJ/9uHSAbYE0h
	 4jJcWhDPNYAuKhMbjVSxfkqeRCQCw1NRr4jpnOQIdiv4hmP5vDzybIS1PdJ8kEMoW2f7D
	 OJG5yK8WcXwpZYTm9QYllIDMKxmqosLGsnSuJ7mwdZM25NzKV16EKHRqwc10DplhWma1T
	 0/c2iM2rT1Mih6jK6qjK0iELfPwkjPigxR3RDWTCsfH75lEN4+I5d8swJL3g4bpNFyNOh
	 8tRC4PhDuFsO8m6GYp2xbmi2h1dJKvzoS9e0tq7BSk9nasAB4x9Xx7C3ePgHz7fMzhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z7VGXr9R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E629B606A31A;
	Tue, 22 Dec 2026 05:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E629B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z7VGXr9R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797916303; x=1829452303;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=bHQs+JtLI4NpU4+WeHM19K2hSog49+4RyliFSx8XX8w=;
  b=Z7VGXr9RxWtWQvn5CJgg5RK+Yw77+Xu+uOCAY5IMSETpRH202aBCK7J4
   pYpZZPAtpA+YEwa8jKo4m8ECw3FgINnswKHLdA/Sh0/TrkpP3lSGWoAx2
   VOObVPqcudq4sB3Ayy7mo2fJBbKZhm00AX4avuPiNv1/hQFp2/nfun8Ic
   xhMGPxOCXNFNxnVnCVBrWOhB7n7QK3F3GOnkfdPdWEVXuCq1CfRJkNK92
   3YcMQT7TUrguGrr0TVpJh5bmSGcJOfnYxtqiv5mF/7xxGwSK0ORWBMr1y
   PHWCuLaC9ziop8n7H5F8+XhWIOAiZf2F9PsQn1MOOY6SlJbuaCOrqgNMf
   A==;
X-CSE-ConnectionGUID: aTyLoytaR7iqn7gSnf355g==
X-CSE-MsgGUID: yzEr/RAFRu6y8/6eMwMAPA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6617638"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6617638"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:11:42 -0800
X-CSE-ConnectionGUID: UpS+urNES96xhZMm6oxGEQ==
X-CSE-MsgGUID: zgWLH4qHQgS6RRTOKHJ93w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19042291"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:11:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:11:40 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 21:11:40 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.1) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:11:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K1Ijpr/fO5ci6/uFaef/F5a/Bvb3ZSxCbmY+25RiKoDyD3pES2ZHH5mNAQlsMTM1wPhMoKh+3N3Jj+tQ2p4eVSZX8euWg5ZvZRip7ZWWBY6PheYMSzvKGf01f42A6R+0qj4CqYzTQCQ83wrXaq9k0GM4j5C01iokhC+hyqbzW7n+DuzwXzedzoG1+t4CZzkk9XQFExqOcHb4uthVP1oVKZVLMX+MU1s+KGxbNDNY7sFWGMx+HzK5ijg9Pfjl6L+faAySOWIcQJ18qXoDKD4bS8L3qnzhr68VaE2w+SJ/qx4NyVtMklcEpfXBbEymSiVuDy3GMmNcZfoFrT08D4wtUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bHQs+JtLI4NpU4+WeHM19K2hSog49+4RyliFSx8XX8w=;
 b=Kt64Z/wk1u78ZE5fQ809fuCkrC4wBYSQERFhPIECzpOP/x876O7C4mmTnos62bpubsKBsy1YR5BVoPBic7pk+8hq6w/FKLnJPZlWAZzd7K96lLOOhcHP1Bz+D+st4p0571wid/f5/nR5wLIMEtnZ3f14S4LidkgZR+zF2BfdM3WK1V8SRzCm8yUotCfBccifKgHmnx16p3gTwrSnb+TJFVrtRzYxYVYlxTO0udhzziiq/dwJEe9IQJOD79jloJ9jPLUVUoW/l6oy/kLFUxojA8gvrtIEuo/FVQAcT7ZzaobaCvpaUNIuprzERSnjclFDnrSDbyKd8UaDCXNKKlGQBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by DS6PR11MB733940.namprd11.prod.outlook.com
 (2603:10b6:8:46a::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 22 Dec
 2026 05:11:38 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 05:11:38 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Richard Cheng <icheng@nvidia.com>, "bhelgaas@google.com"
	<bhelgaas@google.com>, "dave@stgolabs.net" <dave@stgolabs.net>,
	"jic23@kernel.org" <jic23@kernel.org>, "Jiang, Dave" <dave.jiang@intel.com>,
	"Schofield, Alison" <alison.schofield@intel.com>, "Verma, Vishal L"
	<vishal.l.verma@intel.com>, "djbw@kernel.org" <djbw@kernel.org>,
	"karol.wachowski@linux.intel.com" <karol.wachowski@linux.intel.com>,
	"andrzej.kacprowski@linux.intel.com" <andrzej.kacprowski@linux.intel.com>,
	"ogabbay@kernel.org" <ogabbay@kernel.org>, "yangxingui@huawei.com"
	<yangxingui@huawei.com>, "James.Bottomley@HansenPartnership.com"
	<James.Bottomley@HansenPartnership.com>, "mkp@kernel.org" <mkp@kernel.org>,
	"jeff.hugo@oss.qualcomm.com" <jeff.hugo@oss.qualcomm.com>
CC: "iweiny@kernel.org" <iweiny@kernel.org>, "ming.li@zohomail.com"
	<ming.li@zohomail.com>, "carl.vanderlip@oss.qualcomm.com"
	<carl.vanderlip@oss.qualcomm.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-cxl@vger.kernel.org"
	<linux-cxl@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
	<dri-devel@lists.freedesktop.org>, "linux-arm-msm@vger.kernel.org"
	<linux-arm-msm@vger.kernel.org>, "mhi@lists.linux.dev" <mhi@lists.linux.dev>,
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>, qat-linux
	<qat-linux@intel.com>, "dmaengine@vger.kernel.org"
	<dmaengine@vger.kernel.org>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-nvme@lists.infradead.org"
	<linux-nvme@lists.infradead.org>, "linux-scsi@vger.kernel.org"
	<linux-scsi@vger.kernel.org>, "linux-staging@lists.linux.dev"
	<linux-staging@lists.linux.dev>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"newtonl@nvidia.com" <newtonl@nvidia.com>, "kristinc@nvidia.com"
	<kristinc@nvidia.com>, "kaihengf@nvidia.com" <kaihengf@nvidia.com>,
	"kobak@nvidia.com" <kobak@nvidia.com>
Subject: RE: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration
 failure after reset
Thread-Topic: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration
 failure after reset
Thread-Index: AQHdjlQz8goVUstIIEitu/W54BRxSrdoiPrA
Date: Tue, 22 Dec 2026 05:11:37 +0000
Message-ID: <CH3PR11MB566895F514E21C8EA7FA6378A1E558A@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-7-icheng@nvidia.com>
In-Reply-To: <20261217091617.24097-7-icheng@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|DS6PR11MB733940:EE_
x-ms-office365-filtering-correlation-id: b48aac95-89f8-449e-a343-08df5fea0e87
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|22082099003|18002099003|921020|261028144727099003|38070700021|10067099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|6133799003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: tFissstcEhDyGcvQgsKGdSN86sHq0wi+DbjUMSIWdzJ3z6se7ur2mAJ5ca788EyShYZNbym/GowKnllh30IgwEZeC1BS1AaybysqGe6j75s+zAFFF+vmD+Dlrx5vpsn8KIxbKdCfhUV3uR7sDjMVVK6knQpwDVrMk9omsD5rskdck+kT6deid24+Q3jQeeax/ztnnwsgREESMIMmrZqSoZ68HwmkajyC2Do1ETxU4nQixUsuLuAbmi9yysBMjhDn7qP+iXwEPb/v9wkC/Of2n115QE7ZWAHgzjuO0rXLkfXJmlNLmXoRDyu4jONWln8Sb69OwFDlYIQhRI2iNAW/pu/hyel0E9hHeuDJ9TpnamnBUlInUpLLvuYRUyjMWLVyCaRAw0Z2zCsM8c3yLSvS1TwDc0be81p6UJOO7AVoVvNit7Q/hFhlNkEDSbi+bGhx0ERS736m874VgK66NlUDoqXvv7xxj530klvOOnKFfGEY0Z6Rl9J+jiumJ2jlA3bpNIyChcBxl+5HC/oDnzuJDxdo/35GaFWPHOQBnSXrmRf0tnPOSB9obzZCgQwEtqenldbpxhzrrxEIdqcAjKDeWh6px3q09ixyZ4w/n7TERzYX1RD2LkCbajDK5z2g5KCFeW2OjeiMzmL1sIcBiOcbtexqHJrXMNFajCbcZqZsn0CxbJkkNeBjL2pauvPl0fd1hi6+02pjkGHj3nHpoDSUWrmoss9Hqoal8qr8jnJNX/LJoQQXd2+QtwMPoJN3G3jf
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(921020)(261028144727099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?43EQvWOiTCiqjmD3QgQd20w08dHhP4kAnGYn2trxXUdLW3SWO7O0xrNPGWnB?=
 =?us-ascii?Q?KJrKkqnV9zp54YmVu5zVRTwSyiS38wpvQoZSI1/35/9a4Idciyo1QL+NjXgW?=
 =?us-ascii?Q?PQELLIGW6ZTVDcMv/bavpBYo+DugJpiYF9uA7li7owREHBO8GENFV6WQbdls?=
 =?us-ascii?Q?0kwHDtGIkio6HaJMs8Y8cL7RHa3TAIB/q5AtupkbMGO33PzjY4FMzgIjOvF8?=
 =?us-ascii?Q?gW6vdmniCcIOmPFaBtouVMhr+xlzEYfq7oirU4CLsARA4YOlC5jMgOUWEjP1?=
 =?us-ascii?Q?luYLUnCkVSNBAkLZhSBccyH6CzqjKgb9+hBYCqn6rv9lAkOyl80tc3qAKws+?=
 =?us-ascii?Q?VBUsTR0WnwUbwAeswri7HinAuFzOwq6RHeL8a5uBBB/g3vG+EV7Uhoe7hpvQ?=
 =?us-ascii?Q?vXyoH5lQbX5yIVVrDk5BIpFPcp1f00w4+JKLHFPSOj3vdpzaYdygZjqH74So?=
 =?us-ascii?Q?rHmpI4cnrlKNd2mF3LkKn2RtU55nmqdqASfdC5JS1nYe3k/LEb9+BwX+pzhS?=
 =?us-ascii?Q?BpaqvheJRrcwyvPpSCk7A4hjp5z0frO4s8B5/n8M9f+IyGzfIb9EjdeW3Aqm?=
 =?us-ascii?Q?QlFbzGGzUH6TDSa3nhX4bJfgEywKgKWN+TPEkmIsMcUqrXY/nTnErkjWyl6p?=
 =?us-ascii?Q?dQnqjn+XRnF3Q6w3q9LdEKvNIuhregFTmW/a1yNBi0cCiDdNArFkgGuvrlt1?=
 =?us-ascii?Q?af2+s9JISGQqVaEW3XvqkdU5RFdSwbO891L1I+p+K8eX3n5glDmmir6pQsiY?=
 =?us-ascii?Q?EiWL+r93z2cWuZA8kwEp33orSsbMsIKgEV6jswbtccKH7EiTiVwit1zVSB8W?=
 =?us-ascii?Q?KS298ghuFzy7xzW1jrHmhFj3G3v4Kl4oJWUFR6RCjICTAxC2xMbrCNcJz+SR?=
 =?us-ascii?Q?vt46ZrUTSBjH7iLDbyRiTrZbDp5TFChiRy8pJZxR61xZuQ4T8q4fRUYV9ktV?=
 =?us-ascii?Q?W56hX5aQ4Eq1fBaE1wdvPToclngxxgSNzd1WBYowXID5p+MpKaOdsJzQGILq?=
 =?us-ascii?Q?vARfXn+vTFo1JwsQmjxfkzIf4IMCRGzNbMjE/0Bz8V6kWXsNQqIVZg4UljHd?=
 =?us-ascii?Q?ZB3/PCr1iD7w/pCqoZFQq45b0kxGYMOyem1K04uLs0rXF8FtZOv5hp6AIKex?=
 =?us-ascii?Q?YQYTX+XPMke+gsLCXvue9vg6/HCcAaaOuUmZT0KfFO/MWXe8r9qZnFec+xPz?=
 =?us-ascii?Q?fHUKj65AlMzU/L0lSyyTc9jvxUqTDYMZyargx/gwIe5tVc5wq7bJA8DVI3ka?=
 =?us-ascii?Q?E6Z7mXLBpzkGH9CntrTKAvJo6+5G286xB63QoMSqINCIYjaXmMdnOsE9zN64?=
 =?us-ascii?Q?ToByDKcX48/mMwwRT6JVLtsl9QTlFnLWysTuXFLyrzij1tCvI1sr6jpSBT5w?=
 =?us-ascii?Q?27Lf0nIvnK7RCxPN0XB3nWB2mSttwCSCbvIsYDPtt9TiFR7v1w42Z8VDX2jh?=
 =?us-ascii?Q?lTbYMJRuXITEKhq51U75/BTcm7O8tkXmjFHGarNO4iuhktlWqogjth5HwbIP?=
 =?us-ascii?Q?h3KFamfBJfb58D+qLNRjYCuRkUHAeD5j1rifCQOyCn9twUzv0YUM2Nu6BrG4?=
 =?us-ascii?Q?ZGCQApvDHP4ZOI6hv5fmQCaURejPIDIVcBJG7cjw5hAXiJMJSfHwfk2iT29D?=
 =?us-ascii?Q?7N2w6P8uRg8w5QBYSlqup6+wS73jTYe+wLAUcnbeDP9C+TVZcShMCbSomg27?=
 =?us-ascii?Q?tgdalvbWWl3XOnyrbDooeNFlqPhxAH4FF7AFMqetGKUHGk54s0wZcxH4yFZr?=
 =?us-ascii?Q?DBToHR5Aww=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: COF2X4CXT6K0/Q0rSKlwbATEBbjZ/ObewjjIPM1nhvUM2Ly5CYZAPlDZJnqaoAaB3FsSSaCIIep8QmMdH6inodx0tWefdaAei2Ct654zwciDFtgu04xKxADHedDavUHVngfEBpfa6UqkWdZ0lwHlwQMVZdu9JCNcX1tyiuUvFEs84nmAjsS8x0luIpDaJF9XMhNGxg3EW+sYxJLX9G95QTKoRuZvUkKGGevu47Sh3j07q9EkoD1sVB3/b6X6Gx3zgpEU8LS4RscEdUoTQ9/BO8V8r97YPI1PpqBlz/5E+gLjqEH3WqH89INiFII/gQ/wLy/Ay2RRTi224c30RLPmcw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b48aac95-89f8-449e-a343-08df5fea0e87
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 05:11:37.9652
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MDKNWimfjxu8bs1MYymg4581AgNMrEKy1FyfcKFQBGENzkh6bwP6TFGlocWRI0PwsO0hOFtXur+54HKo8yoWeYwd9TDZUjd0HlbhBHqPTNA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB733940
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Richard Cheng <icheng@nvidia.com>
> Sent: Thursday, December 17, 2026 10:16 AM
> To: bhelgaas@google.com; dave@stgolabs.net; jic23@kernel.org; Jiang,
> Dave <dave.jiang@intel.com>; Schofield, Alison
> <alison.schofield@intel.com>; Verma, Vishal L
> <vishal.l.verma@intel.com>; djbw@kernel.org;
> karol.wachowski@linux.intel.com; andrzej.kacprowski@linux.intel.com;
> ogabbay@kernel.org; yangxingui@huawei.com;
> James.Bottomley@HansenPartnership.com; mkp@kernel.org;
> jeff.hugo@oss.qualcomm.com
> Cc: iweiny@kernel.org; ming.li@zohomail.com;
> carl.vanderlip@oss.qualcomm.com; linux-pci@vger.kernel.org; linux-
> kernel@vger.kernel.org; linux-cxl@vger.kernel.org; dri-
> devel@lists.freedesktop.org; linux-arm-msm@vger.kernel.org;
> mhi@lists.linux.dev; linux-crypto@vger.kernel.org; qat-linux <qat-
> linux@intel.com>; dmaengine@vger.kernel.org; linux-
> media@vger.kernel.org; netdev@vger.kernel.org; intel-wired-
> lan@lists.osuosl.org; linux-wireless@vger.kernel.org; linux-
> nvme@lists.infradead.org; linux-scsi@vger.kernel.org; linux-
> staging@lists.linux.dev; kvm@vger.kernel.org;
> virtualization@lists.linux.dev; intel-xe@lists.freedesktop.org;
> newtonl@nvidia.com; kristinc@nvidia.com; kaihengf@nvidia.com;
> kobak@nvidia.com; Richard Cheng <icheng@nvidia.com>
> Subject: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration
> failure after reset
>=20
> hisi_sas_reset_done_v3_hw() attempts to reinitialize the controller even
> when PCI state restoration fails and the device may be inaccessible.
>=20
> Skip controller initialization on restoration failure and reuse the
> existing failure path to clear the reset flags, unblock SCSI requests
> and release the semaphore acquired in hisi_sas_reset_prepare_v3_hw().
>=20
> Signed-off-by: Richard Cheng <icheng@nvidia.com>
> ---
>  drivers/scsi/hisi_sas/hisi_sas_v3_hw.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> index 15c8b75caa10..d455b43b6197 100644
> --- a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> +++ b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> @@ -5161,11 +5161,12 @@ static void hisi_sas_reset_done_v3_hw(struct
> pci_dev *pdev, int restore_status)
>  	struct device *dev =3D hisi_hba->dev;
>  	int rc;
>=20
> -	hisi_sas_init_mem(hisi_hba);
> -
> -	rc =3D hw_init_v3_hw(hisi_hba);
> +	if (!restore_status) {
> +		hisi_sas_init_mem(hisi_hba);
> +		rc =3D hw_init_v3_hw(hisi_hba);
> +	}
UB: When restore_status !=3D 0, rc is uninitialized.

>  	if (rc) {
> -		dev_err(dev, "FLR: hw init failed rc=3D%d\n", rc);
> +		dev_err(dev, "FLR: recovery failed rc=3D%d\n", rc);
>  		clear_bit(HISI_SAS_REJECT_CMD_BIT, &hisi_hba->flags);
>  		scsi_unblock_requests(shost);
>  		clear_bit(HISI_SAS_RESETTING_BIT, &hisi_hba->flags);
> --
> 2.43.0

