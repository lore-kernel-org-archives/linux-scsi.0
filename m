Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916399;
	b=0QyUISJsOFQ3F2NjG0JdvsUkAkzBpNrKnzznsnphqh5hWAgcwI0aq1QLq/iPNrP0KiLv
	 whmrrQ2Xi+j1ix1gO0P52Ma7aAHQueXEFmXmjo62coXLRRni3QlaJCN7x4lP9lhQnuome
	 T24g3puUf4dGcHk8v7XDOr2ChMsUhBTT594ZlcMWJ7zb0XAAUsSlCVERslsPMGGDyZf/k
	 1+pqpfcLQNtwbN5BH5aCAWxn7zZesJBrw4hv9QQvlfNhEvzE8CrNvz0OFmMvL2NF/gons
	 jdfyJjRJ0623E7BniCkoT52OCzySoXFmETjD4gOT0iRQLFaSYYlRQBMeI8BGWAQG2aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916399;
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
	bh=vMYTHX5Bp/aRLPSYC7Am58XN+4SMnF1MwBvdmGzGuyQ=;
	b=GLYax3KMPXCoOiyYL670xF1JT3MEHrkxl1gUi+sMLkqTwnRefMhPV6iFZr4E1z8HNOTd
	 E0rFzWL+sllPa8nYE0LBKKwNEzFmgpy8lGkaYG6s/gGBdaE/tc3lrEicKQbf1HlYAGZr1
	 jXVIiSrCFFISHV3QplW4BtdKKcFJRh7+7g1KjvXlLyGm02a9F8fE1YDCvmXbw+nRAzH7D
	 nmaPwqPdVsiykQIPS9nQzBHfgFeVij/+VjnhSw8RJKMx2OoIl0viX/4GnoWveJC6pmroJ
	 2gU13Oi7dbJj0DOHuWoMCKaLRe+H3rj4zCm22z47DYtpbtXDcpLrgW6pbtoqpjtzj7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ey/gRpO0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919A6606A334;
	Tue, 22 Dec 2026 05:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 919A6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ey/gRpO0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797916399; x=1829452399;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=vMYTHX5Bp/aRLPSYC7Am58XN+4SMnF1MwBvdmGzGuyQ=;
  b=ey/gRpO0OBmvOHbLHu6kkz0qahXaY+WYoqKJGfcRbspJSIwIhdwKU4vS
   mOBfM4fBfU3XtYxlFTJ/UavDaKXdKgplcwelX0FgIQtT5jJwBDyC2IJ0G
   OaMcgJAYOJce/uVPjf+S03gW7uGlQXoU1kzWtImVajN2Dc4NxbuU8GQRr
   wElFgDxMSAK+HxW23NN/tamsK3mSEGo+i9T2j/RP6dISCCZqKA5wQOVdH
   I72JNp0+/BlGG4rmqz0hbOKTBUwLNWjN10RRIe31NHRz88zt+/jFkFDYz
   Bt+ueJvqioZk/nFb7KF8ui+mOLXevxx88LIERuX4ghnFZZ/kNOgCSQeaF
   w==;
X-CSE-ConnectionGUID: a2T+wAO0QoyrSWRlCLTAQg==
X-CSE-MsgGUID: JcyvVoqTTYquYNeaE99T5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6879551"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6879551"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:13:18 -0800
X-CSE-ConnectionGUID: g3Iy5RlBTxyftl1FCCjeXQ==
X-CSE-MsgGUID: 7APpygytTBmtkXQ/xIweGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="15783206"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:13:17 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:13:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 21:13:17 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.35) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:13:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rA5CI/KVkecb9RBnGIGL39klp622x1Q6wGfoBsdhTIpos4mMXhlURzwSEu90cyvvKJTld4OG52oFZS4FBs+Ppq6/LaN0fCMMUSnRVbfHNuKtXGDX2UL5FIsqAM3W3zE0gN5ZVgyy3u0hqtjrKs9teq/B54T+1YCIptA+PQEz7aP0N5Lci/+27jZOzyq/T+Opvo/3plc2wh5KPJqZrrMk4C1ZY2nOQxI2vZHlk4dJ/cMXJBPm3L22fxUAFfW7kXX0/N/1lap/xXoiw58RntKk12UHRSJPaA74SoacpQjtv1Y0x6S+kwk2rQ9QXu+0rO4FnP/ScG4V1hBEg4YMLdaExg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vMYTHX5Bp/aRLPSYC7Am58XN+4SMnF1MwBvdmGzGuyQ=;
 b=dpiq19+61fsH5WyCkG76Py/2jq/ZMgNsDV6zcEbft9fw6aooaVS74+meQkrW/R5769YOhDIJ7QhWOW9rCYbHON8NFGUEhmw5VbGQUYIE0ATzEC1jt3YY5q/8ZbeFdJTdVS77UVvb/ou2V0k9mlJUKa5oJ62plZDD261QB2mSP2+knjfwlpKHkus5b+a02baVlh1fqChqQGAWCXmla5T/qgzgkAHtdRk/vgcaw4v+mYBTSPMpL0qyFv3MqzLeQv9ii+MJKgAanG+jpt696PXa7h40+ID1+O4jHqZhL268tbNhRoUkezBO0ZG3HR/CYC0meuED47nb+lzQQP3IGv5cxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by DS6PR11MB733940.namprd11.prod.outlook.com
 (2603:10b6:8:46a::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 22 Dec
 2026 05:13:09 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 05:13:09 +0000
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
Subject: RE: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Thread-Topic: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Thread-Index: AQHdjgdB6L/pX4vHpU6TH2LFGNlHWbdoigJQ
Date: Tue, 22 Dec 2026 05:13:09 +0000
Message-ID: <CH3PR11MB56689519877BBE2B048FF70AECE558A@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|DS6PR11MB733940:EE_
x-ms-office365-filtering-correlation-id: 2072720d-e4f1-4762-b3dd-08df5fea44f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|22082099003|18002099003|921020|261028144727099003|38070700021|10067099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261102130727099003|261102123227099003|261026121527099003|261026140227099003|6133799003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: lg9+3ufNjYcTH27HaZM5mFRH5x3LtZNTpYWR02l4R9+I9PtKlLRJ/m88Ea8LdWtcIiJqAf7g6VblSBtEn15txRbPMtM3DQ7cUaJCZpzsO1qcQIFRTDMrFxHVbskepFv7Y+Af2fiyNz0iAWxkp2N5Hb+xaR5LeO7kRIMxQojXJmFeZxY0qc+M7PFxeMqTx/hNnpkwxhug91/CYmdEvXUTTaAfuS/AU9PxLk5O7HRujmkm5qq3gvKCDMMHTrxrzqLUn41y5p7pCRzojwnz+MFEQQekV/J4hDTr+A1qgMXc7/IiNVYtRfhGF0vkO4WE+LNUopN5nf0PzF/Itbm4LoaeA6+hL6+O1Ht5XKYbTjCqKC79kkHSU7oR7vQb1mmUUMntW1UHVKWg3aWS8GXDZcZjsU1vwC1gKRHccA4fT4tK0OFieo97gdj3koG6fsWmBWesUh0mfoGC4oMkrRqLW2tZ60whro3HAj5/83I+Y2TmEfaLhqrAvnAWn4clyoX1lc08hnqp+r4Fvin83xdUqZ6ChuRrEs26QH9kWYcHsbtknQONe9g8EdrUJw0T2Qgom1SHESFib6GPcwAN2ZrxKRZyYpuSQXIpgAZVE/dTt3J8LW1wYCp/zcKz0mEy3GxZXK2w/crp889kteYAs4vBVLq8JcSPelDo89UTvUDEIscUU4HHg04FqELs1frYo6azIHt60p6sa4rlzmmvx5NNqOU6cHRpUZ2OxwpOhGa7VUbZi6t7JYaJzlplD6pfZgeeTHIV
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(921020)(261028144727099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?7xOCTr4jcoIAv4HXWDf7kHZRxRTB4vgPXTjf5P1YF/tPHpdCRDMS3D8ljNll?=
 =?us-ascii?Q?j1uhpo6AaTJrh0LnFP7ZNf78numCftclIYPl6/bVqQ+CVYfOijFaufJZAh8E?=
 =?us-ascii?Q?P23tKptT1JqEfZreYHOAqKfFW5dhIWWNv9rXvw91Mddetiy1b96ZobnNW18e?=
 =?us-ascii?Q?fnRqW89NF+zbb/GDJiQAjn9tIAikAVofc7IITK2j+OU1wyJ8WIsaDObo2gZp?=
 =?us-ascii?Q?SSnejmHjuC0i4NMsHzX6DDdUghSLoDkcDkyWLM4PHaL/dwzJetcs18dZEHhL?=
 =?us-ascii?Q?6ldtf8fVIONygTaJyKbrfpOhk3gc0x+zSdjjMGf0xNODaH9Zcb1Jxvz0NB2J?=
 =?us-ascii?Q?1Ve5IaGmeh3fi+pWBP5WvQDsIuoT9M7MNEuaRPQqXDwLac5scT1hoctYLPr5?=
 =?us-ascii?Q?1cMIW7VPM3+UD6rznD43jgrTIjA8O23pPicTf4YELL2AAzFvFnbN03/bzGbd?=
 =?us-ascii?Q?P8F9oYhptS9oJHd11ydYn+Wx7LAmLpfZItuiDpIU2ZMs0uYZAkJvl2nKsQNx?=
 =?us-ascii?Q?27/BQuinjN74tyaFdkJduM3yJyCA4VDcAccNm/aY2wXeO+jfB8tIx7j0klu/?=
 =?us-ascii?Q?OZ4gNeJqdSWFAlUbztv+Opw9kWasSqX985+CNhffq3O6dPMRJissLTxBS2sg?=
 =?us-ascii?Q?rAv68bCSeeJvQ0f+UaLMpi5XH+uv9nFjcRJhYiJwRzbhFC+61cDWmQmSrpob?=
 =?us-ascii?Q?xwddbQdlbXgQwXPdqBtoWIi4tIz6xUvRc4MayaHiXfQ3+yOuZuD+BerUYx07?=
 =?us-ascii?Q?4D3bQy8tuV0dNAA+eprYyb5cmj5PWyCmVdjX9yrsjRyf/NyaIv5NLE+sNRCA?=
 =?us-ascii?Q?SB+B8jJpFLquS9sDIZnuIeqtuoXzNba2/wNyxYeCZ7D2J1NT6vdeOiq6eiPO?=
 =?us-ascii?Q?03tMiVpiMT3wS0TUyWrBNS5RvOd9MZQBhDL5V3A3yi8qvCVJ9NQpe+jrQ7Bt?=
 =?us-ascii?Q?PjTrsSMh4EopaQTbvEJgDhOBwDeHFwNKKu2ERiokgsTbMhAQrCHxyO4jHWr0?=
 =?us-ascii?Q?W3R2WFM405H93piRMcZpl1cSXDGIr4UG0FrXmB7wieZv9YpYXIQshcOx0Pwt?=
 =?us-ascii?Q?Vn+dO5QeEedX1NWsBsTw9ueXkLBxx4LRdL+GqDEMoPRJ8lrR4KR5wUMemCgj?=
 =?us-ascii?Q?v3j9NU0s7e7+QFXY59Se7bd4BLXV+ZbU/mGlJlV5D5XGTrC1G0vrTY/hAfIV?=
 =?us-ascii?Q?/we1lDToftFE9Xs9CukER/w9QmIlaK5tqXH7XvsnMksNSjJqDSPr0q2/d0vc?=
 =?us-ascii?Q?sSmU1PmzhCzbbnHoVpBcoBOtLv9zYtInhIjD7M5QXUL5kOu+3kOPc1naxCBg?=
 =?us-ascii?Q?VEMIOhICa9DlHpJyDl87oLVK5hcdloOP6ry3oOdQ711SkHp9ho6GI0UpT2aw?=
 =?us-ascii?Q?wJSEuef5OmaTG/7o97JXFpoC5+bqoZcDQc+ASwa/+dhs67TraxFRjOQZjY28?=
 =?us-ascii?Q?gElUiaswnH0yfcvd7GlZaN0j62g1FryWBcftzqGAU19xY89vmdiemo4umpZ7?=
 =?us-ascii?Q?3EzNhZ7VHPzWvuTqXzz6R5aeJaIgQkWFIkEPt1iRuXnqaOY6j67s5mGB+CdA?=
 =?us-ascii?Q?cRVqIpdGHLZ+g2DC6Yvk5jFAA3kvcNgr1qPxoMzmUkLKmQtqOKFlJv39jzPt?=
 =?us-ascii?Q?DNF5o4+XV3JGol8B89rhBWJpzCcDCuPB4lTuYK6vMvElp+Z+wSbmpgxAXy8v?=
 =?us-ascii?Q?2J1k3EiWN0mNwa5OSW1MYagG1DUdfHtrWsJxL97gRGfvHBbvAhqR62tLoztZ?=
 =?us-ascii?Q?/6yF/ji7EA=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: drBUujEYoagnJw/w4qRSWinE0doWBMDKD738wpsYaHto8NYK96zC6uRQr5Oh6naG5INIpvpMnSAOmCV7m09OErBFTM6hK+7VoZKmiYxwB0GQ/KTffGaS2OsPL+WmH2xfqbldHjr1wOzaN3/vllnqsSpq9zA/4wcBD0CanmPGF9jNHIo3fxZl1L+HlcEdAsa+CT483FcWTM/XrBTzbH1aJuSsN+4gkEqFfR73lCpo/CkbWYied3nWedu5XAKSPqL73oviW+RIEbmrdsmfXY465GhtxQ5+8x+/Pr3huk6kKWsr7epIi+wSOLvgSAXJuRLCoibJ9UBxvS13RAsmBsRLSg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2072720d-e4f1-4762-b3dd-08df5fea44f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 05:13:09.3887
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QIs5Zd6H4G0QM7i2q35ly6s6qWDTw0MMh8z+kp8HbDsQrZ0TDe1WgRt8HfyDqj1nU3eg03oNVAF3QwV6Yi1DIvc7gemDe9H+2URsJ1VYQpo=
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
> Subject: [PATCH v4 1/7] PCI: Report inaccessible devices during state
> restoration
>=20
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
>=20
> A device can become inaccessible at anytime. Continu restoration can
Probably "Continuing"

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>


> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of
> each other.
>=20
> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
>=20
> Signed-off-by: Richard Cheng <icheng@nvidia.com>
> ---
>  drivers/pci/pci.c   | 18 +++++++++++++++++-
>  include/linux/pci.h |  4 ++--
>  2 files changed, 19 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c index
> 7c6f2aba8144..ef274cd4e48c 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -1880,9 +1880,19 @@ static void pci_restore_config_space(struct
> pci_dev *pdev)
>  /**
>   * pci_restore_state - Restore the saved state of a PCI device
>   * @dev: PCI device that we're dealing with
> + *
> + * Return: -EIO if config space appears inaccessible before or after
> + * restoration, or 0 otherwise.
>   */
> -void pci_restore_state(struct pci_dev *dev)
> +int pci_restore_state(struct pci_dev *dev)
>  {
> +	int ret =3D 0;
> +
> +	if (!pci_dev_config_accessible(dev, "restore state")) {
> +		ret =3D -EIO;
> +		goto out;
> +	}
> +
>  	pci_restore_pcie_state(dev);
>  	pci_restore_pasid_state(dev);
>  	pci_restore_pri_state(dev);
> @@ -1905,7 +1915,13 @@ void pci_restore_state(struct pci_dev *dev)
>  	pci_enable_acs(dev);
>  	pci_restore_iov_state(dev);
>=20
> +	/* The device may have disappeared during restoration. */
> +	if (!pci_dev_config_accessible(dev, "restore state"))
> +		ret =3D -EIO;
> +
> +out:
>  	dev->state_saved =3D false;
> +	return ret;
>  }
>  EXPORT_SYMBOL(pci_restore_state);
>=20
> diff --git a/include/linux/pci.h b/include/linux/pci.h index
> 4c1b1e557a60..f4c86ac3dcfa 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -1528,7 +1528,7 @@ void pci_unmap_rom(struct pci_dev *pdev, void
> __iomem *rom);
>=20
>  /* Power management related routines */  int pci_save_state(struct
> pci_dev *dev); -void pci_restore_state(struct pci_dev *dev);
> +int pci_restore_state(struct pci_dev *dev);
>  struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev);
> int pci_load_saved_state(struct pci_dev *dev,
>  			 struct pci_saved_state *state);
> @@ -2213,7 +2213,7 @@ static inline u64 pci_get_dsn(struct pci_dev *dev)
>=20
>  /* Power management related routines */  static inline int
> pci_save_state(struct pci_dev *dev) { return 0; } -static inline void
> pci_restore_state(struct pci_dev *dev) { }
> +static inline int pci_restore_state(struct pci_dev *dev) { return 0; }
>  static inline int pci_set_power_state(struct pci_dev *dev, pci_power_t
> state)  { return 0; }  static inline int
> pci_set_power_state_locked(struct pci_dev *dev, pci_power_t state)
> --
> 2.43.0

