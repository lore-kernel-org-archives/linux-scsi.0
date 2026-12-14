Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234503;
	b=pPgRhT93IW27bv+17bngfAJRQRidgT8jTdsmskQkcaI+KUTjuty3TvLSSPO02ZolNn2d
	 YMuVBg6NcPulTTuCMkM94VpSf3Ccd00EY1nVreBZ8rq2+9pgVSZaqGmHBcCPYaLv9vmbS
	 ycmXNVOeK7JCv426hwxYPgiHu+C/c3HXdsWpelb3u9KN9eDIKlh5BZU48SFXElZSu3pGs
	 iwPYyoiBkS0CqYEP3gDsZM38Frx1FuIXMJjcI+JszJUGG8JCh9QrDJIbymDnOb4p0eru6
	 tvCGjbokK8kQz+RkeG1D4cTAokCH+XFEWq7SB2ohSZsFdm+w7qKzuMIbc6qhfWz1H/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234503;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=9nDZDBCEpJmpjt+QrawN+5sKhShObxkMNTWciXCmVos=;
	b=zzSVeM/1axzlNgqNXevsCXljwdRPeIr61h+sXnGMARcVQSCdeNjb5j2my6JgwVXrXcJW
	 U6XlxSzGLmRETsjMUB8UfCOCKOxMocrhkgecLtHqHWn8Q7r4LuU8EEU3YJjt1F2iNgGQP
	 PzgYtXp/C79W6/p0W+bro6VQwDYbGTLV16lF6WFP0MvNbhoM0QD8VhnP6ha0TtfJ2kGJ9
	 hCeyRRcie6EeuZ2OLvyDBzG3woXl/LFqiw+H2UOP9IFzuCxLJMOwUkx1Rf+rHW++c6Bqf
	 HLNrGb/jvahxz4vi59j3V7kh72OsCvrx5pjYWfP9FCZ23XOq9FnDY8KdvrGCzRiqmYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=X1N4D7bM;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B9A606A33E;
	Mon, 14 Dec 2026 07:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B9A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=X1N4D7bM
X-UUID: b8732f72f79211f1a7aecdb2598be72c-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=9nDZDBCEpJmpjt+QrawN+5sKhShObxkMNTWciXCmVos=;
	b=X1N4D7bMPTJcLQzkxh7jpSsbQ5fsTHtyFfUTGSCXQwo/ZvUgGxos2iq0nK8WTQkloXVDkjfkE+9lvb4vg044pToC678rA8CnE0khjbHMK4MDRz1XvPofSt0w9CZ+r+JBhnyjwRTQ8LMz/xy9H+uIEeJSeqOD8Qh6nqsJzfbUTIc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:3b64762c-7d1e-4be2-a95e-0ad97189b42c,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:85d5c765-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|160|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,B
	EC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b8732f72f79211f1a7aecdb2598be72c-20261214
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2030362274; Mon, 14 Dec 2026 15:48:15 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 15:48:14 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs11n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 14 Dec 2026 15:48:14 +0800
Message-ID: <a0827350a615e476df937e52aae33fc5d8bbaa59.camel@mediatek.com>
Subject: Re: [PATCH v13 03/15] ufs: unipro: Move Tx/Rx FSM state definitions
 to unipro.h
From: Peter Wang <peter.wang@mediatek.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>, Alim Akhtar
	<alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, Bean Huo
	<beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, Asutosh Das
	<quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, Pedro Sousa
	<pedrom.sousa@synopsys.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>, Ajay Neeli <ajay.neeli@amd.com>, "Manivannan
 Sadhasivam" <mani@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>, Chaotian Jing
	<chaotian.jing@mediatek.com>, Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro
 Shimoda <yoshihiro.shimoda.uh@renesas.com>, Heiko Stuebner <heiko@sntech.de>,
	Orson Zhai <orsonzhai@gmail.com>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>,
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-msm@vger.kernel.org>, <linux-samsung-soc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-renesas-soc@vger.kernel.org>, <linux-rockchip@lists.infradead.org>,
	<imx@lists.linux.dev>, <devicetree@vger.kernel.org>, <eballetb@redhat.com>,
	"Frank Li" <Frank.Li@nxp.com>
Date: Mon, 14 Dec 2026 15:48:14 +0800
In-Reply-To: <20261211-b4-ufs-s32n7-v13-3-9c196a0a00a8@oss.nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
	 <20261211-b4-ufs-s32n7-v13-3-9c196a0a00a8@oss.nxp.com>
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

On Fri, 2026-12-11 at 10:41 +0100, Larisa Grigore wrote:
> Move the Tx/Rx FSM state definitions from ufshcd-dwc.h to
> include/ufs/unipro.h.
>=20
> These state values are UniPro/M-PHY related and are not specific to
> the DesignWare UFS host controller implementation, so unipro.h is a
> more appropriate location for sharing them.
>=20
> As part of this move, drop the driver-private TX_FSM_HIBERN8 define
> in
> ufs-hisi and ufs-qcom and repoint their Hibern8 checks at the shared
> UFS_TX_STATE_HIBERN8 enum constant. This is a no-op change.
>=20
> Since the definitions become visible to every user of the shared
> header, prefix the enum constants with UFS_ (e.g. RX_STATE_HIBERN8
> becomes UFS_RX_STATE_HIBERN8) to avoid polluting the global
> namespace,
> and update the existing AMD Versal2 users accordingly.
>=20
> This also prepares for using these definitions in a subsequent
> commit.
>=20
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
> Reviewed-by: Bart Van Assche <bvanassche@acm.org>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>
