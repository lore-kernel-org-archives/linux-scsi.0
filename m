Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800032;
	b=naDhBSSbEWrPNZmltI8Ffnt8V7EIMBb9MEzQzD6J+Nw06CgHbiG9N9t3fpNeBoCNDioY
	 rN4slnWpQLCqZ12SKOBApix5fYmkUZJZHmuY3zGxeFvcUF4QHR9oRcCvHK3Y8ScOSAFgb
	 2f2BN1DF/t3L9vbl4wgX29FVXrfMOj8a/jbVbpguqAtol9iX9CRXuw10tun3XiZz9jqMw
	 iiTRP7A82fLICFDBeK4eCdiyDd3GAyNAevFOrAS3GNnw7pXTZNYDdNjJbuxetL33+fJ66
	 ZKmYzilsADZvTjl5KmnjvZutqiJx6wEFlbohaKmDkukCbGn9FrP7tVJiDrpunK1vO7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800032;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=zVWJZoL5L+Fnb/X4+SInigagjAdgxmhRUxHOnsj8yp4=;
	b=W75GANJWz3Nqe7wqKLF+awdxZr6xOOHbcFfc9dnlpvFbBRyRaJJEApbLcGpyVZyvwbY9
	 eNKRSwuid2PPi1+EIbjAnHD69cp1V5MXGNZNNIWPbzOee6vB9cVlIKTgKW2k2jnb6RuhV
	 Hn3fe5eLjer03eKpzBXsRf5HKSVpRupSzxG3FIHAuGF8JNCa4JAemml2ViXSCwsiOcIuF
	 meRXcNt1NwOX213sPmeKKdbd1FYT1ZOkogYbtmhaBkEenfxaPTfYlWZUBgDewiJNw+8MF
	 lMrQqySesXpcGblT3CxaXtd2QA1rQhb2rOTa8PClHauagzdd7u8PQWWwhaHdF3X8xYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=pnWchGRJ;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04C3606A31D;
	Wed,  9 Dec 2026 07:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=pnWchGRJ
X-UUID: 1ccb6752f39f11f1a7aecdb2598be72c-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=zVWJZoL5L+Fnb/X4+SInigagjAdgxmhRUxHOnsj8yp4=;
	b=pnWchGRJwYHNGLouasGvVDrPC7xxIhADvQm48A9dAiY6tYL44H0GIV+Dblrkadt6EJs/WtQi8zz0xnzKkIbvKoB0Cb47Tk5tNYQfnsn9L2oDHUmlhPd8xwpcnmyQucHJeZfSG3I7RTsbMrijfCtQn8RCizoGnyXpyhyJfhbMIQA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:89e21875-2511-4d67-a0f3-eece809cb7a5,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:e8f72b64-7e64-4e67-a26d-1a92a2376b47,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1ccb6752f39f11f1a7aecdb2598be72c-20261209
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1626462552; Wed, 09 Dec 2026 15:06:53 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:06:52 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 15:06:52 +0800
Message-ID: <fe4b40657fe905322302c2990e32434ad898bd73.camel@mediatek.com>
Subject: Re: [PATCH v3 1/2] scsi: ufs: core: Factor out TX EQTR FOM
 measurement helper
From: Peter Wang <peter.wang@mediatek.com>
To: Po-Wen Kao <powenkao@google.com>, <linux-scsi@vger.kernel.org>
CC: Konstantin Vyshetsky <vkon@google.com>, Randall Huang
	<huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, "Bart Van
 Assche" <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Bean Huo
	<beanhuo@iokpp.de>, Stanley Jhu <stanleyjhu@google.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, Kees Cook
	<kees+treewide@kernel.org>, <linux-kernel@vger.kernel.org>
Date: Wed, 9 Dec 2026 15:06:52 +0800
In-Reply-To: <20261209062318.3749399-2-powenkao@google.com>
References: <20261209062318.3749399-1-powenkao@google.com>
	 <20261209062318.3749399-2-powenkao@google.com>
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

On Wed, 2026-12-09 at 14:22 +0800, Po-Wen Kao wrote:
> From: Brian Kao <powenkao@google.com>
>=20
> Move TX EQTR steps 3-5 (applying settings, triggering UIC TX EQTR,
> and
> reading RX_FOM) out of the nested loop in __ufshcd_tx_eqtr() into a
> dedicated ufshcd_measure_tx_eqtr_fom() helper.
>=20
> This keeps __ufshcd_tx_eqtr() concise and prepares for repeating the
> per-setting measurement sequence in a subsequent patch. No functional
> change.
>=20
> Signed-off-by: Brian Kao <powenkao@google.com>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>
