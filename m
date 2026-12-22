Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972028;
	b=gs2U7igEbb/qolhLbBJb61nGBP8kXxNGEjPulXOZmmRizPpp6Ncd3RUoPbtzeyoXQXvN
	 6Xb+RJSiQ0kzlWDYudYDYGwXRwjEKPFS5oIcwvioSiJtJ+rbSYeagiyxclvh5fZyvFYj/
	 RhpYzxrObK9/7qNE1vgO3sv1h8WGbcdyxf3iIMZqocaHcWSHJLl0oRDqjm8vIqicJceM0
	 0L2ao8RiECl9uKSLoEJrci+wAebH0Eh51ydUd/fbzFhyWfEJPnvUBW4CD48qaMLDnjiAj
	 /WNloOFJJ84RlnR49YEA1noUxZFD9JUz11ER/IBw50k+BzDSX/WamCtpyO8SSMNtC7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=V94gEo5GVb03UBpleaLvXdVkayBgWfoIt/RR/sOA10s=;
	b=quHLjiwyYgy7NO5TIiPnbVV50PqRQ5GqlC31ysFEepCbF1J2eDffbIFyBqE//pJ1Ofef
	 FEv4eOfbuFbu0tRjYeH4j7e3ZEkKUPfQEnnYcg3IOpM2SPpiFSO3LwNl1RixfOU5Gdqoo
	 vBY0+xe3E4elZkpJOuqftmzCrXum5WTjf4eEzzOaOR4xmyV317U5/iArV9qq+96f3h8eY
	 2eGBYaQl6MZ5ajj3RF3pLVWeejFYu5NLL1G/hlnbX98/Psh3Tn/LiR1AwlYSn9T9D6+97
	 KuvNAJMh1EyYatrX2yH63dmKPDhAEqsnhjjW5OgXXhxQpvRghEvqFbT1xj/RFVFfI/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=hIsNhQoe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.88
Received: from alln-iport-1.cisco.com (alln-iport-1.cisco.com [173.37.142.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE718606A31A;
	Tue, 22 Dec 2026 20:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE718606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=hIsNhQoe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=6714; q=dns/txt;
  s=iport01; t=1797972027; x=1799181627;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=V94gEo5GVb03UBpleaLvXdVkayBgWfoIt/RR/sOA10s=;
  b=hIsNhQoejTmzs9UrmLGESHSq00C4Cw+rSoGv0ST18z3wd4gxFFK0J3Fh
   X4e6M5V02O1xS2Fs6AKHa+F+/yam96RIOGhCbSNiq1cdwmezGaU51tMJI
   7x2sxJHLrm5EwoOxqhHH+ZMC8SCYXf4yWrccMeYuZtAPOlSLJRpmY83cF
   BXl8uLEAjB3dSS79Au2AzShcKUjg6Qr0be0KBF1u0jQ2CA7RyaTGCaAGa
   +Ypj1LAmnmBIoq2dCkMmRH9RCccT/2AnuJdOs01jdrOg3pFXlsv7NnCpo
   hyovlgNKkubJ39dXhDxyxqHNaDi3kOVcdLAlIrteTMX1QbFVDrsHy0xyC
   Q==;
X-CSE-ConnectionGUID: lZavZtWGRnyob5/b1gVc5A==
X-CSE-MsgGUID: ijKY1hp5RQqQTZnZbe1BMw==
X-IPAS-Result: =?us-ascii?q?A0BrAwCo3ipr/5AQJK1SCA6BIIErgW5Tgi5JhFmDTAOFK?=
 =?us-ascii?q?4h6A5hHhWKBfgsBAQENAkQEAQGFBQIWjhACJjQJDgECBgUBAQEBAQoBAQUBA?=
 =?us-ascii?q?QECAQcFgQ4ThlyQEgEBAQEDEhEEDUUQAgEIDgoCAiYCAgIvFRACBAENBQgah?=
 =?us-ascii?q?VUDAQKyGnMCih16fzOBAeA+FYEKLohkAYFyhCaEZScbgg2BFUKCaj6EChIpF?=
 =?us-ascii?q?YNFOoIwBIIigQyQJYooCUl4HANZLAFVExcLBwVjQkMDKi8tFg0iKQUtHYEjE?=
 =?us-ascii?q?ikXER5YGwYFEiAqQENEBBOBEoEDW4ErJl0BAh9ELRWBdQKCUIEjXQIBRkEOB?=
 =?us-ascii?q?0VTCRYPPgUSRyQiCBIJARMaLAqBGjU8CSY/FQxbDAsaBRlHCAILAgxxKBEQE?=
 =?us-ascii?q?x0cJC8FFyY8GweBDCccGhYOAiUGEx8LgQIYBQdmBxUnFhJzPTcVGQMEOnsFl?=
 =?us-ascii?q?UmDEBOCCQQnBYETHwFCkm8HOYJsSZpAlRkKhCOiGBeqcy6HZpB0I6h8AgQCB?=
 =?us-ascii?q?AUCEQEBBoFoPIFZcBWDIhNAGQ+OYJJ4CQG4BXo9AgcCBw4DC5FoggABAQ?=
IronPort-PHdr: A9a23:mtr7PBOLxZfXeehwHTwl6nc2WUAX0o4cdiYc7p4hzrVWfbvmpNLpP
 VfU4rNmi1qaFYnY6vcRk+PNqOigQm0P55+drWoPOIJBTR4LiMga3kQgDceJBFe9LavCZC0hF
 8MEX1hgl0w=
IronPort-Data: A9a23:/lelH6Ag+9Dq4RVW/0Hiw5YqxClBgxIJ4kV8jS/XYbTApD8khWEEy
 WNNW2jTafmPZ2enLtogPti/oU9X6JbXy4JkOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX/gWYuWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TEx8dnEnMqAqIi/PdwCzwJ/
 6UXFjtQR0XW7w626OrTpuhEj8AnKozveYgYoHwllW6fBvc9SpeFSKLPjTNa9G5v3YYVQ7CHO
 YxANWYHgBfoO3WjPn8UAYgineOhhVH0ciZTrxSeoq9fD237nVApieW1bIKLEjCMbcRXvXfBp
 nqbxV3gOy0oMu6VxGOv123504cjmgu+Aur+DoaQ8v9snU3WxWEJDhASfUW0rOP/iUOkXd9bb
 UsO9UIGqak06VzuVdLmXjWmr3Oe+B0RQdxdF6s98g7l90bPyw+dAm5BSntKb8Yr8ZdpAzcrz
 VSO2djuAFSDrYGodJ5UzZ/NxRuaMikOJmhEbigBJTbpKfG5yG3vpnojlupeLZM=
IronPort-HdrOrdr: A9a23:434sUKEQYzoYV4EDpLqF55LXdLJyesId70hD6qkvc203TiXIra
 CTdaogtCMc0AxhJk3I+ertBEGBKUmsk6KdkrNhTItKOzOW91dATbsSobcKrAeQYREWmtQtsZ
 uINpIOd+EYbmIKw/oSgjPIburIqePvmMvH9IWuqkuFDzsaF52IhD0JczpzZ3cGPzWucqBJbK
 Z0iPA3wAaISDA8VOj+LH8DWOTIut3Mk7zbQTNuPXQawTjLpwmFrJrhHTal/jp2aV5y6IZn3X
 nOkgT/6KnmiPem1x/a2VbU6pRdiPHhxtFACMHksLlVFtzrsGmVTbUkf4fHkCE+oemp5lpvus
 LLuQ0cM8N67G6UVn2poDP2sjOQkwoG2jvH8xu1kHHjqcv2SHYREMxan79UdRPf9g4JoMx86q
 RWxGiU3qAnTy8o3R6NouQgZSsa0XZckkBS19L7SEYvCLf2XYUh6bD3OnklSKvoUhiKs7zPW9
 MefP00rMwmAm9yKUqp/lVH8ZiLQmk5GAuATwwpv8yY1CUToVVCpnFonvD2Whw7hc4Ao14u3Z
 WYDo140L5JVcMYdqR7GaMIRta2EHXERVbWPHuVOkmPLtBNB5vhke+/3FwO3pDjRLUYiJ8p3J
 jRWlJRsmA/P0roFM2VxZVOthTAWn+0UzjhwtxXo8ERgMyweJP7dSmYDFw+mcqppPsSRsXdRv
 aoIZpTR/vuN3HnF4pF1xD3H5NSNX4dWssIvctTYSPFnuvbbonx8uDLevfaI7TgVT4iR2PkG3
 MGGCP+Ic1Rh3rbLEMQQCKhLE8FVnaPia6YSpKqjdT74LJ9Q7Fxjg==
X-Talos-CUID: 9a23:nGe3SmAsfXF7sK76Ey1V/VAmBv8KSHvMy32NZEXhBlhiFZTAHA==
X-Talos-MUID: 9a23:0Flf7gSA3rSJcszfRXTthhJTbcdwvp6XEXkxo5M0scTdHwlvbmI=
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-07.cisco.com ([173.36.16.144])
  by alln-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 22 Dec 2026 20:40:21 +0000
Received: from alln-opgw-3.cisco.com (alln-opgw-3.cisco.com [173.37.147.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-07.cisco.com (Postfix) with ESMTPS id 3AC2318000351;
	Tue, 22 Dec 2026 20:40:21 +0000 (GMT)
X-CSE-ConnectionGUID: kHO8LgO1QUqFQPRV2JvmlQ==
X-CSE-MsgGUID: OXIU8l6WTviH2Zh7uxoc3A==
Authentication-Results: alln-opgw-3.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,121,1794873600"; 
   d="scan'208";a="74906769"
Received: from mail-westusazon11010021.outbound.protection.outlook.com (HELO BYAPR05CU005.outbound.protection.outlook.com) ([52.101.85.21])
  by alln-opgw-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 22 Dec 2026 20:40:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OfgPtl8YD5Gz9OOxturrn+7O+mkRcqvE+yUuNm57yd5DYcottBa0tY4ueqFB2+88HqovGF8xoYBDufg9BkJbteAzEAjHHblSAxu5ZsvMHv4Q/Xyp8Z5bDkMmiDE2KLjPGxA0yYOg2JePx0WMS2YJq245dvcGJkuKIx7JkArxkcLtaQzqQZPB3CYPmlExo2bpGWeXMlFoZyPUZUp6AnglUwZ9VckZAt8rUOWEyy8we7UgVbQKETrCzN5+JiYOQwAyBL7ridEKMS2Z6DjzhqWm/R7IAZrxdOYrsCF9MHBcsmaYezRCMNpoE7mkhgxTyT+ZTD0genz0XZvd3McVONERiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V94gEo5GVb03UBpleaLvXdVkayBgWfoIt/RR/sOA10s=;
 b=modemsh3+DbKuZkVEKes1py1LlZyUTlp9ymPtChujZmVXwwZOnu+w9+V+4A+RicgOYleZDiur4KwrJ713H+o26lDhtlZFouDWmWRgKLSUBHJN7gtl8PQ7/IKAYMZBn8hSxoSZZBrC2EZrU6BIi1PTZVFS5JjMXl6/wcjxnnbqk0pDmSsa3sxp70pJ001x7UExKxTMa65YgEhUoMguu98RpNKG47vYvCJtDmvXfZ4zL+Ce4g0LIG0CsQcYidyDk5VoAdiv0j6rBdb6nbXSiPeya7TG0i1exDj7yNh+1v54L/A1C4/lUDNN6NSOeqjcF1YihzTgEFUf9y/e2X3dUpiiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH0PR11MB5904.namprd11.prod.outlook.com (2603:10b6:510:14e::14)
 by MW4PR11MB6982.namprd11.prod.outlook.com (2603:10b6:303:228::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 20:40:18 +0000
Received: from PH0PR11MB5904.namprd11.prod.outlook.com
 ([fe80::eab9:4e8c:937d:b7e8]) by PH0PR11MB5904.namprd11.prod.outlook.com
 ([fe80::eab9:4e8c:937d:b7e8%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 20:40:17 +0000
From: "Karan Tilak Kumar (kartilak)" <kartilak@cisco.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>, "Satish Kharat (satishkh)"
	<satishkh@cisco.com>, "Sesidhar Baddela (sebaddel)" <sebaddel@cisco.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K.
 Petersen" <mkp@kernel.org>
CC: "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Gian Carlo
 Boffa (gcboffa)" <gcboffa@cisco.com>, "Arun Easi (aeasi)" <aeasi@cisco.com>,
	"Arulprabhu Ponnusamy (arulponn)" <arulponn@cisco.com>
Subject: RE: [BUG] scsi: fnic: deadlock calling timer_delete_sync() on
 fdmi_timer under fnic->fnic_lock
Thread-Topic: [BUG] scsi: fnic: deadlock calling timer_delete_sync() on
 fdmi_timer under fnic->fnic_lock
Thread-Index: AQHdkYt61v3HPa6ubUWC/wUcS5akbbdpha2g
Date: Tue, 22 Dec 2026 20:40:17 +0000
Message-ID:
 <PH0PR11MB5904B34C8C59887C67A7C0D1C358A@PH0PR11MB5904.namprd11.prod.outlook.com>
References: <179788558578.243262.2978640593249066938@whu.edu.cn>
In-Reply-To: <179788558578.243262.2978640593249066938@whu.edu.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5904:EE_|MW4PR11MB6982:EE_
x-ms-office365-filtering-correlation-id: e7e47db6-b953-4659-4903-08df606bca1e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|22082099003|38070700021|18002099003|10067099003|261022075727099003|261026140227099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003|261021121427099003|261028144727099003|261021135927099003|261026121527099003|6133799003|11063799006|56012099006|5023799004;
x-microsoft-antispam-message-info:
 jl+hNu5mQB2d/5HhuRkPFBa9aIQBccG7lXrKnZpvP5QiSUChgn/yhjbffpyrP9dYYxarR3dVO+PJ1+lMRpCrK6KT4k6dxbCzil1JW2/sXNrvwS5PWelQe6iMRC3v90MxSDXIhRQ5oiSrVyiDcnjF88xFJLqH9tnUJ2kkGlApd5f/8VM0sNLvBoYku3Y0zQSnHvHf5iR//rZJ1e78l7nwW7YqadbxdV4cpccBQZf5oIWpUUMWBmutN7mVN4bjVkUmV0QtTA0vdbC/cQnnMEP+6I+J+wfsB0Bnjwx8UvTvVlIBmu7y6Nv0kaO6eHKyk9TL5R0p9/NTVEUyVoV5LO/qd+NP34yAPBqc23QeJLOUGDN61+ya0d9cP7Bo1ht0yDbFhYlFW8AhQLf6TyXGxTOZ3NfXBC9hvdo7KHXBz7Pmg7Cu6uSAvK3cjyzkMQJnnCnUMV0Q0rxPV7Shqik2Xr1dpj/gA9UonCRe2y4ZVwV6Mjfzi3ZUnFvDwU10cHsv+1WXaT3WGigFvr6lILPR+btOCm0Q36GZjdCWwbCmq0zhoIwaW1c3uM7lkgnNfrwNm5G08KKFO+k3Qrgx1iejlo/SNZc99eucwC1T22C5/+KwhM/88bMHKorp4pHyGOqLhV3FkuVf8zjq8zgh6m6v4b0HWP8ObS5aZ6uuYoPYynT/Z2H9yf1cbMoEEsFj/qdjwbyaI9KBQh252lDTOpX4ru9BNLmxLvaPqmH1v6KKCfW2iqg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5904.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(38070700021)(18002099003)(10067099003)(261022075727099003)(261026140227099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261021135927099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aGxFbmlUbWhJUHVCdUs1RVJ3UzdsVEZLNWRmb1puaUFVYklmZktIZGd5ZFRH?=
 =?utf-8?B?SjEwaXZMRENWYVNuMEk5bXEveHZrMnpDc2hnVjFIREpHZzNoTTFaTmJETmVR?=
 =?utf-8?B?TmY5TzBrV1hrYVJsWStUaHNoS1k1c2s1bXBWWFQ4YTgxbUc5OTEwakt4WDM2?=
 =?utf-8?B?WUJDbyt3TWpWbnNUdXREK2FJSThlWWRldm50Wk1MWFVGeXdscC9wTVJtcy9j?=
 =?utf-8?B?MTFZdlVnSlZjdzA0bVh0WmI1K1FYbW1oY2Vxd3NWMjRUQ2orZWgrUElQT2RQ?=
 =?utf-8?B?L0lCRDA1UVpPZTYyckVDKzAvLzI2YkhKY0NYTThWeHlTa2MycW9rTXZZVmls?=
 =?utf-8?B?ZXN2RENUdi9kK1pZR2xIMGU3dEMwdHk4NmIwU1RQOWRCMWFXSU0rdnB3eGZi?=
 =?utf-8?B?NEVpc2wrbDBPM0djQTVUMUYyRGNoMXNDWS9UVFB3SmZLWFJRWlBMT2ZVY05o?=
 =?utf-8?B?WTF0VlBad2p3MmJjLzRXNUFuTWc4TitYajRkSmZ6a2xxbFN3QTdnREpEZEZM?=
 =?utf-8?B?SytIYkZJUytxVm1DdE5YUE1Qemh6NjhjQm81YVQxTmVNdXgvamNqbC92Kzk4?=
 =?utf-8?B?N21EVWtHd1p6K3FzS2Y0TGFHemNtUWtXQ0s4SXc4Qkt1bGxZQTY3amIxUnBo?=
 =?utf-8?B?a3JpS09yU2hMTkF0TmVXbWFnSHRCSUc4OGs1ZVpLZlhPYnJyVTFCS3pRN2x0?=
 =?utf-8?B?aFEyMEErNnJpWUtCOXpOeVA0WS85eHNJUG5JSlZqamlSZ1NXdXM2bUNaVWl1?=
 =?utf-8?B?Zm1nZThzbzMwc1BNazdGK2NDbVc0N0ZuNktXY291U09EcTE2UGh5ZTZDdHVs?=
 =?utf-8?B?SHAzMy9GOGZOV0lySHpLeTNWOEJNYnhBWldHL0RBNHN0STZwNW1zSmRQbWJL?=
 =?utf-8?B?OHlLbHduK3NiOFBXbWRVRWpGZWF6ZFlSdVZ5SzdZdXVKN041RjQ5eUNkQldC?=
 =?utf-8?B?K0x4UmhoUTNJOU5rZ0QwcXJYaEFLRkMxVGV6WXRPRFozRzVNbGp1VkRZSkxh?=
 =?utf-8?B?QjdQUDQ3RTF1d0pvalZYVFFHTWtVU0g5L1Nrck1KMjB6b1RwNzhMZmZ3YnRZ?=
 =?utf-8?B?OUFxUXliMEkzenk3Zi91V1hKZEx2OTlFMFMwQThSeDhlenp4aWw0STB5cEU4?=
 =?utf-8?B?NTczRHRwQWMvQUVjUzUzRVp1Umt0TGVFQ2lmRDMxU2JBcVM0cXFneFJlTXNU?=
 =?utf-8?B?a3Y1MTRQSitJWGJRelZOMVRFMUJRL2kzd0ZKT1BYQjZyTGJ5OHBKcXhNalNF?=
 =?utf-8?B?djhqZHFrL21wNWtQa3Rhc2s4a2poemJWbU4zY2s1QUttUGtRSDl5SE5jTjFj?=
 =?utf-8?B?L2JnbVkzOG0va3YyUkVocnM1SWw3dXFrZ0lnUW5NRnBaWEdaRGpTMXlMUkI1?=
 =?utf-8?B?dXdqcWYwc0djUlNEaWorNFRvL05FTmJ2STNjdktsZ0w2YlhwVmhGV2k4NHNh?=
 =?utf-8?B?bXdSVWZobENaM2lQaEwzTkR4R0ovREpOcDVPWkdaYllIUEpDLzl3QmNhWTVU?=
 =?utf-8?B?RU0vckFLc0cxd2hEVnMxVW9YUWZkR05BM0pOM1dQbWNHNllsNWhDUjhMY0ZS?=
 =?utf-8?B?b2NjVXM4WEt3V1hYTGJ3MWdUOTQvTEg4cURnQ3dKMW1aRDZBUjNBRkZCMzcy?=
 =?utf-8?B?UzE2elBJd0FSWUdrMWhtb08xT3dLVENpQnVoZnZub1ZxTWJnWWE3NHVTWm84?=
 =?utf-8?B?QmlKTmNVeUhoN2VUdWVBejlZS3hkVkpDb1dPeHlSLzB2dkZIT083ajVDSGNy?=
 =?utf-8?B?Y0duTGdHS3Z6ODR1RUVsVW4vcGNlaHBFNmlFY1BOd2w4VnplR245MS9Vd2U2?=
 =?utf-8?B?ejlsUGpadnFNaklzTW1PV2ExZHIyMERHVXFsYW5jRzZKZ0Rubnp3YmJHN3J6?=
 =?utf-8?B?U3RYdGgvYndFR2U4bUdiQTJaNmcyelFqQXAxSFhvQWh3RnI4aUVmcUVuTk44?=
 =?utf-8?B?UmlCMzMxaTl6aGUxeE0wekNWRDBqSG5FQjlFbkNFclA4QlltUTB0RmczbzVP?=
 =?utf-8?B?UE9pQit5ZmtqZk9GV1B5N2JWd3cyUXpnR0NCdmtGU2wrUDVuSW5Zc3ZHV1RK?=
 =?utf-8?B?N3VBN0VkY2FFVDkzVGZ3WHhoWEJ4d0p1YXR5ZmlqN2g1UGFkb0VYeXRHN25F?=
 =?utf-8?B?aytHaWtzcE8xVHA5N0dkUXBycnc2UEhZRWJIMnBCNjQxSmVwQWpZTWZzV1F5?=
 =?utf-8?B?eEJYelBVZWJHbld6b0ZEaHZoNlVqc2tabUUzNThpTVR1MERnb3dQeTFZSjRU?=
 =?utf-8?B?WVdydUlKWDVBWWsyR0tWU1lRdktTNFFzb3luR3JUbjNodHYvK1lXTWlnNFly?=
 =?utf-8?Q?htDerSpuoLJ2P9bOLi?=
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
X-Exchange-RoutingPolicyChecked:
	LH9+yTcLtuEGhLuUCT8r4MdAXVD/6zX9n+eqGEG0a6pZXEFNajduxsPokm+9ytms5yJPjeZ6lKTfukdiUQU9bHbu4vJdIEKpDlNL7WXx2Vfq5DbAYfZNNXSql8+K1VwCIjaM0uk4H8IWWV3LIefC+Rinlw+ZW63sRKsLoMXm+qAwgKe2KncHBMYdC0botB2uoeegkJIR/9WBw5iXexQXgichWcROzK+lX3/S7AiLqPOno/B27onyMVMDZ3O3361wj4Fw7dhzE2cwEIZcdzxKQegmowUgMxHTxVHS/Bn8yi7P9j97BD/iK+17RTTP1qvZn6aOUF4uyoBHQQizEEmCkw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5904.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7e47db6-b953-4659-4903-08df606bca1e
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 20:40:17.8334
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aOOXQkXot0Tmb/88IS4qDsF3f5LoKs96ik53SUzSjk4c9HHlyNatBfB0Sq3BV01v3JkHn+Umy42jRx8nhlwyNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6982
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-3.cisco.com [173.37.147.251];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.251, alln-opgw-3.cisco.com
X-Outbound-Node: alln-l-core-07.cisco.com

T24gTW9uZGF5LCBEZWNlbWJlciAyMSwgMjAyNiAxOjQwIFBNLCBLZXFpbiBaaGFuZyA8MjAyNDMw
MjE4MzA0NkB3aHUuZWR1LmNuPiB3cm90ZToNCj4NCj4gSGksDQo+DQo+IER1cmluZyBzb3VyY2Ug
aW5zcGVjdGlvbiBvZiBMaW51eCB2Ny40LXJjNCAoN2NkODQ5NWMwZjE2KSwgSSBub3RpY2VkIGEN
Cj4gdGltZXItZGVsZXRpb24gZGVhZGxvY2sgaW4gdGhlIGZuaWMgRkRNSSBkaXNjb3ZlcnkgcGF0
aHMgd2hlcmUNCj4gdGltZXJfZGVsZXRlX3N5bmMoJmlwb3J0LT5mYWJyaWMuZmRtaV90aW1lcikg
aXMgY2FsbGVkIHdoaWxlIGhvbGRpbmcNCj4gZm5pYy0+Zm5pY19sb2NrLg0KPg0KPiBJIGFtIHNl
bmRpbmcgdGhpcyBhcyBhIGJ1ZyByZXBvcnQgcmF0aGVyIHRoYW4gYSBwYXRjaCBiZWNhdXNlIHNp
bXBseQ0KPiBkcm9wcGluZyBmbmljLT5mbmljX2xvY2sgYXJvdW5kIHRpbWVyX2RlbGV0ZV9zeW5j
KCkgKG9yIHN3aXRjaGluZyB0bw0KPiBhc3luYyB0aW1lcl9kZWxldGUoKSkgaGFzIHN1YnRsZSBj
b25jdXJyZW5jeSBpbnRlcmFjdGlvbnMgYWNyb3NzDQo+IG11bHRpcGxlIGZuaWMgd29ya3F1ZXVl
cyBhbmQgbGluay1kb3duIHBhdGhzLg0KPg0KPiAxLiBEZWFkbG9jayBvbiBmbmljLT5mbmljX2xv
Y2sgdnMuIGZkbHNfZmRtaV90aW1lcl9jYWxsYmFjaygpDQo+IC0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCj4gSW4gZHJpdmVycy9z
Y3NpL2ZuaWMvZmRsc19kaXNjLmM6MjQzOSwgZmRsc19mZG1pX3RpbWVyX2NhbGxiYWNrKCkNCj4g
YWNxdWlyZXMgZm5pYy0+Zm5pY19sb2NrIHZpYSBzcGluX2xvY2tfaXJxc2F2ZSgmZm5pYy0+Zm5p
Y19sb2NrLCBmbGFncykNCj4gYXQgbGluZSAyNDQ4Lg0KPg0KPiBNZWFud2hpbGUsIGZvdXIgcGF0
aHMgaW4gZHJpdmVycy9zY3NpL2ZuaWMvZmRsc19kaXNjLmMgY2FsbA0KPiB0aW1lcl9kZWxldGVf
c3luYygmaXBvcnQtPmZhYnJpYy5mZG1pX3RpbWVyKSB3aGlsZSBob2xkaW5nDQo+IGZuaWMtPmZu
aWNfbG9jazoNCj4NCj4gICAtIGZkbHNfcHJvY2Vzc19mZG1pX3Bsb2dpX3JzcCgpIChmZGxzX2Rp
c2MuYzozODY4KQ0KPiAgICAgPC0gZm5pY19mZGxzX3JlY3ZfZnJhbWUoKSAoZmRsc19kaXNjLmM6
NTE3NikNCj4gICAgIDwtIGZuaWNfaGFuZGxlX2ZyYW1lKCkgKGRyaXZlcnMvc2NzaS9mbmljL2Zu
aWNfZmNzLmM6Mjk0LCA6MzI3KQ0KPiAgIC0gZmRsc19wcm9jZXNzX2ZkbWlfcmVnX2FjaygpIChm
ZGxzX2Rpc2MuYzozOTM3KQ0KPiAgICAgPC0gZm5pY19mZGxzX3JlY3ZfZnJhbWUoKSAoZmRsc19k
aXNjLmM6NTI1MCkNCj4gICAgIDwtIGZuaWNfaGFuZGxlX2ZyYW1lKCkgKGRyaXZlcnMvc2NzaS9m
bmljL2ZuaWNfZmNzLmM6Mjk0LCA6MzI3KQ0KPiAgIC0gZmRsc19wcm9jZXNzX2ZkbWlfYWJ0c19y
c3AoKSAoZmRsc19kaXNjLmM6NDAzMikNCj4gICAgIDwtIGZuaWNfZmRsc19yZWN2X2ZyYW1lKCkg
KGZkbHNfZGlzYy5jOjUyMjEpDQo+ICAgICA8LSBmbmljX2hhbmRsZV9mcmFtZSgpIChkcml2ZXJz
L3Njc2kvZm5pYy9mbmljX2Zjcy5jOjI5NCwgOjMyNykNCj4gICAtIGZuaWNfZmRsc19saW5rX2Rv
d24oKSAoZmRsc19kaXNjLmM6NTI5NCkNCj4gICAgIDwtIGZuaWNfZmRsc19saW5rX3N0YXR1c19j
aGFuZ2UoKSAoZHJpdmVycy9zY3NpL2ZuaWMvZm5pY19mY3MuYzo5MywgOjExMikNCj4gICAgIDwt
IGZuaWNfaGFuZGxlX2ZpcF9mcmFtZSgpIChkcml2ZXJzL3Njc2kvZm5pYy9maXAuYzo2NTYsIDo2
NjkpDQo+ICAgICA8LSBmbmljX3dvcmtfb25fZmNzX2thX3RpbWVyKCkgKGRyaXZlcnMvc2NzaS9m
bmljL2ZpcC5jOjk3NywgOjk3OCkNCj4NCj4gSWYgZmRsc19mZG1pX3RpbWVyX2NhbGxiYWNrKCkg
aXMgcnVubmluZyBjb25jdXJyZW50bHkgb3IgZmlyZXMganVzdA0KPiBiZWZvcmUgZGVsZXRpb24s
IGl0IHNwaW5zIG9uIGZuaWMtPmZuaWNfbG9jayB3aGlsZSB0aGUgY2FsbGVyIHdhaXRzIGluDQo+
IHRpbWVyX2RlbGV0ZV9zeW5jKCksIGNhdXNpbmcgYSBkZWFkbG9jay4NCj4NCj4gMi4gV2h5IGEg
c2ltcGxlIGRyb3AtbG9jayBoZWxwZXIgaXMgdHJpY2t5DQo+IC0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0KPiBkcml2ZXJzL3Njc2kvZm5pYy9mbmljX2ZkbHMuaDox
NjUgYWxyZWFkeSBkZWNsYXJlcw0KPiBgaW50IGRlbF9mZG1pX3RpbWVyX2lucHJvZ3Jlc3M7YCBp
biBzdHJ1Y3QgZm5pY19mZGxzX2ZhYnJpY19zLCBtaXJyb3JpbmcNCj4gZm5pY19kZWxfZmFicmlj
X3RpbWVyX3N5bmMoKSAoZmRsc19kaXNjLmM6NDIwLTQyOCkuICBIb3dldmVyLCBkaXJlY3RseQ0K
PiBhZGRpbmcgYSBkcm9wLWFuZC1yZWFjcXVpcmUgZm5pY19kZWxfZmRtaV90aW1lcl9zeW5jKCkg
aGVscGVyIGhhcyB0d28NCj4gaGF6YXJkczoNCj4NCj4gMSkgUmUtYXJtaW5nIGFmdGVyIGNvbmN1
cnJlbnQgbGluay1kb3duOg0KPiAgICBmZGxzX3Byb2Nlc3NfZmRtaV9wbG9naV9yc3AoKSAoZmRs
c19kaXNjLmM6Mzg2OC0zODgzKSBhbmQNCj4gICAgZmRsc19wcm9jZXNzX2ZkbWlfYWJ0c19yc3Ao
KSAoZmRsc19kaXNjLmM6NDAzMi00MDM0KSBzZW5kIG5ldyBGRE1JDQo+ICAgIGZyYW1lcyBhbmQg
Y2FsbCBtb2RfdGltZXIoJmlwb3J0LT5mYWJyaWMuZmRtaV90aW1lciwgLi4uKSBpbW1lZGlhdGVs
eQ0KPiAgICBhZnRlciB0aGUgZGVsZXRpb24gcG9pbnQuICBEcm9wcGluZyBmbmljLT5mbmljX2xv
Y2sgaW5zaWRlIHRob3NlDQo+ICAgIGZ1bmN0aW9ucyBhbGxvd3MgZm5pY19mZGxzX2xpbmtfZG93
bigpIChvbiBmbmljX2ZpcF9xdWV1ZSwgbGlua193b3JrLA0KPiAgICBvciBmbmljX3Jlc2V0KCkp
IHRvIHRyYW5zaXRpb24gdGhlIHBvcnQgdG8gRkRMU19TVEFURV9MSU5LRE9XTiBkdXJpbmcNCj4g
ICAgdGhlIHVubG9ja2VkIHdpbmRvdywgYWZ0ZXIgd2hpY2ggdGhlIHJlc3VtZWQgcmVzcG9uc2Ug
aGFuZGxlciBjYW4NCj4gICAgc3RpbGwgdHJhbnNtaXQgRkRNSSByZXF1ZXN0cyBhbmQgcmUtYXJt
IGZkbWlfdGltZXIgb24gYSBkb3duZWQgbGluay4NCj4NCj4gMikgTm9uLXNlcmlhbGl6ZWQgY29u
Y3VycmVudCBkZWxldGlvbnM6DQo+ICAgIGZuaWNfaGFuZGxlX2ZyYW1lKCkgcnVucyBvbiBmbmlj
X2V2ZW50X3F1ZXVlIHdoaWxlDQo+ICAgIGZuaWNfd29ya19vbl9mY3Nfa2FfdGltZXIoKSBydW5z
IG9uIGZuaWNfZmlwX3F1ZXVlIGFuZA0KPiAgICBmbmljX2ZkbHNfbGlua19zdGF0dXNfY2hhbmdl
KCkgcnVucyBvbiBsaW5rX3dvcmsgLyBmbmljX3Jlc2V0KCkuICBJZg0KPiAgICB0d28gY2FsbGVy
cyBpbnZva2UgYSBkcm9wLWxvY2sgZGVsZXRpb24gaGVscGVyIGNvbmN1cnJlbnRseSB1c2luZyBh
DQo+ICAgIGJvb2xlYW4gZGVsX2ZkbWlfdGltZXJfaW5wcm9ncmVzcyBmbGFnLCB0aGUgZmlyc3Qg
Y2FsbGVyIHRvIGZpbmlzaA0KPiAgICB0aW1lcl9kZWxldGVfc3luYygpIGNsZWFycyBkZWxfZmRt
aV90aW1lcl9pbnByb2dyZXNzID0gMCB3aGlsZSB0aGUNCj4gICAgc2Vjb25kIGNhbGxlciBpcyBz
dGlsbCBpbnNpZGUgdGltZXJfZGVsZXRlX3N5bmMoKS4NCj4NCj4gSW4gYWRkaXRpb24sIGZuaWNf
cmVtb3ZlKCkgaW4gZHJpdmVycy9zY3NpL2ZuaWMvZm5pY19tYWluLmM6MTMyNS0xMzI2DQo+IGdh
dGVzIHRpbWVyX2RlbGV0ZV9zeW5jKCZmbmljLT5pcG9ydC5mYWJyaWMuZmRtaV90aW1lcikgb24N
Cj4gYGZuaWMtPmlwb3J0LmZhYnJpYy5mZG1pX3BlbmRpbmcgPiAwYCwgd2hpY2ggY2FuIHNraXAg
d2FpdGluZyBmb3IgYW4NCj4gYWxyZWFkeS1ydW5uaW5nIGNhbGxiYWNrIGlmIGZkbWlfcGVuZGlu
ZyB3YXMgY2xlYXJlZCB0byAwLg0KPg0KPiAzLiBQb3NzaWJsZSBmaXggZGlyZWN0aW9ucw0KPiAt
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0KPiAxKSBVc2UgYXN5bmMgdGltZXJfZGVsZXRlKCkg
dW5kZXIgZm5pYy0+Zm5pY19sb2NrIGF0IHRoZSBmb3VyIGxvY2tlZA0KPiAgICBzaXRlcyAoY29t
YmluZWQgd2l0aCBhIGdlbmVyYXRpb24gY291bnRlciBvciBzdGF0ZSBjaGVjayBzbyBhbg0KPiAg
ICBhbHJlYWR5LXJ1bm5pbmcgZmRsc19mZG1pX3RpbWVyX2NhbGxiYWNrKCkgaWdub3JlcyBzdGFs
ZSBleHBpcmF0aW9ucw0KPiAgICBpZiBmZG1pX3BlbmRpbmcgaXMgcmUtYXJtZWQgYmVmb3JlIHRo
ZSBjYWxsYmFjayBhY3F1aXJlcyBmbmljX2xvY2spLA0KPiAgICBhbmQgY2FsbCB0aW1lcl9kZWxl
dGVfc3luYygpIHVuY29uZGl0aW9uYWxseSBpbiBmbmljX3JlbW92ZSgpDQo+ICAgIChmbmljX21h
aW4uYzoxMzI1KSBvdXRzaWRlIGZuaWMtPmZuaWNfbG9jay4NCj4gMikgT3IsIGlmIGtlZXBpbmcg
Zm5pY19kZWxfZmRtaV90aW1lcl9zeW5jKCksIHJlLWNoZWNrIGxpbmsvZmFicmljIHN0YXRlDQo+
ICAgIGFmdGVyIHJlLWFjcXVpcmluZyBmbmljLT5mbmljX2xvY2sgYmVmb3JlIHNlbmRpbmcgRkRN
SSByZXF1ZXN0cyBvcg0KPiAgICBjYWxsaW5nIG1vZF90aW1lcigpLCBhbmQgdXNlIGEgcmVmY291
bnQvY291bnRlciByYXRoZXIgdGhhbiBhIGJvb2xlYW4NCj4gICAgZm9yIGRlbF9mZG1pX3RpbWVy
X2lucHJvZ3Jlc3MuDQo+DQo+IEkgaGF2ZSBub3QgcmVwcm9kdWNlZCB0aGlzIG9uIGhhcmR3YXJl
OyBpdCB3YXMgZm91bmQgYnkgY29kZSBpbnNwZWN0aW9uDQo+IGFnYWluc3QgdjcuNC1yYzQuICBN
YWludGFpbmVyIGd1aWRhbmNlIG9uIHRoZSBwcmVmZXJyZWQgc3luY2hyb25pemF0aW9uDQo+IGRl
c2lnbiB3b3VsZCBiZSBhcHByZWNpYXRlZC4NCj4NCj4gVGhhbmtzLg0KPg0KPg0KDQpIaSBLZXFp
biwNCg0KVGhhbmtzIGZvciB5b3VyIGluc2lnaHRzLg0KDQpUaGUgQ2lzY28gdGVhbSB3aWxsIHJl
dmlldyB0aGUgYXBwcm9hY2hlcyBhbmQgZ2V0IGJhY2sgdG8geW91Lg0KDQpUaGFua3MsDQpLYXJh
bg0K
