Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234831;
	b=jD4TZrLqZtrrlzyOTZ52J2rr8HqC7tsIU1K8aM9UA7ApWNMeU+9fJAjE5aak5iiC+y/O
	 z06hziBbj+EqNggJEespUA9MF/1KGpDjll4/gPpfJapHEym2XoTzu05Nx3cP/Q6/AJWqf
	 kOi2AHuRyARQbzKOnaWJWmbi8/+Cjb7j2MKV0tVXKN3O+mj6TWRp1BDBM6aG+9AefNuPs
	 wzObtcsHecuxl5AZTVeY03Lw1Mrhl9hXrww5L41IjE+pv3upv15h/ZGD+D2WiZBOUd0ut
	 MObRV1nsPb1YVbut2Tbj4bj16KYGmsRfl2074kk/2y5gTvLgX6oj1IdWBLtYQIGKs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234831;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=zzw94Rsf3XspCngBi6GcqkqTs0m9OsUtw0w3DjYZ7Os=;
	b=qWmnEdjB7m0SlL/ltLxJmaMiEnj+DEvNhsVd6Q+6PdCeJmvwEhX9iVkiaazkcwIxtEaD
	 a76lEE3gAko+7P1VyWvFlTMXCuusRvUsiMVevvwk5pgOh1FdkXgC+luSenG1c83cxDN3B
	 hdS9b4MqYZPznJ8BlkbR6JG7bKn7kG5No9RZoFpTH1iaWrYmRP3LBG9WEq7AGtXTblfBc
	 +N4pTKRgmYr7KETLcISw/hmk3OSD1NTnbWuta0sVsGbVYPpY8iq5ddcPuCG38vWEXuQJt
	 p5z+2ytxSxBJPpncoRLZbH0zDvTNz6bToOGUuc42psPlHoxBFBPzqmvB9Id4yKI5m7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qucG+g7s;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB14606A327;
	Mon, 14 Dec 2026 07:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB14606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qucG+g7s
X-UUID: 788460d8f79311f1b9cf3d4034dccee2-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=zzw94Rsf3XspCngBi6GcqkqTs0m9OsUtw0w3DjYZ7Os=;
	b=qucG+g7sETJRPht77lAB4/PzGHodWdH/zFksj3oNJ0+CGEyzYCpkpOkLfdjDhr+04k9rw11ODwJiVGjl4OOAjiohOL3BcbEdsm2U5744/Y9Np2DhCGGsqJHOgjMM8X6t8tUWcgxpG1cFzN8pjKE/DgDtmmy+GEijALagXmxx0B4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:c5a85ba1-ad3a-4607-a94c-e5eab15bf0ba,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:1f3d4dd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|160|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,B
	EC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 788460d8f79311f1b9cf3d4034dccee2-20261214
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1261015189; Mon, 14 Dec 2026 15:53:37 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 15:53:36 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs11n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 14 Dec 2026 15:53:36 +0800
Message-ID: <1897ff48cbbf0c73ca079076b4eb757c7b1e4fc8.camel@mediatek.com>
Subject: Re: [PATCH v13 04/15] ufs: unipro: Add TX/RX FSM state attributes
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
Date: Mon, 14 Dec 2026 15:53:36 +0800
In-Reply-To: <20261211-b4-ufs-s32n7-v13-4-9c196a0a00a8@oss.nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
	 <20261211-b4-ufs-s32n7-v13-4-9c196a0a00a8@oss.nxp.com>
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
> Add TX_FSM_STATE and RX_FSM_STATE to include/ufs/unipro.h, as these
> are
> UniPro M-PHY attribute definitions rather than host controller
> specific
> ones.
>=20
> Remove the duplicated local definitions from the HiSilicon, Qualcomm
> and
> DesignWare UFS headers, and update the HiSilicon, Qualcomm and AMD
> Versal2
> users accordingly.
>=20
> This also prepares for using these definitions in a subsequent
> commit.
>=20
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
> Reviewed-by: Bart Van Assche <bvanassche@acm.org>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>
