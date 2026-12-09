Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800063;
	b=zmOG0qGsJdOWemdQCTJSAlguJ5pdomaZLtDoQtHptbfcfcX+ncyLJnmqAZJv01BtrxHH
	 xPu7Yrii19sE4jbkKJhEBTUkOgVbBDUZdtYP6e31swJwAB3Q86bc5TROOfSZwUhBAYjj2
	 RqaQKejNGvRDzPD4Eveny2LtZxACAeWXvP8MLNw9oA9lMP2bdafDxRPIziVxzeSSghieD
	 xkzj9Ucr0rBEJLaedhcn+YJUgQIl0dwoj/Au8q2OECbelpMWli7D78ls9IxMq+mICFI/I
	 nJm7QJD5YCSEQiOds7cQ83Pnj1HLJ1HysDYXosAHYVlUJCGI9oa1zHI+e39snh5Tw3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800063;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=u7XG+zBJ17//fwHDqcyPdlRquYYqXjXgwFLPTxdZH1k=;
	b=NN6ExhDZI2fswPAsN0xkRm7Vj2IniTebaGQtjnPw23HvPhsGtRRcVEZXiJN7DvQGv+3A
	 2Px/0l5SxA5Z5DDn9x6CkZnkk037rIxAfuUpbgVGiSCBG8wQa1lGWMVsJQvN3DIvxpXFv
	 6ZHZXmbq4kE7cetA9IE1UmsUC6yxH/nkFUUr/5cf6hwdWbqnDQ1ORPGvz37TKfmK0AN4+
	 N9dsVoThurNIYuVarNWbfOQ0Z/MzQGVJp6aqGx544ennGNak7Ua7BfqTPDTM5sGySWKb4
	 Cg4MP/a0i2e0Q70A6dVQGhG35e5BB8XUBvmfzo/QPEmweswNTAm4dgCw2tdDlzZcBIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=i6ng8MBZ;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A288606A336;
	Wed,  9 Dec 2026 07:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A288606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=i6ng8MBZ
X-UUID: 37d50490f39f11f1a7aecdb2598be72c-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=u7XG+zBJ17//fwHDqcyPdlRquYYqXjXgwFLPTxdZH1k=;
	b=i6ng8MBZ6RA31KD2RlCDiBUHafyH/GwPLxlcau1UvX+dawqfTHDKrhOZvBuxNG7kggpozIOE9tH587YMhjKMDv+G3LMoSnba8KdvwJeHXC34zRvtNJYV7vesLAVZ99tKYcxPB7RdfO3iA9KlbfeGENYJu22NymGI1oCyVWIRkNw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:28a422d1-7fca-4f44-bd7c-40c08149825d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:dff92b64-7e64-4e67-a26d-1a92a2376b47,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|136|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 37d50490f39f11f1a7aecdb2598be72c-20261209
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1237949580; Wed, 09 Dec 2026 15:07:38 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:07:38 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 15:07:38 +0800
Message-ID: <ae23463c326b58e2ecb8a1e542d5c4ae52aac83c.camel@mediatek.com>
Subject: Re: [PATCH v3 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
From: Peter Wang <peter.wang@mediatek.com>
To: Po-Wen Kao <powenkao@google.com>, <linux-scsi@vger.kernel.org>
CC: Konstantin Vyshetsky <vkon@google.com>, Randall Huang
	<huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, "Bart Van
 Assche" <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Bean Huo
	<beanhuo@iokpp.de>, Stanley Jhu <stanleyjhu@google.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, Kees Cook
	<kees+treewide@kernel.org>, <linux-kernel@vger.kernel.org>
Date: Wed, 9 Dec 2026 15:07:37 +0800
In-Reply-To: <20261209062318.3749399-3-powenkao@google.com>
References: <20261209062318.3749399-1-powenkao@google.com>
	 <20261209062318.3749399-3-powenkao@google.com>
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
> Single-shot RX FOM measurements during UFS TX EQTR can exhibit
> run-to-run jitter, causing suboptimal TX EQ setting selection when
> nearby settings have similar eye margins.
>=20
> Add a txeq_meas_loops module parameter (default: 1, range: 1-100) to
> repeat per-setting TX EQTR measurements (steps 3-5: applying TX EQTR
> settings, triggering UIC TX EQTR, and reading RX_FOM) and average the
> results:
>=20
> - Re-apply TX EQTR settings each run (~5% of loop time on HS-G6
> =C2=A0 hardware) rather than assuming controllers or vendor hooks preserv=
e
> =C2=A0 them across runs, and snapshot txeq_meas_loops once per
> =C2=A0 __ufshcd_tx_eqtr() call.
> - Accumulate raw FOM values and pre-coding requests per lane in a
> =C2=A0 per-setting accumulator and track per-sweep best FOM sums in
> =C2=A0 struct ufshcd_tx_eqtr_data.
> - Rank TX EQ settings by accumulated fom_sum to preserve sub-LSB
> =C2=A0 resolution lost to integer division, while storing the rounded
> =C2=A0 average FOM (via DIV_ROUND_CLOSEST()) and pre-coding bit back in
> =C2=A0 RX_FOM format for ufshcd_tx_eqtr_data and debugfs. Pre-coding is
> =C2=A0 enabled if requested in any run, since enabling it unnecessarily i=
s
> =C2=A0 much less harmful than missing it when a lane needs protection
> =C2=A0 against DFE burst errors.
> - Count failed RX_FOM DME reads as 0 against the fixed meas_loops
> =C2=A0 divisor so settings with unreliable readbacks are penalized rather
> =C2=A0 than promoted on fewer samples.
>=20
> At the default txeq_meas_loops=3D1, TX EQ setting selection is
> unchanged.
>=20
> Verified module parameter bounds in QEMU UFS and multi-run HS-G6 TX
> EQTR on hardware with txeq_meas_loops=3D1 and 20.
>=20
> Signed-off-by: Brian Kao <powenkao@google.com>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>
