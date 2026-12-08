Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711333;
	b=qMMGr0aIYDvcVj0VcLzuGO0RZ1DrDVLy5I6SMj8GF5CSSuVGIwHnOab6HsXXLFiGZugK
	 cjGRBq0B2YbNsh2EKGVgbKClv6quZAPQXINKvY5xEOlQV+Kon1NipJuq/kt2+s1V5OOD4
	 Hefu6ROvljxhKd9Fo9GGbxh3AwFgyeWx+TEK/GMmfWsg3tF1RfSRgZJOxoudQ9gU424O+
	 rV2EMPbozhiXbCNcWPQNBhrhuH7QRlQeSVS0KY+rNTw1U9PFQcJLGLYvjk3Jra6WuQt0w
	 V2PjCYTLUz+KShI4VJ+jrV3Z3uk+/C578nxmS22NAaVp+y/gCHPHdcHawgZdV81OBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711333;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=eCTZWtFPb5oJs7cPtQto90mpO0XxO2XDPfmIgp51UJo=;
	b=GRCkdFAq8IXphMSw6VvCj9VvCcRvxW6U8Zrhaiq4wjHtBxwzLxvm9RxYWIgzgjGlwloO
	 JbZJysZ6hREYKLc3j+RHxTSdLnXBpqQShjEOQyNZKJw4Jwld+tu8q0hq1iavZmQMtylR8
	 2EbohjaJacC1cdjp92p7RX9KbjIl/ZuocVXIiCjbiike26T1mzi+HASA4euDDHwABuSAy
	 o+mnBuHBsHtAMpoUl9BpPLaABV/2DteEGXId9fxK5+WwpGTklW4V2NEiCDxPFSND0i1Ds
	 kCm1ljNsXdbgc1f/ey5olzsXUnWBxUY0xUc0dOvmgnlIksmkhrCfhFXn+Zyonfp4u8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=q8DyUGyu;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBAD606A31D;
	Tue,  8 Dec 2026 06:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=q8DyUGyu
X-UUID: 9eebf30cf2d011f1b9cf3d4034dccee2-20261208
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=eCTZWtFPb5oJs7cPtQto90mpO0XxO2XDPfmIgp51UJo=;
	b=q8DyUGyuTzBV7zsJB7w5n1kSG+BfWljwjAAl3Rx6OeL4EPH2Zp11uu2L+VLhp9gXGyOj2C2UuXi2LglsFZkEDXh+aD+WHlth4Vi0440wWwswayPoo2FMuBnMONgFuBGZyTvcnirosDZIdoi9KPphE3uPweLttc9uIqmK5F7Z2OQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:4867a995-9827-4b24-ae3c-a2300c80ee4d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6aea5367-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|136|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9eebf30cf2d011f1b9cf3d4034dccee2-20261208
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1440949372; Tue, 08 Dec 2026 14:28:45 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 14:28:45 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 8 Dec 2026 14:28:45 +0800
Message-ID: <6565d02dd1d74f52cdc40a532f7f6a984963a28b.camel@mediatek.com>
Subject: Re: [PATCH v2 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
From: Peter Wang <peter.wang@mediatek.com>
To: Po-Wen Kao <powenkao@google.com>, <linux-scsi@vger.kernel.org>
CC: Konstantin Vyshetsky <vkon@google.com>, Randall Huang
	<huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, "Bart Van
 Assche" <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Bean Huo
	<beanhuo@iokpp.de>, Stanley Jhu <stanleyjhu@google.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>,
	<linux-kernel@vger.kernel.org>
Date: Tue, 8 Dec 2026 14:28:45 +0800
In-Reply-To: <20261208023330.1546554-3-powenkao@google.com>
References: <20261208023330.1546554-1-powenkao@google.com>
	 <20261208023330.1546554-3-powenkao@google.com>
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
> @@ -1055,52 +1102,103 @@ ufshcd_update_tx_eq_params(struct
> ufshcd_tx_eq_params *params,
> =C2=A0	rec->last_record_index++;
> =C2=A0}
> =C2=A0
> +static void ufshcd_accumulate_tx_eqtr_fom(struct tx_eqtr_iter *iter,
> +					=C2=A0 struct tx_eqtr_fom_accum
> *accum,
> +					=C2=A0 int num_lanes)
> +{
> +	int lane;
> +
> +	if (!iter->is_updated)
> +		return;
> +
> +	for (lane =3D 0; lane < num_lanes; lane++) {
> +		accum->fom_sum[lane] +=3D iter->fom[lane] &
> RX_FOM_VALUE_MASK;
> +		if (iter->fom[lane] & RX_FOM_PRECODING_EN_BIT)
> +			accum->precode_en[lane] =3D true;
> +	}
> +}
> +
> +static void ufshcd_finalize_tx_eqtr_fom(struct tx_eqtr_iter *iter,
> +					const struct
> tx_eqtr_fom_accum *accum,
> +					int num_lanes, unsigned int
> meas_loops)
> +{
> +	int lane;
> +
> +	if (!iter->is_updated)
> +		return;
> +
> +	for (lane =3D 0; lane < num_lanes; lane++) {
> +		u8 avg_fom =3D (u8)(accum->fom_sum[lane] /
> meas_loops);
> +
> +		iter->fom[lane] =3D avg_fom |
> +			(accum->precode_en[lane] ?
> RX_FOM_PRECODING_EN_BIT : 0);
> +	}
> +}
> +

Hi Brian,

Could add kernel-doc for these two function like the others in=20
this file?


>=20
> +	for (run =3D 0; run < meas_loops; run++) {
> +		/* Apply TX EQTR settings */
> +		ret =3D ufshcd_apply_tx_eqtr_settings(hba, pwr_mode,
> h_iter, d_iter);

Is it required to re-apply the TX EQTR settings on every run?
If not, could apply them once before the loop and only repeat
the trigger and RX_FOM read?

Thanks
Peter


