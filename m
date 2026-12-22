Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916481;
	b=3xGIUIR7B8z2IMG071mWHADgsaOcRorSUILbtRHYVnzwRpKnC8JFZIBhrUQoBsNeyX7E
	 FOmmM66192o3HKO9o2PoV5Y1rpck6UU1U2n1oA/xdN+XAYnqbcq/NYgs3VLbwLXHUwHQZ
	 7Sf4OjxfZRa2a6iehdV012+G+YmPyQjNus+MMK8fGDP7XOembVt7IQMO1KcLas2MJEgFo
	 ZAEjo1Hio9GTzSAkGyyjAD8TCRhPhdYUGWVjv1EDBKN3/iT+D6WE+fIMwJPiPxUVAn2Mq
	 nDUCdlfxCFUu9jT0y8hB519wLjdsm8WXmuMB+6WzhNK9yTYQwLEqxSRfKzW1GN47aQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916481;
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
	bh=HafET8qjmMSnGSgMz5lRHd8oqouAg18W9Ug/BVuvhxk=;
	b=MOEFjSgEje2bSndoWw+CvLu8dbsMzwB3NoaxA5Bg0T2jjzlDZjjyBGfjZQWDUZWyl5C4
	 4wJfMC6yew7cGIUVlghVaN1485yX3ZGk4vrYgoPYi2dzVrmmpa/rr9JPq30s7Jm/9w0+Z
	 w2Ch57cRvvdShOu/Zvb0VwBA/RH2OEceF3ljihdMrofElXB0/reHmu7LU9X1VYujkiTB5
	 5Djspowr1xgPFnb2dr3ds5A/d5UPIjeEZcOA1Vgb/Q2h0gSy9qvU3SnYCqVigJVHK0bqe
	 HEmYueQJZ570U8TT03x7uIO43+MkuWipCa4Or9Wzxh1RYVxGztyIxWTE8anc/XxBxhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZbwUUlN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7830D606A33E;
	Tue, 22 Dec 2026 05:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7830D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZbwUUlN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797916481; x=1829452481;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HafET8qjmMSnGSgMz5lRHd8oqouAg18W9Ug/BVuvhxk=;
  b=QZbwUUlN9BUThxNyVrTe1Ma9sQFOzUO2Vm+/WGSPUh1Nb3+lmEM9Fda+
   MJEIBhJBcreiIkH8ztSthvUXk2iB/c1xBTV9vBDr6l8KFYjC67GrY6QsH
   RpFF3QfCULwyN6gKc4yAJFDBraS+uZTEwdLA67PMQ4ESiRiSZuJHUacdX
   OCeXhVChTsIAO9CeI9918vgWevX8J8S2pHXa1i2Zk90sfSjzIHku0Br5r
   0VcAvfGPrzAHAnDWuLkKNFedKjbzWVnoDnT8u+Rdv9wceyUbHj+VzDpJu
   T5i5mDv+z9v+9gFPF2Q2GtW2Y1MCZa+LeOAWHkxazO75DlHLEI61Ed4lR
   Q==;
X-CSE-ConnectionGUID: 1J+iYctjQX6/btxrVVGsCA==
X-CSE-MsgGUID: u3eYqY30SEqsD0d2vmdQVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6617840"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6617840"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:14:39 -0800
X-CSE-ConnectionGUID: q+w54uTcQVGCs34T7OQoBw==
X-CSE-MsgGUID: yk0az5efRMWL1aHO6Q27Yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19042902"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:14:39 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:14:38 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 21:14:38 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.70) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:14:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yU5OiqNcW8SOI11aq3rk/0mlRKtKr70fkaUL8EvJPMQjfSgcW4014nxV8bvHwBSOxZMVrsF4+uE+omVTKFijVdcqKDZQq0ht90qcAcU3R7aLENe4HDuV/kGDfhIaV6F8XYME0nNG+yuvo2IvaHY9Puw8QS0f4o1STGdN9l9pz2+mgoyz9ulAZYRcmpXsOGAJo448+VNc4MBY4qmsEN4XEA10vGqx+Sq1MKdOx8a8IgqAddqsJKIoT6Se90TwunERovqqEpRnN9O8feVILkxEhEVRaUFm256HqdhmPPQ+sfNGAvqtfHFGIlrWT4CcoxtK4dgKflSNQ/upG+Ofh+ltoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HafET8qjmMSnGSgMz5lRHd8oqouAg18W9Ug/BVuvhxk=;
 b=SbxgXqWLcmykCrYr/IxAVF85qJZr9BwzJ0u2BhLUmNKmOPTY1pSJ+QpEkhqz2tPgH5o7vVbEANHJjjOINzHaIJ2vIEh3mIKW+uWdOp+HTuQgcDjfNo8xO4ysY0lHZ6/H8IeCipqKEnzJyOrQpuo2OXLf/pUD6jnNwAGeYp7p2+DmecoZlgjtcGvCgh3TZg6F25xrNuLSJezXDxRBLxwOkh0MfB+Cetn92aNPX07ApevZ3u5x7WCN0CiLUxBymxp1esXXNwcjMKKGhd025eSj0no5vuIGJW09BQ14DFcjA3EsJBi5WOz97AzkNk5exXEwNQKQ2SlcPs+VeJu7JEghXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by DS6PR11MB733940.namprd11.prod.outlook.com
 (2603:10b6:8:46a::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 22 Dec
 2026 05:14:35 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 05:14:35 +0000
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
Subject: RE: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
Thread-Topic: [PATCH v4 3/7] PCI: Pass state restoration result to
 reset_done() callbacks
Thread-Index: AQHdjlQ4uHIy6OOO1k2l2NRk/WyQjLdoibpw
Date: Tue, 22 Dec 2026 05:14:35 +0000
Message-ID: <CH3PR11MB56689581E1393DE5CBE19CE4DBE558A@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|DS6PR11MB733940:EE_
x-ms-office365-filtering-correlation-id: 0a66156a-f8b0-46fe-6401-08df5fea7809
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|22082099003|18002099003|921020|261028144727099003|38070700021|10067099003|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261021123027099003|261021135927099003|261009223027099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003|261026140227099003|6133799003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: mU/KnW78quLakgBhYv27Cj67/7TL+0319aknflJjVfF6p/T0nkfF7QPNyFT63ThzzlBhO9ef7QU8cWL/3dQKfOf1m7Owg9ZNUtwg9z2a0ckXaKlTZZDaz7E4+MN6I6D2+57aUjqUshniIKX8z01vaULd7geh+UK7BjaJIA4HTIIQJm2G4Bx3eD3CI3Lt/n/+wdlTjuRafP7kWPcyHT1p3iwjL2j5k+lNoqAxzImPhM6vnuZG+zKKJia9cwZsoISf65iyjc/YHTVOc9PjJZwLCqg1+vmbqiHUbfht3BeaTZQw4WbNMD45X6665x61mz9Ssy2lX9AMuUgq+qp+xq0xcrNOsQVDHqWC9nSMbfmJYidsJxUmOOseF0B6uDKVI1jozlszZHmhuXFXImFPwzhZ+6VFee0hhv6ygZqK76fVXXRdko95wk22w5sQfbvK9An1cIsF65NiwhfgOd3p2DMQGf0RR5icLV6CeLZ6hGNIAqZi+w8nQi6MEM5aHSeS3SRTBY9wHHTwGvdxqKWN8NkhngZ9R/sbnTc3s/Bf2v7FT9Zb0uyHOZc8n5Pomdls/s9vVDqD71DcOZXwpgimq6IWmliKipwAosyTfdy5cqnFPJg56eP/TljmIOTPWL7s9vsh1UGdtTx1jSEZiBOW+qH2o6VIoVKKlujVGA/kUis1nWLGSGY+kFB2UTpiZGSBGBZtrAYRJ2Is1YW9zafsKMKtqpTTcdMgLxwbTYygZ/Ac5mPp6X2Qki3s8+17Fs3K/VM0
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(921020)(261028144727099003)(38070700021)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261021123027099003)(261021135927099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ruO6Ry0m1iZJF3/4FliwfKCJxgjrMeQiEHjr9pUNE9pb8js4Z0TfPvyUcvdh?=
 =?us-ascii?Q?pY/afH9ld9Ow+4LZKiF3jm4lE3hPmmoxmIbQxZwvbYIsXZEKLMaTKobEht5d?=
 =?us-ascii?Q?CSTsOnZAp16Jxn9Vee4OAFj0CdtSDo/AfEOrSGyCfvjqpvS8ZsT9k0KnETk5?=
 =?us-ascii?Q?3yacVyJG9ISxPqMMKSqO/XLVjAQAMDnE8/AsY7cbasR3nP3/VXPsNQiNOko6?=
 =?us-ascii?Q?EZ6twgJVZbnKZ/NbC/mfCXN6g8dmqaj7GTnpnjqj+SVR3PuYvtCqajZQKsoA?=
 =?us-ascii?Q?jMIQMusV/M/MGCJhZWYUlWsfRbbiUIQcMgKm/7z5YiRlpFqx76DWcRX+dF/t?=
 =?us-ascii?Q?nDElPHk/Q+hIMd8/j/JTZrGT2n41fWRph/xLOVsG18dnnb/zWnA6fUG4PvQB?=
 =?us-ascii?Q?UNZdJuTTLNGsgW9cgGkSLODf92lP1Bp0hlaE+8HmIE9ArHGjLRazF7oR6Cr8?=
 =?us-ascii?Q?3Bl2P4S68fiiGIw2B3rHP1NDSvID+RJU3ZwA13IQOboKru9ywpV7FJDKKko3?=
 =?us-ascii?Q?2IW757jRAMWIpaKfNop01AxByOqas4VBdfzkb3DtfJ65YVo8jhoB/Jdz2WsI?=
 =?us-ascii?Q?geHFT/tUhy1cfCK3Xt4jahPikPmJs5fTyxUF99s/yuDyb8JewRbsA7Iogdgc?=
 =?us-ascii?Q?YWif50tNzP3ECifYvf80jYdfaIr+gZNkL47galLDWcZWyRmFD1zeLnzMjc3J?=
 =?us-ascii?Q?NJd5wsYM40GAIuL4A6ZnFIREoN/IsXhXzx0rTpPk/fagTVBpHbdSLkwwM5sQ?=
 =?us-ascii?Q?K0Zy3tzFG03Lh1wymLKZ4UbAH9tu6vo7OlolAcjKiQcqvUMnkfo7YzKiqWjx?=
 =?us-ascii?Q?E+NHVO9mYzJitrg5CklSMZ5VA1TaJxIQPUkmb1RPvPiXuC9LcUYhZhx+fDrA?=
 =?us-ascii?Q?uqf1XA3ITs8wbaXOPjHhDpKxnleDjgEVZTD1UUim1rmgel6zuioWcrJk50Xy?=
 =?us-ascii?Q?EnRO3hPjnGRDW6Z2MOqbkHvumFubOFlIvLpfsDew7Pbb9icNh07GdWigjYnp?=
 =?us-ascii?Q?M8Wc7+3MkXCbTfLyJzuTaWP1yt5IQ63eskTdjkF16AP8RdnEr9+rBnWW4pBT?=
 =?us-ascii?Q?z/v/oywKQv0k4MN56BOSRwFuEwm/B9pXWta4bN2kUZCljgq9AgC7fRmLOS2D?=
 =?us-ascii?Q?tsgwUJobBaSV5NrE9hY2tILjeMJjcy1ZRrD90SdBWkgUMWkzaFg22q3dzJLE?=
 =?us-ascii?Q?eifCKhZZX/PrIRCIjbEzo9HYWwEDWoRvOVf344e9uw8EBOHj8l8/tyGNQanl?=
 =?us-ascii?Q?sBcx+1eGEoyyGjpgzHkHrGlUoEFyrHbEWCbagGdtr/6DKm4iAPqziUVr8XyQ?=
 =?us-ascii?Q?rJCMux3RT2lEB+nIzuWaPFEfcEPXyK4tgrmsGUY/jvt44PZVnGwx1JjYHbP5?=
 =?us-ascii?Q?WTtsabVdHkIwHFAjn8NxGb3tEW66g11HxKx80QC9EnPnOeCHVyNvduvwdjiK?=
 =?us-ascii?Q?oh+KWqiUZUeBExksdQaw+QKVOlgz7hWV7QkQ/7Owmx6pFj9WNpgFK+U4hoGz?=
 =?us-ascii?Q?M7c2NWR3chyg6BplaO2NvBOfXIa10hU5azTMogf3Lx6apGDTyANvND9zpNDI?=
 =?us-ascii?Q?1328fGHmW/Al3PTV/Awf7eYcxCPaiPPsVSlEnXkQTN8ousoBoHvNQ4HzDF0a?=
 =?us-ascii?Q?YLfnJFVbmPEPOOqXhYHG6ADvOeDLczH/WVKkYOu0yigB3i4M/4kguLVh7z29?=
 =?us-ascii?Q?X2/one6uLp2pqUogucmzFxvSgW5XHeJjq9b3HabVVXNYjNkGgW6fpAl0pwSa?=
 =?us-ascii?Q?yFkRcjERVw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: m83eJ8Pzch9kQ6Xf8sUdalT7QuPWmSdJu3BQWMqfUpJjPZ532OfbOvO0wKJHQ46MydAgtiBd65TBzXkX47UfdrBNLkpdRWW15/1OTXyHBjXsOYnNntwoos2ESgXIas2o4mzU6I89oeVzDKmmotsrZUjHrlNautA0KH6oRVkiEh0t0xUkzqQwVli7Cq/2VelNhawXB1M3rV7xbvUyFX5SqkjVLP7WpBEu/liyGiUPl6o/dtpWwf0cJyj+xvOMDUb3evyCpVv1JOEAl1bQPvQFL017YVH+AtKVVjWzUDhv6vq5Xi+IZtNmfRrsP/u44fn0NL92rl1Wy1TMlkey8HOweQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a66156a-f8b0-46fe-6401-08df5fea7809
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 05:14:35.0474
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ypcq8ZN9jXNcSfLJ0PtPhzAmXHdZE7vz1RB7guUmYjx2SyVip2xlby2sd0yJNjpurwO+FJZ2O8scEXnkMCGGd6XV2wITyb5+wlr4Wc1kHBk=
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
> Subject: [PATCH v4 3/7] PCI: Pass state restoration result to
> reset_done() callbacks
>=20
> Drivers that access the device in .reset_done() can trigger additional
> errors if the device remains inaccessible after state restoration.
>=20
> Calling .reset_done() has no implication on either reset or state
> restoration succeeded or not, thus it shouldn't be skipped. It only
> indicates the completion of the reset attempt and responsible for
> cleanup operation.
>=20
> Simply skipping reset_done() may leave resources acquired in
> reset_prepare() unreleased. For example, the IVPU driver acquires a
> write lock in reset_prepare() and release it in reset_done().
>=20
> Pass the return value of pci_restore_state() to reset_done() so each
> driver can avoid to access inaccessible device while still performing
> the necessary cleanup.
>=20
> Updste all existing reset_done() implementations without changing their
Probably "Update"

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

> behavior.
>=20
> Signed-off-by: Richard Cheng <icheng@nvidia.com>
> ---
>  drivers/accel/habanalabs/common/habanalabs_drv.c    | 2 +-
>  drivers/accel/ivpu/ivpu_pm.c                        | 2 +-
>  drivers/accel/ivpu/ivpu_pm.h                        | 2 +-
>  drivers/accel/qaic/qaic_drv.c                       | 8 ++++----
>  drivers/bus/mhi/host/pci_generic.c                  | 2 +-
>  drivers/crypto/hisilicon/qm.c                       | 2 +-
>  drivers/crypto/intel/qat/qat_common/adf_aer.c       | 2 +-
>  drivers/cxl/pci.c                                   | 2 +-
>  drivers/dma/idxd/init.c                             | 2 +-
>  drivers/media/pci/intel/ipu6/ipu6.c                 | 2 +-
>  drivers/net/ethernet/amd/pds_core/main.c            | 2 +-
>  drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c     | 2 +-
>  drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c    | 2 +-
>  drivers/net/ethernet/hisilicon/hns3/hns3_enet.c     | 2 +-
>  drivers/net/ethernet/intel/fm10k/fm10k_pci.c        | 3 ++-
>  drivers/net/ethernet/intel/i40e/i40e_main.c         | 3 ++-
>  drivers/net/ethernet/intel/ice/ice_main.c           | 3 ++-
>  drivers/net/ethernet/intel/igbvf/netdev.c           | 3 ++-
>  drivers/net/ethernet/mellanox/mlxsw/pci.c           | 2 +-
>  drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c | 2 +-
>  drivers/net/wireless/marvell/mwifiex/pcie.c         | 2 +-
>  drivers/nvme/host/pci.c                             | 2 +-
>  drivers/pci/pci.c                                   | 2 +-
>  drivers/scsi/hisi_sas/hisi_sas_v3_hw.c              | 2 +-
>  drivers/scsi/qla2xxx/qla_os.c                       | 2 +-
>  drivers/staging/media/ipu7/ipu7.c                   | 2 +-
>  drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c      | 2 +-
>  drivers/vfio/pci/mlx5/main.c                        | 2 +-
>  drivers/vfio/pci/nvgrace-gpu/main.c                 | 2 +-
>  drivers/vfio/pci/pds/pci_drv.c                      | 2 +-
>  drivers/vfio/pci/qat/main.c                         | 2 +-
>  drivers/vfio/pci/virtio/main.c                      | 2 +-
>  drivers/vfio/pci/xe/main.c                          | 2 +-
>  drivers/virtio/virtio_pci_common.c                  | 2 +-
>  include/linux/hisi_acc_qm.h                         | 2 +-
>  include/linux/pci.h                                 | 2 +-
>  36 files changed, 43 insertions(+), 39 deletions(-)
>=20
> diff --git a/drivers/accel/habanalabs/common/habanalabs_drv.c
> b/drivers/accel/habanalabs/common/habanalabs_drv.c
> index 483e1ad9fc41..622967a27983 100644
> --- a/drivers/accel/habanalabs/common/habanalabs_drv.c
> +++ b/drivers/accel/habanalabs/common/habanalabs_drv.c
> @@ -685,7 +685,7 @@ static void hl_pci_reset_prepare(struct pci_dev
> *pdev)
>  	hdev->disabled =3D true;
>  }
>=20
> -static void hl_pci_reset_done(struct pci_dev *pdev)
> +static void hl_pci_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	struct hl_device *hdev;
>  	u32 flags;
> diff --git a/drivers/accel/ivpu/ivpu_pm.c b/drivers/accel/ivpu/ivpu_pm.c
> index e4b79c946ca0..400c0a050d27 100644
> --- a/drivers/accel/ivpu/ivpu_pm.c
> +++ b/drivers/accel/ivpu/ivpu_pm.c
> @@ -390,7 +390,7 @@ void ivpu_pm_reset_prepare_cb(struct pci_dev *pdev)
>  	ivpu_dbg(vdev, PM, "Pre-reset done.\n");  }
>=20
> -void ivpu_pm_reset_done_cb(struct pci_dev *pdev)
> +void ivpu_pm_reset_done_cb(struct pci_dev *pdev, int restore_status)
>  {
>  	struct ivpu_device *vdev =3D pci_get_drvdata(pdev);
>=20
> diff --git a/drivers/accel/ivpu/ivpu_pm.h b/drivers/accel/ivpu/ivpu_pm.h
> index 2f07bb0b43be..338c3c18238d 100644
> --- a/drivers/accel/ivpu/ivpu_pm.h
> +++ b/drivers/accel/ivpu/ivpu_pm.h
> @@ -33,7 +33,7 @@ int ivpu_pm_runtime_suspend_cb(struct device *dev);
> int ivpu_pm_runtime_resume_cb(struct device *dev);
>=20
>  void ivpu_pm_reset_prepare_cb(struct pci_dev *pdev); -void
> ivpu_pm_reset_done_cb(struct pci_dev *pdev);
> +void ivpu_pm_reset_done_cb(struct pci_dev *pdev, int restore_status);
>=20
>  int __must_check ivpu_rpm_get(struct ivpu_device *vdev);  void
> ivpu_rpm_put(struct ivpu_device *vdev); diff --git
> a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c index
> 90c0d31e414a..52ac1b906171 100644
> --- a/drivers/accel/qaic/qaic_drv.c
> +++ b/drivers/accel/qaic/qaic_drv.c
> @@ -649,7 +649,7 @@ static void qaic_pci_reset_prepare(struct pci_dev
> *pdev)
>  	qaic_dev_reset_clean_local_state(qdev);
>  }
>=20
> -static void qaic_pci_reset_done(struct pci_dev *pdev)
> +static void qaic_pci_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct qaic_device *qdev =3D pci_get_drvdata(pdev);
>=20
> @@ -754,18 +754,18 @@ static int qaic_pm_suspend(struct device *dev)
> static int qaic_pm_resume(struct device *dev)  {
>  	struct qaic_device *qdev =3D pci_get_drvdata(to_pci_dev(dev));
> -	int ret;
> +	int ret, restore_status;
>=20
>  	dev_dbg(dev, "Resuming..\n");
>  	pci_set_power_state(qdev->pdev, PCI_D0);
> -	pci_restore_state(qdev->pdev);
> +	restore_status =3D pci_restore_state(qdev->pdev);
>  	ret =3D pci_enable_device(qdev->pdev);
>  	if (ret) {
>  		dev_err(dev, "pci_enable_device failed on resume %d\n",
> ret);
>  		return ret;
>  	}
>  	pci_set_master(qdev->pdev);
> -	qaic_pci_reset_done(qdev->pdev);
> +	qaic_pci_reset_done(qdev->pdev, restore_status);
>  	return 0;
>  }
>=20
> diff --git a/drivers/bus/mhi/host/pci_generic.c
> b/drivers/bus/mhi/host/pci_generic.c
> index ca9ef4aaa014..a2b8c3bb9860 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -1555,7 +1555,7 @@ static void mhi_pci_reset_prepare(struct pci_dev
> *pdev)
>  	msleep(MHI_POST_RESET_DELAY_MS);
>  }
>=20
> -static void mhi_pci_reset_done(struct pci_dev *pdev)
> +static void mhi_pci_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct mhi_pci_device *mhi_pdev =3D pci_get_drvdata(pdev);
>  	struct mhi_controller *mhi_cntrl =3D &mhi_pdev->mhi_cntrl; diff --
> git a/drivers/crypto/hisilicon/qm.c b/drivers/crypto/hisilicon/qm.c
> index 5f223e3487c7..6d79f816ee0d 100644
> --- a/drivers/crypto/hisilicon/qm.c
> +++ b/drivers/crypto/hisilicon/qm.c
> @@ -5087,7 +5087,7 @@ static bool qm_flr_reset_complete(struct pci_dev
> *pdev)
>  	return true;
>  }
>=20
> -void hisi_qm_reset_done(struct pci_dev *pdev)
> +void hisi_qm_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	struct hisi_qm *pf_qm =3D pci_get_drvdata(pci_physfn(pdev));
>  	struct hisi_qm *qm =3D pci_get_drvdata(pdev); diff --git
> a/drivers/crypto/intel/qat/qat_common/adf_aer.c
> b/drivers/crypto/intel/qat/qat_common/adf_aer.c
> index afded3030e9a..e54f62be338c 100644
> --- a/drivers/crypto/intel/qat/qat_common/adf_aer.c
> +++ b/drivers/crypto/intel/qat/qat_common/adf_aer.c
> @@ -257,7 +257,7 @@ static void adf_reset_prepare(struct pci_dev *pdev)
>  	reset_prepare(pdev);
>  }
>=20
> -static void adf_reset_done(struct pci_dev *pdev)
> +static void adf_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	reset_done(pdev);
>  }
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c index
> 8ce58917c32d..8911bfde207a 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -1101,7 +1101,7 @@ static int
> cxl_endpoint_decoder_clear_reset_flags(struct device *dev, void *data
>  	return 0;
>  }
>=20
> -static void cxl_reset_done(struct pci_dev *pdev)
> +static void cxl_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	struct cxl_dev_state *cxlds =3D pci_get_drvdata(pdev);
>  	struct cxl_memdev *cxlmd =3D cxlds->cxlmd; diff --git
> a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c index
> 4b827a329756..158ae9370d1d 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -1050,7 +1050,7 @@ static void idxd_reset_prepare(struct pci_dev
> *pdev)
>  	pci_save_state(idxd->pdev);
>  }
>=20
> -static void idxd_reset_done(struct pci_dev *pdev)
> +static void idxd_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	struct idxd_device *idxd =3D pci_get_drvdata(pdev);
>  	const char *idxd_name;
> diff --git a/drivers/media/pci/intel/ipu6/ipu6.c
> b/drivers/media/pci/intel/ipu6/ipu6.c
> index 2e0b78fe6220..29135ca42f79 100644
> --- a/drivers/media/pci/intel/ipu6/ipu6.c
> +++ b/drivers/media/pci/intel/ipu6/ipu6.c
> @@ -920,7 +920,7 @@ static void ipu6_pci_reset_prepare(struct pci_dev
> *pdev)
>  	pm_runtime_forbid(&isp->pdev->dev);
>  }
>=20
> -static void ipu6_pci_reset_done(struct pci_dev *pdev)
> +static void ipu6_pci_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct ipu6_device *isp =3D pci_get_drvdata(pdev);
>=20
> diff --git a/drivers/net/ethernet/amd/pds_core/main.c
> b/drivers/net/ethernet/amd/pds_core/main.c
> index a971c66d36f9..55325f2eb10b 100644
> --- a/drivers/net/ethernet/amd/pds_core/main.c
> +++ b/drivers/net/ethernet/amd/pds_core/main.c
> @@ -524,7 +524,7 @@ static void pdsc_reset_prepare(struct pci_dev *pdev)
>  	pdsc_deferred_dma_free(pdsc);
>  }
>=20
> -static void pdsc_reset_done(struct pci_dev *pdev)
> +static void pdsc_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	struct pdsc *pdsc =3D pci_get_drvdata(pdev);
>  	struct device *dev =3D pdsc->dev;
> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
> b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
> index e21162a86f38..ecce32e2481d 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
> @@ -5557,7 +5557,7 @@ static void eeh_reset_prepare(struct pci_dev
> *pdev)
>  		cxgb_down(adapter);
>  }
>=20
> -static void eeh_reset_done(struct pci_dev *pdev)
> +static void eeh_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	struct adapter *adapter =3D pci_get_drvdata(pdev);
>  	int err, i;
> diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
> b/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
> index 7234618e8e81..2b26bd0b80a2 100644
> --- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
> +++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
> @@ -173,7 +173,7 @@ static void hbg_pci_err_reset_prepare(struct pci_dev
> *pdev)
>  	hbg_reset_prepare(priv, HBG_RESET_TYPE_FLR);  }
>=20
> -static void hbg_pci_err_reset_done(struct pci_dev *pdev)
> +static void hbg_pci_err_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct net_device *netdev =3D pci_get_drvdata(pdev);
>  	struct hbg_priv *priv =3D netdev_priv(netdev); diff --git
> a/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
> b/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
> index db4f584c4ce1..8ab3cfe2920a 100644
> --- a/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
> +++ b/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
> @@ -3331,7 +3331,7 @@ static void hns3_reset_prepare(struct pci_dev
> *pdev)
>  		ae_dev->ops->reset_prepare(ae_dev, HNAE3_FLR_RESET);  }
>=20
> -static void hns3_reset_done(struct pci_dev *pdev)
> +static void hns3_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	struct hnae3_ae_dev *ae_dev =3D pci_get_drvdata(pdev);
>=20
> diff --git a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
> b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
> index afe939f8f4ef..a90e1e56bd7c 100644
> --- a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
> +++ b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
> @@ -2470,11 +2470,12 @@ static void fm10k_io_reset_prepare(struct
> pci_dev *pdev)
>  /**
>   * fm10k_io_reset_done - called when PCI function has finished
> resetting
>   * @pdev: Pointer to PCI device
> + * @restore_status: PCI configuration restore result
>   *
>   * This callback is called just after the PCI function is reset, such
> as via
>   * /sys/class/net/<enpX>/device/reset or similar.
>   */
> -static void fm10k_io_reset_done(struct pci_dev *pdev)
> +static void fm10k_io_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct fm10k_intfc *interface =3D pci_get_drvdata(pdev);
>  	int err =3D fm10k_handle_resume(interface); diff --git
> a/drivers/net/ethernet/intel/i40e/i40e_main.c
> b/drivers/net/ethernet/intel/i40e/i40e_main.c
> index abbc71e815ae..cd04f24e0f6e 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_main.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
> @@ -16541,8 +16541,9 @@ static void i40e_pci_error_reset_prepare(struct
> pci_dev *pdev)
>  /**
>   * i40e_pci_error_reset_done - pci reset done, device driver reset can
> begin
>   * @pdev: PCI device information struct
> + * @restore_status: PCI configuration restore result
>   */
> -static void i40e_pci_error_reset_done(struct pci_dev *pdev)
> +static void i40e_pci_error_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct i40e_pf *pf =3D pci_get_drvdata(pdev);
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c
> b/drivers/net/ethernet/intel/ice/ice_main.c
> index 9644b25e7935..fcebcc3e5b50 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -5777,8 +5777,9 @@ static void ice_pci_err_reset_prepare(struct
> pci_dev *pdev)
>  /**
>   * ice_pci_err_reset_done - PCI reset done, device driver reset can
> begin
>   * @pdev: PCI device information struct
> + * @restore_status: PCI configuration restore result
>   */
> -static void ice_pci_err_reset_done(struct pci_dev *pdev)
> +static void ice_pci_err_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	ice_pci_err_resume(pdev);
>  }
> diff --git a/drivers/net/ethernet/intel/igbvf/netdev.c
> b/drivers/net/ethernet/intel/igbvf/netdev.c
> index c686ee120a14..d3ded1cb5433 100644
> --- a/drivers/net/ethernet/intel/igbvf/netdev.c
> +++ b/drivers/net/ethernet/intel/igbvf/netdev.c
> @@ -2596,8 +2596,9 @@ static void igbvf_io_prepare(struct pci_dev *pdev)
>  /**
>   * igbvf_io_reset_done - PCI reset done, device driver reset can begin
>   * @pdev: PCI device information struct
> + * @restore_status: PCI configuration restore result
>   */
> -static void igbvf_io_reset_done(struct pci_dev *pdev)
> +static void igbvf_io_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct net_device *netdev =3D pci_get_drvdata(pdev);
>  	struct igbvf_adapter *adapter =3D netdev_priv(netdev); diff --git
> a/drivers/net/ethernet/mellanox/mlxsw/pci.c
> b/drivers/net/ethernet/mellanox/mlxsw/pci.c
> index dceb69945d26..f6fa3d3e793e 100644
> --- a/drivers/net/ethernet/mellanox/mlxsw/pci.c
> +++ b/drivers/net/ethernet/mellanox/mlxsw/pci.c
> @@ -2504,7 +2504,7 @@ static void mlxsw_pci_reset_prepare(struct pci_dev
> *pdev)
>  	mlxsw_core_bus_device_unregister(mlxsw_pci->core, false);  }
>=20
> -static void mlxsw_pci_reset_done(struct pci_dev *pdev)
> +static void mlxsw_pci_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct mlxsw_pci *mlxsw_pci =3D pci_get_drvdata(pdev);
>=20
> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> index ddc2f9770df4..aa4072128753 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
> @@ -467,7 +467,7 @@ static void ionic_reset_prepare(struct pci_dev
> *pdev)
>  	ionic_debugfs_del_dev(ionic);
>  }
>=20
> -static void ionic_reset_done(struct pci_dev *pdev)
> +static void ionic_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	struct ionic *ionic =3D pci_get_drvdata(pdev);
>  	struct ionic_lif *lif =3D ionic->lif;
> diff --git a/drivers/net/wireless/marvell/mwifiex/pcie.c
> b/drivers/net/wireless/marvell/mwifiex/pcie.c
> index ecbe864b0797..30742198cfac 100644
> --- a/drivers/net/wireless/marvell/mwifiex/pcie.c
> +++ b/drivers/net/wireless/marvell/mwifiex/pcie.c
> @@ -543,7 +543,7 @@ static void mwifiex_pcie_reset_prepare(struct
> pci_dev *pdev)
>   * FLR respectively. Reconfigure the software and firmware including
> firmware
>   * redownload.
>   */
> -static void mwifiex_pcie_reset_done(struct pci_dev *pdev)
> +static void mwifiex_pcie_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct pcie_service_card *card =3D pci_get_drvdata(pdev);
>  	struct mwifiex_adapter *adapter =3D card->adapter; diff --git
> a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c index
> f58fe6e63f7d..ae724b5819e2 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c
> @@ -4133,7 +4133,7 @@ static void nvme_reset_prepare(struct pci_dev
> *pdev)
>  	nvme_sync_queues(&dev->ctrl);
>  }
>=20
> -static void nvme_reset_done(struct pci_dev *pdev)
> +static void nvme_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	struct nvme_dev *dev =3D pci_get_drvdata(pdev);
>=20
> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c index
> d4cbf4ff25ff..724a947b64b1 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5198,7 +5198,7 @@ static int pci_dev_restore(struct pci_dev *dev)
>  	 * the caller.
>  	 */
>  	if (err_handler && err_handler->reset_done)
> -		err_handler->reset_done(dev);
> +		err_handler->reset_done(dev, ret);
>  	else if (dev->driver)
>  		pci_warn(dev, "reset done");
>=20
> diff --git a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> index 9391d031f5df..15c8b75caa10 100644
> --- a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> +++ b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> @@ -5153,7 +5153,7 @@ static void hisi_sas_reset_prepare_v3_hw(struct
> pci_dev *pdev)
>  		dev_err(dev, "FLR: disable host failed rc=3D%d\n", rc);  }
>=20
> -static void hisi_sas_reset_done_v3_hw(struct pci_dev *pdev)
> +static void hisi_sas_reset_done_v3_hw(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct sas_ha_struct *sha =3D pci_get_drvdata(pdev);
>  	struct hisi_hba *hisi_hba =3D sha->lldd_ha; diff --git
> a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c index
> 6d2c55967da2..fcf5ade0b57c 100644
> --- a/drivers/scsi/qla2xxx/qla_os.c
> +++ b/drivers/scsi/qla2xxx/qla_os.c
> @@ -8308,7 +8308,7 @@ qla_pci_reset_prepare(struct pci_dev *pdev)  }
>=20
>  static void
> -qla_pci_reset_done(struct pci_dev *pdev)
> +qla_pci_reset_done(struct pci_dev *pdev, int restore_status)
>  {
>  	scsi_qla_host_t *base_vha =3D pci_get_drvdata(pdev);
>  	struct qla_hw_data *ha =3D base_vha->hw; diff --git
> a/drivers/staging/media/ipu7/ipu7.c b/drivers/staging/media/ipu7/ipu7.c
> index 543c9f08da88..80d6048c1996 100644
> --- a/drivers/staging/media/ipu7/ipu7.c
> +++ b/drivers/staging/media/ipu7/ipu7.c
> @@ -2665,7 +2665,7 @@ static void ipu7_pci_reset_prepare(struct pci_dev
> *pdev)
>  	pm_runtime_forbid(&isp->pdev->dev);
>  }
>=20
> -static void ipu7_pci_reset_done(struct pci_dev *pdev)
> +static void ipu7_pci_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct ipu7_device *isp =3D pci_get_drvdata(pdev);
>=20
> diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> index c82c59246a3f..e348b2fb3aee 100644
> --- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> +++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
> @@ -1171,7 +1171,7 @@ static void hisi_acc_vf_pci_reset_prepare(struct
> pci_dev *pdev)
>  	hisi_acc_vdev->set_reset_flag =3D true;
>  }
>=20
> -static void hisi_acc_vf_pci_aer_reset_done(struct pci_dev *pdev)
> +static void hisi_acc_vf_pci_aer_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct hisi_acc_vf_core_device *hisi_acc_vdev =3D
> hisi_acc_drvdata(pdev);
>  	struct hisi_qm *qm =3D hisi_acc_vdev->pf_qm; diff --git
> a/drivers/vfio/pci/mlx5/main.c b/drivers/vfio/pci/mlx5/main.c index
> 18a6d224b1fd..5d7b37550aae 100644
> --- a/drivers/vfio/pci/mlx5/main.c
> +++ b/drivers/vfio/pci/mlx5/main.c
> @@ -1296,7 +1296,7 @@ static int mlx5vf_pci_get_device_state(struct
> vfio_device *vdev,
>  	return 0;
>  }
>=20
> -static void mlx5vf_pci_aer_reset_done(struct pci_dev *pdev)
> +static void mlx5vf_pci_aer_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct mlx5vf_pci_core_device *mvdev =3D mlx5vf_drvdata(pdev);
>=20
> diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c
> b/drivers/vfio/pci/nvgrace-gpu/main.c
> index 5ddec340b73b..2695d95a727f 100644
> --- a/drivers/vfio/pci/nvgrace-gpu/main.c
> +++ b/drivers/vfio/pci/nvgrace-gpu/main.c
> @@ -1421,7 +1421,7 @@ MODULE_DEVICE_TABLE(pci,
> nvgrace_gpu_vfio_pci_table);
>   * extends beyond the scope of vfio-pci initiated resets therefore we
>   * cannot assert this behavior and use lockdep_assert_held_write.
>   */
> -static void nvgrace_gpu_vfio_pci_reset_done(struct pci_dev *pdev)
> +static void nvgrace_gpu_vfio_pci_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct nvgrace_gpu_pci_core_device *nvdev =3D
> pci_get_drvdata(pdev);
>=20
> diff --git a/drivers/vfio/pci/pds/pci_drv.c
> b/drivers/vfio/pci/pds/pci_drv.c index cf7e33d4d17b..294f8fa2e853 100644
> --- a/drivers/vfio/pci/pds/pci_drv.c
> +++ b/drivers/vfio/pci/pds/pci_drv.c
> @@ -165,7 +165,7 @@ static const struct pci_device_id
> pds_vfio_pci_table[] =3D {  };  MODULE_DEVICE_TABLE(pci,
> pds_vfio_pci_table);
>=20
> -static void pds_vfio_pci_aer_reset_done(struct pci_dev *pdev)
> +static void pds_vfio_pci_aer_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct pds_vfio_pci_device *pds_vfio =3D
> pds_vfio_pci_drvdata(pdev);
>=20
> diff --git a/drivers/vfio/pci/qat/main.c b/drivers/vfio/pci/qat/main.c
> index 69448fa57df4..5d3cd82a94f6 100644
> --- a/drivers/vfio/pci/qat/main.c
> +++ b/drivers/vfio/pci/qat/main.c
> @@ -629,7 +629,7 @@ static struct qat_vf_core_device
> *qat_vf_drvdata(struct pci_dev *pdev)
>  	return pci_get_drvdata(pdev);
>  }
>=20
> -static void qat_vf_pci_aer_reset_done(struct pci_dev *pdev)
> +static void qat_vf_pci_aer_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct qat_vf_core_device *qat_vdev =3D qat_vf_drvdata(pdev);
>=20
> diff --git a/drivers/vfio/pci/virtio/main.c
> b/drivers/vfio/pci/virtio/main.c index 123ff5193812..5434b19ce357 100644
> --- a/drivers/vfio/pci/virtio/main.c
> +++ b/drivers/vfio/pci/virtio/main.c
> @@ -204,7 +204,7 @@ static const struct pci_device_id
> virtiovf_pci_table[] =3D {
>=20
>  MODULE_DEVICE_TABLE(pci, virtiovf_pci_table);
>=20
> -static void virtiovf_pci_aer_reset_done(struct pci_dev *pdev)
> +static void virtiovf_pci_aer_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  #ifdef CONFIG_VIRTIO_VFIO_PCI_ADMIN_LEGACY
>  	virtiovf_legacy_io_reset_done(pdev);
> diff --git a/drivers/vfio/pci/xe/main.c b/drivers/vfio/pci/xe/main.c
> index 7dab3e024aa8..8f7bd2cbfe7c 100644
> --- a/drivers/vfio/pci/xe/main.c
> +++ b/drivers/vfio/pci/xe/main.c
> @@ -101,7 +101,7 @@ static void xe_vfio_pci_reset_prepare(struct pci_dev
> *pdev)
>  		dev_err(&pdev->dev, "Failed to prepare FLR: %d\n", ret);
> }
>=20
> -static void xe_vfio_pci_reset_done(struct pci_dev *pdev)
> +static void xe_vfio_pci_reset_done(struct pci_dev *pdev, int
> +restore_status)
>  {
>  	struct xe_vfio_pci_core_device *xe_vdev =3D pci_get_drvdata(pdev);
>  	int ret;
> diff --git a/drivers/virtio/virtio_pci_common.c
> b/drivers/virtio/virtio_pci_common.c
> index 79d3395f3705..a4b5e86eb4b1 100644
> --- a/drivers/virtio/virtio_pci_common.c
> +++ b/drivers/virtio/virtio_pci_common.c
> @@ -818,7 +818,7 @@ static void virtio_pci_reset_prepare(struct pci_dev
> *pci_dev)
>  		pci_disable_device(pci_dev);
>  }
>=20
> -static void virtio_pci_reset_done(struct pci_dev *pci_dev)
> +static void virtio_pci_reset_done(struct pci_dev *pci_dev, int
> +restore_status)
>  {
>  	struct virtio_pci_device *vp_dev =3D pci_get_drvdata(pci_dev);
>  	int ret;
> diff --git a/include/linux/hisi_acc_qm.h b/include/linux/hisi_acc_qm.h
> index f2885d60b468..2bf5d8da81d0 100644
> --- a/include/linux/hisi_acc_qm.h
> +++ b/include/linux/hisi_acc_qm.h
> @@ -589,7 +589,7 @@ pci_ers_result_t hisi_qm_dev_err_detected(struct
> pci_dev *pdev,
>  					  pci_channel_state_t state);
>  pci_ers_result_t hisi_qm_dev_slot_reset(struct pci_dev *pdev);  void
> hisi_qm_reset_prepare(struct pci_dev *pdev); -void
> hisi_qm_reset_done(struct pci_dev *pdev);
> +void hisi_qm_reset_done(struct pci_dev *pdev, int restore_status);
>=20
>  int hisi_qm_wait_mb_ready(struct hisi_qm *qm);  int hisi_qm_mb(struct
> hisi_qm *qm, u8 cmd, dma_addr_t dma_addr, u16 queue, diff --git
> a/include/linux/pci.h b/include/linux/pci.h index
> f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>=20
>  	/* PCI function reset prepare or completed */
>  	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);
>=20
>  	/* Device driver may resume normal operations */
>  	void (*resume)(struct pci_dev *dev);
> --
> 2.43.0

