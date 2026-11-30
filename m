Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039665;
	b=imU5N89woeRAeV7lLzK2vZZOnXpwkJKJb+xJ1jsMCrnQj7r/b2UIwTSCUGjQBq+O0JZf
	 XiwTijjhDukfNxL5GHt+VQNcBjivXT6J74/mqPNXh01amK6HbGip48pTF+3DJRje+lUDV
	 BTSYYl1ThfAj2nsXQKbU/XJAVjh7xMEUMa0oDBuZeaHu8ciQ9RU3UAAZwm8W+ZovuUkMV
	 dj52cVkB5eqIHnxDRM1Sp9R0XMXq15HRLrnpAIz/pd4z4iCEObiEhhU5UYjsdBavzz1Kr
	 EDZXofgYMu9H80rNTtLkMkCuQJnEHcm0CVEVVZD3ENVHSAZwOPgfKP7G0oqfoi9Slag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039665;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=bWlJ0iA1vICjtLT5RTqlCsC0e6Oiq7+2SnnqiIxm3mM=;
	b=gyCnr7ptE8ynuiXyI7Dga3feTYuAVDL5TTHaGuGHhWvPoDRA2NGfD7l//PvKWTOlLkx8
	 MMjbUh/LwSOHCdx6fOkuTitJA+W+5R1Vf3UJvANhFf5l+QcG6J4h6Bp4/NTtvZ/hRJBqv
	 rKHCDhsFGKqTXceWZv1zvE1x8TLnPW6WgvoyyxKQHP0n2FwJT5yPh0DspnE1oCa39MpA4
	 e4DoMzsEHzClNPXZHPdohaHco4ABqOnbAiB/vp+UAforpn77rvA9J4Ikfdp/JRZopVTlT
	 ad6dxsPRkDujJoyjspGV1h3L4r/pXE1RFbJU4e4WN14gGHDhQcU52kxV4vALqVvQhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gmWvE+b+;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32618606A6B7;
	Mon, 30 Nov 2026 11:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32618606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gmWvE+b+
X-UUID: c78b3a7eecb411f1a7aecdb2598be72c-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=bWlJ0iA1vICjtLT5RTqlCsC0e6Oiq7+2SnnqiIxm3mM=;
	b=gmWvE+b+VDXkwOcojQ3RFTUqzDaBIJTwDzN8xhaL8LxxXp7Fy6Uj5uRs8eJQ4mGNLAzkhC+/4TDC9NLKzLrysXRzRyjWOxdHLQS6bzA60f4lZeHCb+jvpf0ldG19HkdXmxNcR38rwH48CmsYs28x2ov5sunGzLvZUFbrU0YpZIo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:d1e7b9dc-7483-4d6e-a7a8-6ff188317963,IP:0,U
	RL:0,TC:0,Content:8,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:8
X-CID-META: VersionHash:b0318ac,CLOUDID:7b298b31-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	4|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c78b3a7eecb411f1a7aecdb2598be72c-20261130
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1451400932; Mon, 30 Nov 2026 19:54:21 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 19:54:19 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 19:54:19 +0800
Message-ID: <b1130bd533ed2f5bf6a4c28e48cf2d9c9f685c44.camel@mediatek.com>
Subject: Re: [PATCH v3 2/3] scsi: ufs: mediatek: allow clock scaling when
 ufs_fde is absent
From: Peter Wang <peter.wang@mediatek.com>
To: <iasnezhkov@gmail.com>, <stanley.chu@mediatek.com>,
	<martin.petersen@oracle.com>, <James.Bottomley@HansenPartnership.com>
CC: <matthias.bgg@gmail.com>, <angelogioacchino.delregno@collabora.com>,
	<louisalexis.eyraud@collabora.com>, <linux-scsi@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <phone-devel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Date: Mon, 30 Nov 2026 19:54:19 +0800
In-Reply-To: <20261130103406.96018-3-iasnezhkov@gmail.com>
References: <20261130103406.96018-1-iasnezhkov@gmail.com>
	 <20261130103406.96018-3-iasnezhkov@gmail.com>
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

On Mon, 2026-11-30 at 10:34 +0000, Ilia Snezhkov via B4 Relay wrote:
> From: Ilia Snezhkov <iasnezhkov@gmail.com>
>=20
> ufs_mtk_is_clk_scale_ready() only requires ufs_sel, ufs_sel_max_src,
> and
> ufs_sel_min_src, and _ufs_mtk_clk_scale() already gates FDE clock
> scaling behind clk_fde_scale (mclk->ufs_fde_max_clki &&
> mclk->ufs_fde_min_clki). However, _ufs_mtk_clk_scale() still returns
> early on !fde_clki.
>=20
> Because of that check, platforms without FDE clock scaling currently
> have to provide dummy ufs_fde entries in DT (pointing ufs_fde_min_src
> and ufs_fde_max_src to the same clock); otherwise
> _ufs_mtk_clk_scale()
> silently becomes a no-op and neither switches ufs_sel nor updates
> dvfsrc-vcore when called from devfreq scaling, suspend/resume, or
> ufs_mtk_fix_clock_scaling().
>=20
> Only require clki (ufs_sel) in _ufs_mtk_clk_scale(), and gate
> clk_fde_scale on fde_clki being non-NULL alongside its min/max
> parents
> so platforms that do not use FDE scaling can omit the ufs_fde clock
> settings.
>=20
> Fixes: 5e5976f5242d ("scsi: ufs: host: mediatek: Support FDE (AES)
> clock scaling")
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---


Reviewed-by: Peter Wang <peter.wang@mediatek.com>
