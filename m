Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804483;
	b=RXje2liC+hdhB+sm0pF5yWhKpQvl6Ln7FzR5f9S3nebomccZoiAaSzz9xWGWJCGQDwey
	 bfCvWikw7ITHfX3T5aFnlS/zaMTyffmQL83HBej5m4O8JqRLn/TZjMivdYN4EqNOJ7tq2
	 burDF7E5CKqLU+KLPZCURivmTJ7mHJZA5duE5wNT7CkOR1RiCZqOpA6tfS1Tf3iSvHVmB
	 oMi0P8k0TQ7HnS5dG/IazGkumHnrOa9UI26DhgGB+tpk82JlAywCXFugbgvR15i9VAIez
	 ZnL4kBrnmgQZa3BD0sIjCR36FqCL9lAuYjWsjaNOKNodLqYz9IZ5QIE8Czc0rU7qUVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804483;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=OhGkXKCYH1c/WLUWyLvYrzGspBOeCL9BK3gM3HKEIxg=;
	b=bM+Qq9/rrcEC7JcBA99+Rr51tFFrA4H1xX1u/JxlZs16KbVgEA7/yPtfcb1+rW9lTlyH
	 Y0StNXEldg339qR07eu2ireUs4hCcCKknKkjp1kHNtt1U878oFpph6Uhb/O+OyOX4AaAf
	 vmA5T6w/SiPXUAN521wjwt1WgOJkoIVGbLMxbWvCgidIOuq9q7onJYBqdRch5vnzbzu6R
	 hxXyv4xgEA/ky467VzFOJXO3VRDL778wV8PUDgRR/in+A02Fti4y6qdaC2LP09I64v5Kw
	 4tTOg3psZC7V2mpn4THTsHkDm7NfzBpddAc7VWjj6Tj2Ymj4LmWVrLmCcN/yYZRnGoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=sUzyynnJ;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC41606A31D;
	Wed,  9 Dec 2026 08:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=sUzyynnJ
X-UUID: 800e0770f3a911f1b9cf3d4034dccee2-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=OhGkXKCYH1c/WLUWyLvYrzGspBOeCL9BK3gM3HKEIxg=;
	b=sUzyynnJbgRb6NqLOIwdR8lr961Ee2BY+TDtnw5vE3LQW0KC77mxLAgyefR88IhJGR5BbbvS1UAPHoej59IRQRyQPvYc4NMsva5WKqDWiL11W4mIMv02QNvuPwm7kBGSNOZq8VDkW0luq/t9faKWXN2U7Ztjj5k1Ijsu+8P9n6c=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1b27f8e9-af22-4faa-bc55-4c3230cb6189,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:c86c93cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 800e0770f3a911f1b9cf3d4034dccee2-20261209
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 906039447; Wed, 09 Dec 2026 16:21:14 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 16:21:13 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 16:21:13 +0800
Message-ID: <9319ed86fb9496f3d1f79a70d9286891381627dc.camel@mediatek.com>
Subject: Re: [PATCH v2] scsi: ufs: core: Validate CQE_UCD_BA before
 completing CQE
From: Peter Wang <peter.wang@mediatek.com>
To: Po-Wen Kao <powenkao@google.com>, <linux-scsi@vger.kernel.org>
CC: Konstantin Vyshetsky <vkon@google.com>, Randall Huang
	<huangrandall@google.com>, <stable@vger.kernel.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, Bean Huo
	<beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, vamshi gajjela <vamshigajjela@google.com>, Chanwoo Lee
	<cw9316.lee@samsung.com>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, "Shawn
 Lin" <shawn.lin@rock-chips.com>, Stanley Chu <stanley.chu@mediatek.com>, "Can
 Guo" <quic_cang@quicinc.com>, "Bao D. Nguyen" <quic_nguyenb@quicinc.com>,
	open list <linux-kernel@vger.kernel.org>
Date: Wed, 9 Dec 2026 16:21:13 +0800
In-Reply-To: <20261209072155.24354-1-powenkao@google.com>
References: <20261209072155.24354-1-powenkao@google.com>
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

On Wed, 2026-12-09 at 15:21 +0800, Po-Wen Kao wrote:
> From: Brian Kao <powenkao@google.com>
>=20
> In MCQ completion queue entries, command_desc_base_addr packs the UCD
> base address in bits [63:7] as CQE_UCD_BA and the SQID in bits [4:0].
>=20
> Both ufshcd_mcq_process_cqe() and ufshcd_mcq_compl_all_cqes_lock()
> test
> the unmasked field to check whether a CQE is valid. If a misbehaving
> controller emits a malformed CQE with a zero UCD base address and a
> non-zero SQID, the unmasked check treats it as valid. On UFSHCI 4.0
> controllers, or on any controller before v7.1, subtracting
> hba->ucdl_dma_addr from 0 underflows in ufshcd_mcq_get_tag(), causing
> an
> out-of-bounds LRB access on v6.5-v6.18 or a WARN_ONCE() on v6.19+. On
> UFSHCI 4.1+ controllers from v7.1 onward, it can spuriously complete
> cqe->task_tag.
>=20
> Move CQE validation and ratelimited logging of the raw
> command_desc_base_addr into ufshcd_mcq_compl_cqe(), masking with
> CQE_UCD_BA so only entries with a non-zero UCD base address are
> completed, and drop the now-redundant ufshcd_mcq_process_cqe()
> wrapper.
> Always clear command_desc_base_addr to zero afterwards so a malformed
> entry is not left stale in the queue and revisited by the full-ring
> sweep in ufshcd_mcq_compl_all_cqes_lock(), while keeping its unmasked
> non-zero check to skip empty all-zero slots.
>=20
> Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ
> mode")
> Cc: stable@vger.kernel.org=C2=A0# v6.5+
> Signed-off-by: Brian Kao <powenkao@google.com>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>

