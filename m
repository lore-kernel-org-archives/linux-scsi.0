Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623984;
	b=oi+UNC6JFShNGZtAHlzwMvHJ6ZCxYhGooYRcqFpMQew52FAKlJXWT7sPnGCp6bqzNmWT
	 BOfEVc3CGjDx3uAs+HHzMincdcHnwGrwtAowmFLSevpYdNIFlst7T+OeBUH2v4Qb1X1Ra
	 qKj3mf6XRXPsEBGCUxUhzVyijVmKB/8I1Gm7x7D+Xeu11At0DwAzWhHj8i3O/A3wmB+3R
	 FjE4SH1yu3VMV/wbzct7Cb8Gn3nLC8bS7Obf9AxConJXa/UPc6rlloBmOilcP6J5qRwWt
	 Q59uRdjdY9NO7AXV1/WVoGkQm189aPE4svKb4ySzVEqIKalXAa9Qo/jQqHlMTqUgung==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623984;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dFcKJnI589DM++xxJg1OV2myfag6+jKx6Hq8uYHX5Gw=;
	b=OW+YiVd3KBqJnkYWEH/ZHnLzc2KCZIjRPXRXvov9o/DPJeJn5XvMWcpeQBB41dMVqhSb
	 BcqDvex8AkYHGXlMCOZGHaal3RZ0tI4mzuE0UtILFQckxDmKNbrG1ot53DxXmOdL6QN30
	 gF6KT5rdeK1JzeJdsSA2TziJuCrmZ3zsZIzh6m4JvG9qocozzogfk+M7+Yw3BPtPfskK9
	 3vAqz95VeaRQFBk85hjFlt77ZPdo9oPozGwpJkIJTL2RURfJKTwhOJ6/dUVs3wCVZNOei
	 g2y3iJ+BYFNg37fTtkCu+Fjzo1IkRK1qBCTJ7tQ0g2mhxdzvgNmw4vK1gwrNaWQicDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=Y1E0Lk2S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.65
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012065.outbound.protection.outlook.com [40.107.209.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE182606A32D;
	Fri, 18 Dec 2026 19:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE182606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=Y1E0Lk2S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WKuUFWAc/uSEOjc+V9MNQWYlPYiUuUg1d16Ii5cJHffyQElHE7ylBnj05yt3aMDwoPW6sOpub7jfCUrcbWu9jRrN79Ij1Frsc1VHGSjvGELu+DmLClco4aU7Fr7NuEkK/ieO2Q1dvk618ci0KLjo4FTe+op9PbtnSBUsGfZjCdU0k1+U+OlMboQLEuZLPzje4YDA5dYxFxIR1uwvXPOycROB2/hrA2wUg+KYh3JwqvC9/4Qe2AwP71Z7OOOSvOcbh1dFQpovK2xRY4q4qbLxAYgnjDkvn2U3I7sfs6wfQoqGrx0FaF2lSKDYifPYs2/WJF+jFwua6DJSNqS4JeQznw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dFcKJnI589DM++xxJg1OV2myfag6+jKx6Hq8uYHX5Gw=;
 b=KIZ+jpfkzlJO0PsdTWReHdBK4W5wjU5HPau1pX4QF6TFp0v832yAdenvuy10D55al3p+yr+DWZrXOsXVhmGKVxt5oLDKYJ2q29ewzt9pYrXZltKNeLRZd8te94eJ4Gohpb7kLl02FBDCMQ73tnFTIS9xu7gzj+fbz/iCSbP/zNKhWP3sNbJnCnOAlik73jNRGfYu+NZA8Ig8KRDWMWe94gWDGXFuqvzSAhpELXu3jhlpZw6H/Un7qjsCBaydi6dCho/cTtFYsgV4nmRN5V1YzqrPIC75EBONy+6yGuhKf0ovePr5uFPXpbfdeksO0W8FrswPk17ExuCxT7t712OccA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dFcKJnI589DM++xxJg1OV2myfag6+jKx6Hq8uYHX5Gw=;
 b=Y1E0Lk2SQm4eOmkgIfGwVntKksbyx9mTWLo7rAZhg1me571AwXAtxpi1qRpVDVVk1p+gaaPDWBUUuH7fR3vEef5jxhEdTWFbcXBaM90N5LpqAMyL2NIZurbzrtlLoTrfk7o2n05c7Wpr4aHic8BYj7vfA5KheECVz/95cDa8IIREgA9lGuFC+amtRFxIgnGqimU6KKVk/zXHmmxx8kbxAWGW8fUVD/TUSJk16iIhuItRYbV03g2JjqWhWb1SLVmFYOUqzlnvCrtQCmJdS7/s8pBkqec8IDB5FK8BE0oCT91h/uP25+R/Sl3U1STdxSEVUKA3B7et1fQiUzJFG1NrZQ==
Received: from SJ2PR11MB8369.namprd11.prod.outlook.com (2603:10b6:a03:53d::16)
 by SJ0PR11MB5182.namprd11.prod.outlook.com (2603:10b6:a03:2ae::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 19:59:40 +0000
Received: from SJ2PR11MB8369.namprd11.prod.outlook.com
 ([fe80::6777:e753:dd60:983b]) by SJ2PR11MB8369.namprd11.prod.outlook.com
 ([fe80::6777:e753:dd60:983b%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 19:59:40 +0000
From: <Don.Brace@microchip.com>
To: <l1za0.sec@gmail.com>, <James.Bottomley@HansenPartnership.com>,
	<mkp@kernel.org>
CC: <Scott.Benesh@microchip.com>, <Kumar.Meiyappan@microchip.com>,
	<storagedev@microchip.com>, <linux-scsi@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <l1zao@zju.edu.cn>, <stable@vger.kernel.org>,
	<Mike.McGowen@microchip.com>
Subject: Re: [PATCH] scsi: smartpqi: preserve LUN count across rescans
Thread-Topic: [PATCH] scsi: smartpqi: preserve LUN count across rescans
Thread-Index: AQHdjv7zyOjTmgjG9UC9yfg/KGmNPrdjM9HX
Date: Fri, 18 Dec 2026 19:59:40 +0000
Message-ID:
 <SJ2PR11MB8369A9A98FF6C9748EDDFA94E15C2@SJ2PR11MB8369.namprd11.prod.outlook.com>
References: <20261218144754.3482528-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218144754.3482528-1-l1za0.sec@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8369:EE_|SJ0PR11MB5182:EE_
x-ms-office365-filtering-correlation-id: 895318e9-404a-4f2e-8f65-08df5d4173c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 OLif1hb7kcglBL/9O9hOr2ujraUH1cuXFEYhjFGrKcpsFv9LBbZ0h1RIpcETduBJSVeGQJnQHyuiSqbst5ffwbBjVF52EG2nas5fn/H1iQdcLvGNUJGrH0d4nQq/1SmVIgvlhR5IssBlNAUjlINeP54IXaZzcufSt1NJ5v+MNtEdbbdyszS9S/2T2HOAmPQkUTaabTtS/PP7S5h0fePMhYRH/xiRxCKrTq4u8/kH2PD3gO3iRasEj1vRp7fx2N0cCvCo5AvDsXx1dZ+cynZmh12e2r3oXVqZ6JmQ7YNrYVT4HmaRpxLzMbr+3bCOfutDVy88R4TJgPO/AtG8/SOlsldm4AUeRJnWTb6a5nrlbKYFMpuqxdVTT+MOBgOxbUGLAdjnI7cfwbsMc9OgrJtka/IdYh4cMOhx0FNbWVKF6naQ5iH//gCDlKsVerHhPFkRD+L3coma8NlMpMkUUz1FY6J2CcohJs9GwoVuZoZGpNdCv1dBXBSYgws4V6v+a+6rJaIm/QmmxrfuXWAaOW2tDMGKkrQg+qMqsU4Eqezrl42Ws60WL4lyIOxrfU6r+Rxkc/zi1LG7SEbnhTX/RFxEqrlj7evf0VgD85FhZA2tNnRRjAEJ3pjQulyOddI4SOHY5tBTarM7Emv30LXw9/DAhSEwBotmx7nr9rcZExuMjsGu3qcvve1iYREuy+xU1zcyTLF+kv17CcB7yrIwQrQp+hdSRTfdzHor5rVjQByqutY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8369.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?9PBsHVR4JUXhd336PzetkzQz838/qXfDTiDlQj/6tUyM6V6VVehFrzRRwx?=
 =?iso-8859-1?Q?tYCGGiKjpbpwUjhHe1f/YGEE0rTtSx2eBctyr4WYKeDWZmYNnqFSW5ho7S?=
 =?iso-8859-1?Q?iEqLoJe72a9LHYEug8RVQ8q8pNhzVVTqAALb4E+iZgd+aO7FA6i3Zr2k4x?=
 =?iso-8859-1?Q?jFJKxpmC47l1ECOazGmzVuKXlXGBGQtXeieNsZey5c5rkD7iXMCEtOCBTt?=
 =?iso-8859-1?Q?UApIqZ7DUKg4wD9tbGKSDzwqejDpzfkt/wB/0cnITOuudr1eogHnEmCbr+?=
 =?iso-8859-1?Q?pgw9lKjGirbSirCqNR6J8UeEPwGpJW54BY0p2rrCVpNo00jOPni7kXFZN/?=
 =?iso-8859-1?Q?tf7jR9TRWapgoLc2SysrW6tn05KAMHO8opDsTgM0zHG7tCnYvdvXO01lXS?=
 =?iso-8859-1?Q?WYNKi2xnTjujWWRGZZVbmeikuvKFM8Yx93KUV7XHEcsYE+kwc/UdHGYH0z?=
 =?iso-8859-1?Q?zB1XV+TkTbaN4yys5M8PK//a91MqGh3l5/OYnwbo8MJsb13c5CO3asdxc2?=
 =?iso-8859-1?Q?DwcJXWWwiToufrBcav+KrSYlBLu42wp/b9XjN3P0E6fe/b9FX7THpsfUvn?=
 =?iso-8859-1?Q?f8y28dLLpY+U9OlZEYXfRxbuDqDAHBrHxSuMMvhYIa8ukymtFv78C7+Svz?=
 =?iso-8859-1?Q?tOabkHS6+KK21SQjc/gqVwhihqbVL/u/NcpnUcUaa2NSQ2B85kxB5P8Jfu?=
 =?iso-8859-1?Q?dyv41//f9kIG90REES60eozBvJcwrYCIRyHYNaOBFcnExHn/rJrm6kg94v?=
 =?iso-8859-1?Q?KeyZ5gNai8XNtO6qR+vmj8bjFWSijx8D9WAFNLq+3kWJanZFsP5cF4Q6Wr?=
 =?iso-8859-1?Q?ep0/Grjf3qSg1da4V8W/WdzyeeLpHfHDpPE/0LNjByDgwhQMFNYXD8SKbR?=
 =?iso-8859-1?Q?lXh3A09N14VECcZGEVvJ1WApj5gOhhA+RdUfTuHiUbmTwvOkUfrB3qhN2Y?=
 =?iso-8859-1?Q?v80nzyEVHURpiBbsVV37M/YU+YX3SUNDON07PS/jDVWMK0eTVKUfY653Ua?=
 =?iso-8859-1?Q?JFx/4+b+3sgGf/GEQ4Dfvrp0wyy5rpF1WxoR1ZjnqqEgD/tsnpoxnB/TqU?=
 =?iso-8859-1?Q?ixwi2usuV28QqKpQDoU0d4J9/ZlENoOy9QC7dFZ4fO2RaPSs7QMCcaWxWO?=
 =?iso-8859-1?Q?zkBz79Trmq4BK0GH/pSYh7nwCwZ7VLOhFMS9YelEgS7LO+UhlxrSvXqO70?=
 =?iso-8859-1?Q?s86tU37oObKKWUKFLMt5U1Dt+qHJfidd0Af+kHg4EJN3CechgHAkvJsA1r?=
 =?iso-8859-1?Q?N/EiLex4iDuWq0SXFcXfS7vfKGW6WqhxWPsc88qA8xnz1rarADBBXHef7P?=
 =?iso-8859-1?Q?oSrHApgpeVl46gB9WIQMdwUn8bwjfcubdku+QUkNKfzaMHMSAyZFOQzTqx?=
 =?iso-8859-1?Q?5vb+qJFy7UfQvoLa6bUIhPzAu6SCfzlj1fWgNr3q2oLyu+yvKaUlEmgWAz?=
 =?iso-8859-1?Q?a7kUH/BlnRO6qsqJsp72KchUHZllfPRaSUbYd4DCsOnm/zbJ1lAm65fC/A?=
 =?iso-8859-1?Q?GboDULcGA9mSCGY9Z9/ynmVhF1jF4onDMZD3cnN2BkqXb0tvNZnNZ0Wv+x?=
 =?iso-8859-1?Q?Atd4NYtWM2PwvjOxTVTqjfBBztHisZSXTF6yVlJ5kE6eKKHL4egAcIsnX2?=
 =?iso-8859-1?Q?Ih3m8f9B5NBO5QOwoqL4G9KvbnPY/6lMOHa1zkqy0FJ0k9ABnUk8xzxQK6?=
 =?iso-8859-1?Q?wjHAbBFksGStLnXhtE5v53FYs+6aXatnICJFfazcoMAkNY9/FnxincTGTs?=
 =?iso-8859-1?Q?Cyou5SFUZeWsT1yfudGXo2KSHHMCWzWKDKa5z6UNuR+6npZbDkZjvKc7Ib?=
 =?iso-8859-1?Q?JJA9RoJDWA=3D=3D?=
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
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8369.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 895318e9-404a-4f2e-8f65-08df5d4173c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 19:59:40.6198
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /bDXniCCvWoWWNPgx+Uu9v4qC6qUGaIDzo82k6dW4Ulxgkej5mdQ9irpjRgFdG2LRlYhIWUX0JCUFYv/v6wjgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5182

On Fri, Dec 18, 2026 at 08:47 AM, Haocheng Yu wrote:=0A=
> Keep the existing countdown when updating an already known device. The=0A=
> count is initialized from the controller when a new device is discovered.=
=0A=
>=0A=
[ ... ]=0A=
> @@ -2128,7 +2128,6 @@ static void pqi_scsi_update_device(struct pqi_ctrl_=
info *ctrl_info,=0A=
>         existing_device->sas_address =3D new_device->sas_address;=0A=
>         existing_device->queue_depth =3D new_device->queue_depth;=0A=
>         existing_device->device_offline =3D false;=0A=
> -       existing_device->lun_count =3D new_device->lun_count;=0A=
=0A=
NAK.=0A=
=0A=
Thanks for the report, the leak is real. But lun_count is the firmware's=0A=
LUN count, not a count of bound sdevs: pqi_sdev_init() never increments=0A=
it. With the refresh removed, deleting LUN 1 of a dual-actuator disk,=0A=
scanning it back in with "echo '0 <target> 1' > .../scan" and then=0A=
deleting LUN 0 takes the count to 0 and frees the device while LUN 1's=0A=
sdev->hostdata still points at it. Before this patch a controller rescan=0A=
would at least reset the count; after it, the count can never recover.=0A=
=0A=
We already have fixes for this in our out-of-box (OOB) driver. They=0A=
count the sdevs actually bound, separately from lun_count, and replace=0A=
the single device->sdev pointer with one per LUN. They will go through=0A=
our internal testing first, and I'll then post them as a two-patch=0A=
series with a later driver update next year, with Reported-by for you=0A=
and Yihe, so there's no need for a v2.=0A=
=0A=
How was this found? Was it Yihe, or a tool your group runs (fuzzer,=0A=
static analysis)? Did you hit it on hardware with a multi-actuator=0A=
disk, or by reading the code?=0A=
=0A=
BTW: four smartpqi commits from 2022 misspell Mike McGowen's address=0A=
in their Reviewed-by tags, which is how this went to mike.mcgowan@.=0A=
I've fixed the Cc here and will send a .mailmap patch to correct it.=0A=
=0A=
Thanks,=0A=
Don=0A=
