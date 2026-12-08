Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711063;
	b=t2dbVm+tnRy2EpIQohKpdAUsDx2gvscgp0745y61cAL5HQiLdvA6MVYM5Bw9f3GDfBCW
	 WlFLt2h59z4MXzDysdv3mPzia1sPBYIR/aYXn1O04xsbzsw7DUQbDbSrHBHsl6bWt93Hj
	 JSJlYK/iu5KZKkvxI9RZucliGLwPCdX9zdHf241xrwvI0QhBZ33GbYfq/1Ig3uAFJFk0p
	 mZ3g6b5SitPqOqooiKESQC4xCXv7PXaNduKSlzZ/DH8eO0rcjreUTBVX+IlVMS+xTYLRC
	 h70rDm9OLyRwHG+e1D4zgGsezbBR1mJFVacZWja+jjPrBTJ6Omv8sbNV6tD9/zsN7eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711063;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=ShZW7R6WadvclZvwcGECDP1R7AZLR8b1TKvOYX/nnuk=;
	b=Cg5fXleI6jNUvWPxhYqmJTlMe3JKZqp7K2kJ7C6SVlr0PswIisP8gw5dS7YUBEweIoV8
	 CBz0aMhGA+jAw6J+hkBlEJY9Oj5+Mq5nUaCTsMvet0vBvaQqr0tKMz9HlnI5DzdJOM5uB
	 iJPUYw++sObWMxzE1JmYCvhFJ4PRqDbxdk94yhqKr7PgzIswCo85asGFijVE0s8ms/WqM
	 fGCnLNISTkGjfooEAwO0ON68+J2hBe51Zka6pRs5NSn3AV8gxTrjLNToS856VfKC55TS1
	 h9dPRe896Nbnu+TjCgcPwSyEmQ+dSAbSpcLqu2KbQVyRj/y8kM9pSzKj9z/KBkEnNCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=YLWJYaB9;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B15606A31D;
	Tue,  8 Dec 2026 06:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=YLWJYaB9
X-UUID: fa556f58f2cf11f1b9cf3d4034dccee2-20261208
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=ShZW7R6WadvclZvwcGECDP1R7AZLR8b1TKvOYX/nnuk=;
	b=YLWJYaB9VmE6wYPbMEBxJjn0ZrNupS5eyI3c+1lSsf80NOmkBcn8BM1TCd8mJFd9bxO2f8ClNZRflwKmOtjkzAWaPQtBQ6Eukk4kbUYpmnZAQY/bvR//u2A+WyWSvnABp6Om39OkF+qcayS7HWno3i+T1l/vc+ez4cD+VefYKAY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:0b4327d9-04cc-4ce0-a85e-612e01289790,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6db189c0-b093-49bd-a1eb-7a338512d3bf,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|136|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: fa556f58f2cf11f1b9cf3d4034dccee2-20261208
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 658661198; Tue, 08 Dec 2026 14:24:09 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 14:24:08 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 8 Dec 2026 14:24:08 +0800
Message-ID: <bc06c729786533e527619e14c592908d18c6ac1f.camel@mediatek.com>
Subject: Re: [PATCH v2 1/2] scsi: ufs: core: Factor out TX EQTR preset
 measurement helper
From: Peter Wang <peter.wang@mediatek.com>
To: Po-Wen Kao <powenkao@google.com>, <linux-scsi@vger.kernel.org>
CC: Konstantin Vyshetsky <vkon@google.com>, Randall Huang
	<huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, "Bart Van
 Assche" <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Bean Huo
	<beanhuo@iokpp.de>, Stanley Jhu <stanleyjhu@google.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>,
	<linux-kernel@vger.kernel.org>
Date: Tue, 8 Dec 2026 14:24:08 +0800
In-Reply-To: <20261208023330.1546554-2-powenkao@google.com>
References: <20261208023330.1546554-1-powenkao@google.com>
	 <20261208023330.1546554-2-powenkao@google.com>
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

On Tue, 2026-12-08 at 10:33 +0800, Po-Wen Kao wrote:
> +static int ufshcd_measure_tx_eqtr_fom(struct ufs_hba *hba,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct ufs_pa_layer_attr
> *pwr_mode,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct tx_eqtr_iter *h_iter,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct tx_eqtr_iter *d_iter)
> +{
> +	u8 preshoot =3D h_iter->is_updated ? h_iter->preshoot :
> d_iter->preshoot;
> +	u8 deemphasis =3D h_iter->is_updated ? h_iter->deemphasis :
> d_iter->deemphasis;

Hi Brian,

Could pass preshoot and deemphasis as parameters instead
of deriving them from h_iter/d_iter via is_updated? The caller
already has them, and this avoids depending on at least one
iterator having been updated.

Thanks,
Peter
