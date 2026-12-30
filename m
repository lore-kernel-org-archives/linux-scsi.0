Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623035;
	b=Kxo22GIZdUIdkNKMsRocE/rDM9Qx0M5QlJ4+vtOfWMiqMslsNzAzVnb9+JsDW4fEC+iy
	 ZAdzIBdbBQeUQCnSIvod6F1YqNLZH285to+XNQkv8NS/wogj7gSu0lB1qopQ7q9G97wj5
	 r4BXbr0ujnuPybv4MTijIyboQK0m48vOo+gYddbDZr6kwwayuoBNAAXsEti+8Fh3kv1kL
	 yfdK6lCYpT0pfub0YabuiWhcAme3NmQfDbfbX1e25eLSHg79SYEqJTe+YiHOYa+abzXUd
	 xwqNrr5PGEdKkgCdljahQokuU4VASPF34BWalHR7BOH2asnNiiJNKs/FWpfuN9c39LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623035;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=FyljISRQb3KrXqS0ldU5RKGkumHp1VAz+MqJkPxKi6k=;
	b=Cc+t8JxEcZnETzbJCskJGr51n4AjuAg/4rLt2/jjgBFNGB1N0CuN45kVNmMZOYs3k1tV
	 /o6Wd+G6/Ebs+Nk73qPgyJvQLh2QtNc0HlFyY24nuguDUKau89L9odzbbdY4hF9I6Aikc
	 +p6QtC4zangZ5E3seiA6l/uh+SKQ0kRe9nB2jlZfpOmoo2navcc1OvVdcb1PUaM1A8vL+
	 JssQS4WmWbMdPdStZ9qENLhdWYFYyS+mPQlmJ+7svJn+hDoZuQHxLHsyCvFWsgRAeF7+f
	 y8w8VV58zbHtpvzuByi7DZ4CVya9niatW76xzf5gJXrfzYbNsDM1SwgnnUANQuVFyhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=tWjK1OAU;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBC1606A684;
	Wed, 30 Dec 2026 09:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBC1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=tWjK1OAU
X-UUID: a6db089a043311f2b9cf3d4034dccee2-20261230
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=FyljISRQb3KrXqS0ldU5RKGkumHp1VAz+MqJkPxKi6k=;
	b=tWjK1OAUKzON33PStXfr33rHHwDw0zBYoM1DGrK2XJvYWUqXf6UxFXBMSxqJWXwTbVMCwHKhzP3OQbzbvluaU06s6iPgMZnFlcp6qRoX0GWJYebJe2jqIQpZYgqFdLc7aICS0eaRsNpqdnUQWrIBKjWgzhVPQmFZF/kAkYBFJRs=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:9a078ae2-8d75-4dc7-ab84-284fcd80e4aa,IP:0,U
	RL:0,TC:0,Content:2,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:2
X-CID-META: VersionHash:d36851b,CLOUDID:25ff629a-8979-46f4-ac59-dab418d3de92,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|136|160|836|865|888|898,TC:-5,
	Content:4|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a6db089a043311f2b9cf3d4034dccee2-20261230
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1423937563; Wed, 30 Dec 2026 17:30:29 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 30 Dec 2026 17:30:27 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs11n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 30 Dec 2026 17:30:27 +0800
Message-ID: <f08dcd1cf391b82454f8a1cb94c7140efb296732.camel@mediatek.com>
Subject: Re: [PATCH] scsi: ufs: core: Use div64_ul() for request latency
 average
From: Peter Wang <peter.wang@mediatek.com>
To: <keosung.park@samsung.com>, Alim Akhtar <alim.akhtar@samsung.com>,
	"bvanassche@acm.org" <bvanassche@acm.org>, "beanhuo@micron.com"
	<beanhuo@micron.com>, "stanleyjhu@google.com" <stanleyjhu@google.com>,
	"James.Bottomley@HansenPartnership.com"
	<James.Bottomley@HansenPartnership.com>, "mkp@kernel.org" <mkp@kernel.org>,
	"can.guo@oss.qualcomm.com" <can.guo@oss.qualcomm.com>, "hare@kernel.org"
	<hare@kernel.org>, "john.garry@linux.dev" <john.garry@linux.dev>,
	"himanshubatra@google.com" <himanshubatra@google.com>, Daejun Park
	<daejun7.park@samsung.com>
CC: "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Date: Wed, 30 Dec 2026 17:30:27 +0800
In-Reply-To: <1860250540.01798534082663.JavaMail.EPCPADP2NEW$@epcpadp2new>
References: <CGME20261229081006epcms2p5f595a0a0a6da0f9562a32ce0510ccfc0@epcms2p5>
	 <1860250540.01798534082663.JavaMail.EPCPADP2NEW$@epcpadp2new>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MTK: N

On Tue, 2026-12-29 at 17:10 +0900, Keoseong Park wrote:
> read_req_latency_avg_show() and write_req_latency_avg_show() divide
> the
> latency sum by hba->monitor.nr_req[], an unsigned long, using
> div_u64(),
> which takes a u32 divisor. On 64-bit systems the request count is
> truncated to 32 bits, so the reported average is wrong once the count
> reaches 2^32, and a division by zero occurs whenever its lower 32
> bits
> are zero (e.g. nr_req =3D=3D 2^32). The existing zero check tests the
> full
> 64-bit value and does not catch this.
>=20
> Use div64_ul(), which takes an unsigned long divisor and is the same
> as
> div_u64() on 32-bit systems.
>=20
> Fixes: 1d8613a23f3c ("scsi: ufs: core: Introduce HBA performance
> monitor sysfs nodes")
> Signed-off-by: Keoseong Park <keosung.park@samsung.com>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>

