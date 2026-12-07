Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636004;
	b=UjoTnu7oIHSnvaDtZHaP67KBP4mbwJqqXSe0AgTYHuMYnBfbkXwRtnN9tUfqY0bj2D4Q
	 A49QorPi+VJaX06PayHYLRzhyp/TXGpnEJCJTUg0STEmVHQ5/0NY79dN8Rp65LbMYPj1L
	 a88RSsdfnr7JUIDXgb6g1CMbXePKt0p5yAbCmQULngpcbZahcXp5EO4Ekb/B5mJWwxa73
	 oiF1YEjE6CS+8nffMRYJVf9seFIdXzqCYB3XZut1O/siyTMAgW6MUIwK7YmkWsa1Vuyqn
	 CD1BSf+ljqewQaGA3rcI7bgxUigUfMVgKQBf4KIxzTXgLbhmcUjXFwG/RHvjyTbzzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636004;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=vDs6WQkNMeXmZoPqthuhkJU9Qr2sUNugqgmJ+OTP9EU=;
	b=WsUzBcGrVGARmk0N5jAlmQKxrxhfm3D494RgO6Z5fOT0ovnUILKqP034G1Mk/iCOvNXl
	 2CWOFNgpOQ6r5l95ZTzNi/z9wm2b3DhFsUDMWR6styVXUMXlBONr8B1bRkn28NR7sIJj5
	 tY1YYXaNs9qq961TTd2/tCr2YmcLO+HbKCKy6k0FpbXK/CAXwWU1Yx7dyJmADs3d8a8iC
	 ocxD+CH8aDlK6zaU9kUKCWOVHJhmPK79l34MYBTlao2oWtG6TEvJ0VMrQl/kosvF0ahB9
	 qZrtjfUs06cLAJBWGnOWL8vMJ0BWO0xou/+FThWTaqSORSQghV2EdX6ruSxWQCY17mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=HEKWArf4;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAB8606A33D;
	Mon,  7 Dec 2026 09:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAB8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=HEKWArf4
X-UUID: 3bae67b6f22111f1b9cf3d4034dccee2-20261207
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=vDs6WQkNMeXmZoPqthuhkJU9Qr2sUNugqgmJ+OTP9EU=;
	b=HEKWArf4bMMVxZtxy98FeaS56t1X1hRc85dp+uqEuclGIaPP+qyxPc3hWSB3AcIIF0gu+rxLx2dvO31SX/frcMyXQMROpZw9jNJcolPBrRPnhgLA8hwZL8WFWo9qyi1Dm1CmVUc+EIe5YVt3TJ4cmjiuGYB+iWZ8AlQmm80mTbQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8aa08472-d508-4d8d-9fc5-d32dbccff141,IP:0,U
	RL:0,TC:0,Content:7,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:7
X-CID-META: VersionHash:d36851b,CLOUDID:ad92d931-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	4|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3bae67b6f22111f1b9cf3d4034dccee2-20261207
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1859076018; Mon, 07 Dec 2026 17:33:17 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 17:33:16 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 7 Dec 2026 17:33:16 +0800
Message-ID: <9a68ec38cc12590eab7cc6fda82f907bc6180cba.camel@mediatek.com>
Subject: Re: [PATCH v4 3/3] scsi: ufs: mediatek: round scalable clock bounds
 to clk_round_rate()
From: Peter Wang <peter.wang@mediatek.com>
To: <iasnezhkov@gmail.com>, <martin.petersen@oracle.com>,
	<James.Bottomley@HansenPartnership.com>
CC: <chu.stanley@gmail.com>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>,
	<louisalexis.eyraud@collabora.com>, <linux-scsi@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <phone-devel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Date: Mon, 7 Dec 2026 17:33:16 +0800
In-Reply-To: <20261207060537.91526-4-iasnezhkov@gmail.com>
References: <20261207060537.91526-1-iasnezhkov@gmail.com>
	 <20261207060537.91526-4-iasnezhkov@gmail.com>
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

On Mon, 2026-12-07 at 06:05 +0000, Ilia Snezhkov via B4 Relay wrote:
> From: Ilia Snezhkov <iasnezhkov@gmail.com>
>=20
> ufshcd_devfreq_target() determines scale_up via an exact equality
> check
> against clki->max_freq after rounding the target frequency. When a DT
> freq-table-hz lists a nominal value that a PLL-derived clock cannot
> hit
> exactly (for example, msdcpll_d2 on MT6789 delivers 191999939 Hz for
> a
> 192000000 Hz DT maximum), clk_round_rate() produces a rate that never
> equals clki->max_freq, so devfreq scales down once and can never
> scale
> back up.
>=20
> Round clki->max_freq and clki->min_freq to a fixed point of
> clk_round_rate() in ufs_mtk_init_clocks() for ufs_sel (and ufs_fde
> when
> present) before ufshcd_devfreq_init() builds the OPP table from those
> bounds. Iterating up to four times verifies that the subsequent
> clk_round_rate() call in ufshcd_devfreq_target() reproduces the
> stored
> bound rather than rounding down again. Skip the adjustment when
> hba->use_pm_opp is set (where devfreq uses the OPP table directly and
> ufshcd_clkscale_enable_store() passes clki->max_freq to
> ufshcd_opp_set_rate()), or when rounding fails, does not converge,
> overflows u32, or collapses min >=3D max. Update clki->curr_freq once
> from
> the pre-rounding bounds so max_rounded =3D=3D orig_min cannot overwrite
> it
> with min_rounded.
>=20
> Fixes: b7dbc686f60b ("scsi: ufs: ufs-mediatek: Support clk-scaling to
> optimize power consumption")
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>

