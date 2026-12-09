Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796680;
	b=lxE8GoZ4Et4Q1XSMqadGch6vcOrJnwurLE6p7wuTDQTyQjJewUkhvumWcBs1cXEPJwek
	 S3hK3FrWDD65LdsU7FkW+SySojbR+uwpRDH5LtY8OcFpD53O9JD2etZk+jXhBBiG7R+Gd
	 KBTS2IUb0rKhUWZh5vM7lz+yyQZvo6Cnn/1KqEJgMMsP+vKRvIkVuP4w+uTkChKe+VL7X
	 qP+mTsbYShWp8+zH2fHknr6eXaDcOQdfoBTDGd2b9z43tYoL6b+DZH+wRoriDBp2kbxez
	 FhTx2VOOhOHtEjGVJ++9i5yOs4SBXVOIFljOPNPD8ChxdO7OJP5nNYBU7eQmo27ty9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796680;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=RzGTvmgv1u1F2HZRztNRdZjaPQpMkaC/nSPcqSaPQWU=;
	b=15OocptaN2SXfh3BEXYqlxvRf+O+DNmldSb99DVfGqBlSb5pbYGUQH3O2Xytal/X4Ugq
	 xfwebNpwf1YA+PD5p4WDMaq34aUWMIJg2UwPOtqE9YiBcc3GFa3M2PuFxJAFSqyBf5ctw
	 8ooBk5+3zSRKidhNLfLf2nJbgHwRsQNJRFnSnUF46X9uglKggNbDeHYc9/t2VNGyf9GFv
	 0tyGP/8TRwf6QACa4Zem+5l8iPzjjsuNgmYHOCSTEA8AdcbTmYzXIie/yIrtpHxv/KPaj
	 uYJWGCeFxMwF1P4+DzMmvZmjgaabZ9wHqkQSx3/0wCSd4gJINmzkTClLHYLAIWiiCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=CmvRr2LD;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72E2606A33F;
	Wed,  9 Dec 2026 06:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72E2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=CmvRr2LD
X-UUID: 5556144ef39711f1a7aecdb2598be72c-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=RzGTvmgv1u1F2HZRztNRdZjaPQpMkaC/nSPcqSaPQWU=;
	b=CmvRr2LDIa8Sfe5h4mYTYRiAlRuKO76kDRc1otEdNdVmWCghWF8W+Npu/nMBjTXJLOW7uq56R27sh3tlaZj9vYixBkSWCWkGE34KZInEu1mU1OepaOsIwC+GH0slQvbI1/thnOdysRGoyMiMmp1EepGmOwjwoVts2nTSNAh8HLU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:d97b97bf-ebbb-4346-92fd-ce35c0082fa9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:4f6d213a-1ec5-47c3-9180-6458fae4d045,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|136|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5556144ef39711f1a7aecdb2598be72c-20261209
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1960574194; Wed, 09 Dec 2026 14:11:12 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 14:11:11 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 14:11:10 +0800
Message-ID: <5c8ca9465d5952a0f8810b8e47d8af7213400a31.camel@mediatek.com>
Subject: Re: [PATCH v4 1/2] scsi: ufs: core: Support "ref" clock name
From: Peter Wang <peter.wang@mediatek.com>
To: Ajay Neeli <ajay.neeli@amd.com>, <mkp@kernel.org>,
	<James.Bottomley@HansenPartnership.com>, <robh@kernel.org>,
	<krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <alim.akhtar@samsung.com>, <bvanassche@acm.org>, <beanhuo@micron.com>,
	<stanleyjhu@google.com>, <can.guo@oss.qualcomm.com>,
	<sai.krishna.potthuri@amd.com>, <linux-scsi@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <git@amd.com>, <michal.simek@amd.com>,
	<srinivas.goud@amd.com>, <radhey.shyam.pandey@amd.com>
Date: Wed, 9 Dec 2026 14:11:10 +0800
In-Reply-To: <20261208092123.740245-2-ajay.neeli@amd.com>
References: <20261208092123.740245-1-ajay.neeli@amd.com>
	 <20261208092123.740245-2-ajay.neeli@amd.com>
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

On Tue, 2026-12-08 at 14:51 +0530, Ajay Neeli wrote:
> The UFS core identifies the device reference clock by the "ref_clk"
> clock name when determining its frequency and whether the clock must
> remain active.
>=20
> Devicetree bindings should not restate in clock-names that an entry
> is a
> clock, so new bindings are expected to name the reference clock "ref"
> rather than "ref_clk".
>=20
> Allow "ref" to identify the device reference clock in both the
> freq-table-hz and operating-points-v2 paths, and when determining the
> device reference clock frequency. Add a helper for this check and
> retain
> support for "ref_clk" for existing devicetree bindings.
>=20
> Signed-off-by: Ajay Neeli <ajay.neeli@amd.com>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>

