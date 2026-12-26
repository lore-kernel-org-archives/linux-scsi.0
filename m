Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798249465;
	b=TbKWmLR6YjGHieAschx6SxDslKJ/YU/Ck9PWlUkQkx26PMUhhcN5LbIBgb+6mETxEISx
	 egtF+DGSPvn/5Ckjxqp2thPqaGHWih1psecKg2oEWv3sfMt0jkFRr+QLyi6TFUTKUR2Ob
	 Stn8CRXaZd6GHjnVlSJaCPGPCKvXrY1kvXFo92Sqmtj0TZtMWXuhWRQUlbB7A6ZeDmS23
	 3VF3jHN69OscIHHsHK0+R8Py0pxtdk6Gn6GqJ1VFjGqxfGet2IL4akNYcT2JC13w3/X0M
	 JBNc04N2i/cjJuKs9bNr5IOPml7E0KNVhgKIRubyrHSdSOSce1dULyAeCklXlI47nfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249465;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Subject:Message-ID:Content-Type:Content-Disposition:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=YG54sVvsroztqW6FaLd+Yv0YvUqLDG/1YQP2wpniCfc=;
	b=wo+YeYD+fS2fAsV/hrG8qachNrDlShrO7+urcEzxob+5QvsyGIYfE0notDsUq0lJLz5w
	 MGewt3xSeOgBHZ+5tLGoVGCdkqq4Eoc1oigXPNUlI95zAecH4dTwbMW63nuZpUAqZC8zv
	 q3/QQuuT46y/BXPld6sKVPUtwhE9D/gEqBbeyevoPE79cGbNZwOzGdUGgZVb9TjWXWlfH
	 wDKy/ZSw3PEL/EExF469tCL6MEZcItuJ8X6nao3KtWV6B0HFf8TE9dpNAIm2fdyMlvwBL
	 YG+mXXUoKGZMRF0+p6gDmU0hVQRR/j3jWUFDAHwKOAklAvXeXGIpFM7wP96kS6Ro/iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ZRxnX7w9;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nCSgQAic;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30F9606A31A;
	Sat, 26 Dec 2026 01:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ZRxnX7w9;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nCSgQAic
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798249464; x=1829785464;
  h=date:from:to:subject:message-id:mime-version;
  bh=TRsLIcDv64huhpeM3IDX7Aq9zBlRyZYcUij9wVeMlaY=;
  b=ZRxnX7w90FH4GJB89qxtfwgRexuv1qsqH8yV8sJH1SvDQPCY+8kjkG38
   ZjbcqGOf2JZWxacRnb45QZ6bw4UHSnuIPSKcmf+qyvQXuwtnWR2HVCS/Z
   7rOQb95ncxWZY3OqV5JbKpP8Ow+/xIqghG7oQqawIwYr2jbhRyOoo1DIO
   6CbVDFPDZ5LJtkFjIumfk2CuyR8ukFtnlLin2DA756PSCb9JQus7U1IHK
   DvwiDjq/E90P+vRLxpHAZU10Q28lfETCh7EgYjjTWC6s8NliSIKAk8YwM
   SuHZaiByWDNbKtSYz47wl1DEYmIGVlhsVrFdP0qziuHpubyHGPufnaimA
   Q==;
X-CSE-ConnectionGUID: FduADEV3TnqQea1F6Ul70g==
X-CSE-MsgGUID: +geNNzYUSfyCh56GCPAy6w==
X-IronPort-AV: E=Sophos;i="6.29,127,1794844800"; 
   d="scan'208";a="164283706"
Received: from mail-westcentralusazon11013023.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.23])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 26 Dec 2026 09:44:23 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UHP4/YljAC7BL9Es/fUrsuEzy4C2Sp7aMBf8Q3AdsxZObhxERiyiQaGTOBd1GEc3Qg+IzlNo/flBwJDaCUllhl29mP3jY8w7yBTp0ssTAgCzlhmKOR3L6Mr5cPOw7d0ds0+U4pw1+KaTzfSefC15m4MwQ55fXZ6O9pYHzQJg8F1/E4LU6o4mBHUIQdVJXbuGrrgPArAV09mtg6yHOslnpLJoZu3adzwRsPChsWiqZ1OnZE9+78kMhmNAsbEr1M5YtRsI5PZMMoKnp4eZVvoLHLDvUufABwVPGvHJptRx8yVjHoqmQqD/PmvdILo1uJRY7bBaicfK13LAAl+5ousZOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YG54sVvsroztqW6FaLd+Yv0YvUqLDG/1YQP2wpniCfc=;
 b=nf8YMLprM266JBX+259HdxYthMwQDMieITwUK9fGzaCZKgP0nQ3frdoirpnhF/fCdcPYQmHLSOd95cE/8Frpa/6yrHuHvco1Odgrva4gRfnjaGhiVZUGqBnsPuJLK7n6ek4VUzXzz28qn0bfuwB/sCfrNdy4s0TvuUxkZ+dw9vs8iW0iIP/MDk5Rji+cYXdivR5L8Xy9ocJA/Mw7Pl+SWRla/KbOhl84T2y8IY47XW0oLpvvbWUVmxCyYDMgbV7NLswAH91d/fJrilPWebbvdEuvXo54En/QhlEPGNQj7JJflhL3849OjQ11PdfnmmHOJlDUQgfyAkvNiTeGUTUOLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YG54sVvsroztqW6FaLd+Yv0YvUqLDG/1YQP2wpniCfc=;
 b=nCSgQAici9WfGE/hfCBb0+NVeVkGxutpxwG32B6V8xPvAbTa1SFSNVdp+jASHxqFjgL+pidvufjRLwvF8tru1dKGy/ceUFZ/2AVnlma5uwoSXjG1vITCnNNaIIhmZbEO8aCIwJEQLv8r3KGBW2oY9UsRqidhxxcGO06PLai9SSg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by IA0PR04MB8892.namprd04.prod.outlook.com
 (2603:10b6:208:492::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sat, 26 Dec
 2026 01:44:19 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%6]) with mapi id 15.21.0755.011; Sat, 26 Dec 2026
 01:44:19 +0000
Date: Sat, 26 Dec 2026 10:44:11 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, 
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>, "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>, 
	nbd@other.debian.org, linux-rdma@vger.kernel.org
Subject: blktests failures with v7.4 kernel
Message-ID: <ay8boX5j_rienSzB@shinmob>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: TYCP286CA0034.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29d::11) To DS3PR04MB10053.namprd04.prod.outlook.com
 (2603:10b6:8:38f::5)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|IA0PR04MB8892:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bd6ddde-6b5d-4567-a2f5-08df62f1c180
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|261223233116899003|376014|1800799024|6133799003|18002099003|261009223327099003|10067099003|261009221227099003|261009220027099003|261009223027099003|261021121427099003|261009221727099003|261021135927099003|261028144727099003|261022075727099003|261102123227099003|261026140227099003|56012099006|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	gzl9Lwx4lNoXwrakpvW5w1700iwpBJT6pIeojktl6Sd6RRtq2KHpmwYdthgj8HbLuskOLHZc4xVLLcgblo22g5UCA0/1CRnRAP2huuUx+wwVNaNgn6m5kI/mgWycK7IBU4MvBmBP+ePXpVTYfYV0qa7f07u3NFtYz5y+6BgQ9JoLjZMTN74/CAgDex4MbyJDxFMF6bvRBkgXWHSrO5DOce2NAPqWYud6tvLUVsrDkk1+wDqiuzqKxz0Wj/EghgH4+KCXTJQEn25ymiaXauzxcBZZD/BF0g0eWlOIunxAiDFqAn26+PCXExOnb9J/SV4/NwGnV5uJe4IPeqVneiGVxsgm1D/DbpYXFCdBJaCbPVlFmMYCsnBAoPWNXXQs+xNCCAnbZN4HEurLPf0cBr18sKtz37ckcT+0llg/bdhZaGOB1Wu+Vi2JvB3TK5uo8HBT79vW67HFIPZSrIxXa5Kd8yQjdBgj4ADDTXNkEypokSOajyPxYSN3x+YDz1fEvzFPS1+gRfw6GTIWT0e2Q2he+zMh2WehsR4PIzfaKQIO1UpzTVebvwKEMb9lEjgnUg2oLH6xiwabtOT5+YyiWsOdoX0D6Nx7A0129bRkbgCNx4vMFK5XtFWYyONHUUjlYKPc
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(261223233116899003)(376014)(1800799024)(6133799003)(18002099003)(261009223327099003)(10067099003)(261009221227099003)(261009220027099003)(261009223027099003)(261021121427099003)(261009221727099003)(261021135927099003)(261028144727099003)(261022075727099003)(261102123227099003)(261026140227099003)(56012099006)(11063799006)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?G36wVnn9cBMY2VGHRjqLO3XHAx1GbRPY5wv/arwU1Hqn8gADW33kFsHr0eHY?=
 =?us-ascii?Q?KnmHBocOXJyzvhSmeFTJKyFoo9Z91hHI2Htibh10sVJCgZhwhcbgmTBhqFaO?=
 =?us-ascii?Q?h+nbGx5FiugMRwX59ijumysOGbtzaOA0A9D9WWyhjFFKm7RnZ3HQz5PDyFvc?=
 =?us-ascii?Q?IHiZQozK/UOagHOD8+flE6NaB5GsJgOiu17PGQenzN9nT0QyfNeufa7n2ygQ?=
 =?us-ascii?Q?Ga7BKTpCoWJdpr6iDBXiZb8Psd5M48FCyn0TeUkOfqKeU1d1/3pLnVoBDvKF?=
 =?us-ascii?Q?ra5cN55hN9DG4wktl+6UV+nHreD29n+iMXVgReCqeeL9HXOPB2RWbY+p0Sos?=
 =?us-ascii?Q?+hfDzbWkwQSgsAEx8CGIjWveOjIwu9q6mUj14oIgeZjuixSsczoTRlqRSaE/?=
 =?us-ascii?Q?EyQiy78IfLH7hmnJHhNv5zwNkBOb4hPwFHTN4xbvn/xQyXUBjPOIJFQ1HUdu?=
 =?us-ascii?Q?vMHJo7gbuxNqwgQNCpHnnhcQeSn1DdIwGyLJCdDZ856BKsgOBtqR1eTz8ZAM?=
 =?us-ascii?Q?6aDhzaAbu5sUTIJqDjcebtFLxRr91R6/63YyDZsEm5fVw54FAq5Pu2syfvFf?=
 =?us-ascii?Q?efaFRnsKQaGBacIYFWyDQ+NbZSxvlzYEqWhqJRsB8dnk4oQ/rQn18Ex4q9B2?=
 =?us-ascii?Q?Sg5eFcbB7SFcLOcCw917LAtl9/+xYY1yPL+8xUs4QQsDV7Prz76tax5/yJUB?=
 =?us-ascii?Q?GX4mQolVBOrh9kOkn23VqF/m7wlI5fjqMRxc7ITRe4jQM9mwcWb1SwPvkDHU?=
 =?us-ascii?Q?ZVf/YD6ZWIkTJcSBSfJOosuEB+YKfD9ffkjX5woTmERvQ4AEFIQE6NFolxaU?=
 =?us-ascii?Q?+hFBRUoE8VvH/hYml2gRCLMHBtI40gMdjFaQPSt90E0ff5XdqIua9Kf7gT3S?=
 =?us-ascii?Q?Gtrtg6kTA3+NTlC9RynoWGB6sRMDe4NTOuXOHFgbSTIaUcnxwNECu4HItMfk?=
 =?us-ascii?Q?vCxfDrx8iYd3guxZ+PTv9FXK/r2WajCBWQKEGqvfWFLAwEjaF502V5kxTzh0?=
 =?us-ascii?Q?2Dc0UwR66TFyWcFuaKPI+ynQ3tfTTgBnDOjQPTxyFuqb4+VSJP0Thp7AJeZH?=
 =?us-ascii?Q?MsPsiHveuUYcWRd3KIjVPxk4w+3pAPk8ePWACoELtkqVNCOU984Wk7DwNRgK?=
 =?us-ascii?Q?0SzHUyjPTiCT2vXDb8nvfROEgl4J7F3i2fphcTSiwJZPuXnQ+XynU1/bkVOA?=
 =?us-ascii?Q?yfK4rK+Y1xrYO2A/yi5OggcG3D+gyy8th9zXbXihKW6B8vTw9s3Xzxrov8FA?=
 =?us-ascii?Q?RtE+NiDqdwgUuXyU9ITlHakRvao0iOuB77bfo+DEWCt2metAs4zzqYh25psz?=
 =?us-ascii?Q?EkABLm4KqisfV5T1y0S8G+vRbwgrBmBMUCqTAGWLAKmw4BiMExQCVi2/eiDd?=
 =?us-ascii?Q?4Vo7XM6N/07q5O9G5mkXVV01wchBWmRruuUotmKM8XruDgiBuGCEMOz0XQOc?=
 =?us-ascii?Q?gu33pvw6EN4sOOdzHsFNmcMepftCTiLFodPVIIbVZ48UNhv+mRBHfEMNKiAb?=
 =?us-ascii?Q?UTgziYwuGS0Z+bQM2HJjhLKPcifYr+WRkaXW6M+g3Xi5zljTFyHw8bSzy9Fp?=
 =?us-ascii?Q?1J3JCdYuwqaz9ws0cJ3CM1AoKCgYFn0dKE3fZjvZw2wY4wzGOO7XnGiXSDxV?=
 =?us-ascii?Q?P2UGPAelYbgx563i8+yjCvZR4btaq13KjMj6WSAXAA6njkyAt2iYieIe155p?=
 =?us-ascii?Q?2blI2EtQJH84374t0U9s3PIJ9qHT5jgnY2fu3nJqxujIdsXB0tM+Ud85llfl?=
 =?us-ascii?Q?BUQl4tZQsnvqRp3WldaS4M/snn8WrUo=3D?=
X-Exchange-RoutingPolicyChecked:
	RhOaAly8/SZHD9GUUe+4bfB95WPK5sphYumGNCzptpeCBX3YIRyEdatVvsI0q6ANjXwbY83ESN8YnU99Zt1c2pZOEYnzMbel5iftE+5DxO3P1O2hVrI8arz1ZURtaMpKfMPS7UlyvZ0OMyQgV+3b0+X55ky2C+HSmVLMUHryb54X6dImC8D1VhLy8tdeZoL7lQDTRiMM2NXAkL+AIRJcK4Ak1uJs61BpnUyQ+K1DygvQieCkW3MRwPmDMfIfophEx0Mhv9TToIqcDAHB76ImUPUJZBuXFgw6sHD8pVpcSN5B0Fk7aOOVULRUMjMZNFYtl1xeboZokTqIwPcESC0zAw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	cscHJMutxOlKziou0RKlLBaQo4sxU5WzXe1sQUBj0u1XbEdfK4zHah3/ZY9396wEDzy6+g/hdR35hg4CjqQ/0o8CiHagOSL9yoSA1CaE4U397rIM905UMZUYLL4ECZrF0z8KiddS16LyegKPD3uaiB4N7YtenNBUqZNgEtlruSvcQcvuhJX319uoiK29nj0LQDrHviqOZcYBX2MN+VEG56XesfH9P3v4tKncWC375el1/DZGzp3AJzANpc8tKllXQkoKUCGUZA8FHJSy3AKJvK52brFmDtm7Fyp9exeG6aO8xx9NmGxI70hJYWOGjC04jZIkDLvjQHn7CPplzrXgnp7oa2w3KKGLmrh/Pm/BaBMbZ9PLuOkUOrxrlGpWB8xXVAsojvXI5Jjh30SUkQW7vfgfSleAJd8h3+aydgDP3dLmUWJPW+TcKOizfs8DLQ1VyY3ILtcKkThuw1vfMHtd6rKtpXDlcvi2xo/Snvb86gu6c0WZGP3DINsABEsAQqTajS8Iutv7c7vhK4I+srVISGVpQgwq9ONzyYj0fd5N4bCWNPhggHcaICd290AthSXG1NGvW1goYH/C9QU5RRljzldOncQDeMHPVKMLV9N4PsuC3c0HOArEFPpNGIsatRgX
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bd6ddde-6b5d-4567-a2f5-08df62f1c180
X-MS-Exchange-CrossTenant-AuthSource: DS3PR04MB10053.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 01:44:18.8103
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3CJnB8bhvwtcODt2rF/cUpTHDgf0Y/GAIT09w9jJZXHH72pEc8sIiLE86BzXHOTk/a5BZxHV07WRBtnWNcPmLAii25cs+bPqhzYgEiVqgA0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR04MB8892

Hi all,

I ran the latest blktests (git hash: bf3b597fb2a5) with the v7.4 kernel. I
observed 4 failures listed below. Compared with the previous report for the
v7.4-rc1 kernel [1], 1 failure was fixed (nvme/037 hang) and 1 new failure was
observed (nbd/005). Fix patches are available for failures #1 and #2. Failures
#3 and #4 need further work. Help with these will be appreciated.

[1] https://lore.kernel.org/linux-block/avBz7uOGYo2y426_@shinmob/

List of failures
================
#1: nvme/004,031   (rdma transport)
#2: nvme/052
#3: nvme/059       (fc transport)(kmemleak)
#4: nbd/005        (new)

Failure description
===================

#1: nvme/004,031 (rdma transport)

    The test cases nvme/004 and nvme/031 fail occasionally for rdma transport
    due to the lockdep WARN related to the two locks nvmet_config_sem and
    &id_priv->handler_mutex. I posted the fix patch candidate [2].

    [2] https://lore.kernel.org/linux-nvme/20261220024133.2776223-1-shinichiro.kawasaki@wdc.com/

#2: nvme/052

    When the test case nvme/052 is repeated several times, it fails [3]. Nilay
    provided a fix patch [4].

    [3] https://lore.kernel.org/all/ar30Q5H1fuyFtDwM@shinmob/
    [4] https://lore.kernel.org/linux-nvme/20261002070249.338225-1-nilay@linux.ibm.com/

#3: nvme/059 (fc transport)(kmemleak)

    When the test cases nvme/057, 058 and 059 are repeated several times for
    fc transport, a kmemleak is reported at the test case nvme/059. Refer to
    the kmemleak record in [1] for the details.

#4: nbd/005 (new)

    The test case nbd/005 was recently added, and it triggers a lockdep WARN
    related to q->q_usage_counter, fs_reclaim and q->elevator_lock [5]. The
    failure is observed with v7.3 kernel also, so it is not a v7.4 regression.

    [5] https://lore.kernel.org/linux-block/axC0sbhx9y1UCNyw@shinmob/
