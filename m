Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714814;
	b=JeAQyskXqkMMatRruoqlQGAhqc3j2AhPrUizAWaodynWI8hBYcUM1/iRYWcConS0QyEr
	 UymUzd+KCO7NsCcGCmV/1BUnSFE1DC1uZ2bQokM+Spdhp0GwS4xAlilbibv0e90gI7FBI
	 /BcFTG16BLunXwcJnsl35VobaJfK0stEiums8PGFuKf0af+sJeWPLJy0Azyc/juImbdkM
	 GafGdQ2sXWZqNL+LwLP7VmQukbDJEReYF6utvp+/QjJBfM7+g1ifTnnDm5c0vnaBiIXhI
	 EbHDwqC1COOb5okZg/IudQm5t0LDFemeakUfcQ69JzErQFsMHh3ANaZ2A5/sHTgbHkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714814;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=ij/T2KZ9GcVm+GcRSgXQ8WjbaZP8vCuLxm4a1BQC8+M=;
	b=cXb6Rqn4uEIxFFxXnyKcuunE+obi2Ze9pG4utNDaxas5Xlmv932apfdghhovzTAbjyuy
	 bMDE6QGoSpevcqmaP+RSLqFtquxQpyHDqObBNmNoFp9j2p0sZUibF3BDQ4B+5r7d/zYtf
	 rDrgWYzN3WlvxqgHWmX3cxModYOYI/Qp8H4bgVPgKISwJuAwW/vkskGDrthRh41XigWS8
	 aVkmNv8mFSY2vOYLwZL54TzHtBIGXefTwSBlJ0CZcuUa/0fwUpTOxVeDFlhRieDikEXWS
	 TMF0PRR3RqF8VJH8cYq+gMxFkHQeYoNr5uycVD2NVzGAaIuAL0NGqR9+/HUYlUrEw+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=isP8I0FA;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A07606A31D;
	Tue,  8 Dec 2026 07:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=isP8I0FA
X-UUID: b8a08f9ef2d811f1b9cf3d4034dccee2-20261208
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=ij/T2KZ9GcVm+GcRSgXQ8WjbaZP8vCuLxm4a1BQC8+M=;
	b=isP8I0FA6lwNIqQLKRSsppmWa6YWZsCJNsQkSjKcXdX9EL9K0Fabb9SifMvxjegiaH4jlD45u03M/UQnQNEMX/ke9uFyXRSRoKx9bl4KRgIXDeglP5PSN8cKYgOWHcNeFcXLzDIpx9wIZkiLvPd8T53yaBhlVaDthX9glm5Ca+A=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:f89be631-7488-41b2-b433-d875146dc2d5,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:286c5467-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b8a08f9ef2d811f1b9cf3d4034dccee2-20261208
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 797542704; Tue, 08 Dec 2026 15:26:44 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 15:26:43 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 8 Dec 2026 15:26:43 +0800
Message-ID: <e55473ab606d59d1efc0ca537359ce11721bdffc.camel@mediatek.com>
Subject: Re: [PATCH] scsi: ufs: core: Validate CQE_UCD_BA before completing
 CQE
From: Peter Wang <peter.wang@mediatek.com>
To: Po-Wen Kao <powenkao@google.com>, <linux-scsi@vger.kernel.org>
CC: Konstantin Vyshetsky <vkon@google.com>, Randall Huang
	<huangrandall@google.com>, <stable@vger.kernel.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, Bean Huo
	<beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, vamshi gajjela <vamshigajjela@google.com>, Chanwoo Lee
	<cw9316.lee@samsung.com>, Kiwoong Kim <kwmad.kim@samsung.com>, "Hyeoncheol
 Jeong" <hyenc.jeong@samsung.com>, Stanley Chu <stanley.chu@mediatek.com>,
	"Bao D. Nguyen" <quic_nguyenb@quicinc.com>, Can Guo <quic_cang@quicinc.com>,
	open list <linux-kernel@vger.kernel.org>
Date: Tue, 8 Dec 2026 15:26:43 +0800
In-Reply-To: <20261208034459.2086771-1-powenkao@google.com>
References: <20261208034459.2086771-1-powenkao@google.com>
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

On Tue, 2026-12-08 at 11:44 +0800, Po-Wen Kao wrote:
> -	if (cqe->command_desc_base_addr)
> +	if (le64_to_cpu(cqe->command_desc_base_addr) & CQE_UCD_BA)
> =C2=A0		ufshcd_mcq_compl_cqe(hba, cqe);
> =C2=A0	else
> =C2=A0		dev_err(hba->dev, "Abnormal CQ entry!\n");

Hi Brian,

A malformed CQE (zero UCD base address, non-zero SQID) is now skipped
but never cleared, unlike a completed CQE which gets its
command_desc_base_addr zeroed. Is leaving it in the queue acceptable?

Also, "Abnormal CQ entry!" now also fires for this case. Could you
print
the raw command_desc_base_addr value so the two cases can be told
apart?

Thanks,
Peter

