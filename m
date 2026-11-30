Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027116;
	b=aFYEKBqhukOMBI01vt1hzo9Ws4E+qCFJk4Rke0yohNEc0MDw0LCOwFABXRTv/4pEnb+h
	 hpMfMJ3WqblgE/vw+i3Z4VOM/TO1nSeMNluaPHGt58q9fCDPZdeSUcnCQch5KxiLjCK4H
	 P357JF4qVXSAFq8+itbp+yNjYjxo2KCw5UnTRBJ9E+F9thPGVokiG7+W+2i22Epe9dOYr
	 KvziJHa4BYZlphdQOP64zuyy0okUSxjhxECEeQVDT5WcYo0WpfPqr56GtgIuRnoV9whTN
	 IEvzBxSpW//QP1Fe0v1INhCcMSzOcLrHt7q5/3PDRLJ8Fu/wbqmJQ/lV940jcU6Xx4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027116;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=rbV1hsUDZXcGGz9Xlee1Wv4IcdlE1oLLJnzmSOd9pX8=;
	b=EjF3rxBWsb0jOPzXFic4KholBO7zRy8k9lbyY1sSwzIfU0tnBvgc/fm6GrcVaMVXLi/A
	 YP/f7PeR0KHQjs5PTHUdlSr7kztr1QPVOgph0CN8s9HC0GqZ5m/3xqLdjKUkULop4UwJ8
	 YxKe2Lddd7A3BtwIduMaWVzSxbO5xM1+0pzEZzgonOdMGlp1Z5p2hi8rlujffSuoX4Vk4
	 X88bmqRuL3kb/7NB27J8hrM9t62GSbh3XusmdiJRrR/0rMmF3x+xaFK0zQe//afxsXQJO
	 XttkrZv8TNVuPRHJCKevExHUpTafJY4O71c1cKPO4KLSoL93rtVkq5rFiEe8Yv5ay/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=c+1ddxjQ;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E30606A31C;
	Mon, 30 Nov 2026 08:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E30606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=c+1ddxjQ
X-UUID: 8e4e5f7eec9711f1b9cf3d4034dccee2-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=rbV1hsUDZXcGGz9Xlee1Wv4IcdlE1oLLJnzmSOd9pX8=;
	b=c+1ddxjQWgiI2+t1sCsf6SDQuufZyP6XbWNf6cU6/lBlx48LrTcRNVtUJwid/cqYBAzrojAP1pPeatIlrRWE9pBdV80pwZpGmDEleC5eB1sGNpN8i1Eob29p4Mkh+InclK9EvDmQq5VVF/jmVm5iGZeFudQrBOwFzXphwnezn1o=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:33421908-e13a-49a2-933e-8d351d9e5595,IP:0,U
	RL:0,TC:0,Content:2,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:2
X-CID-META: VersionHash:b0318ac,CLOUDID:401ffa66-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	4|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8e4e5f7eec9711f1b9cf3d4034dccee2-20261130
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2056868115; Mon, 30 Nov 2026 16:25:09 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 16:25:08 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 16:25:08 +0800
Message-ID: <3e6e2ab4d7ab38528b4cf639dc05e4820d10d14e.camel@mediatek.com>
Subject: Re: [PATCH v2 2/3] scsi: ufs: mediatek: allow clock scaling when
 ufs_fde is absent
From: Peter Wang <peter.wang@mediatek.com>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
CC: <martin.petersen@oracle.com>, <James.Bottomley@HansenPartnership.com>,
	<matthias.bgg@gmail.com>, <angelogioacchino.delregno@collabora.com>,
	<louisalexis.eyraud@collabora.com>, <linux-scsi@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Date: Mon, 30 Nov 2026 16:25:08 +0800
In-Reply-To: <179578594781.39039.17064629203450675282@gmail.com>
References: <20261126031008.27506-1-iasnezhkov@gmail.com>
	 <20261126031008.27506-3-iasnezhkov@gmail.com>
	 <7b7d94ab4283b82aec13eae3f9c1d2e77873d88f.camel@mediatek.com>
	 <179574184161.52486.4990124402659702610@gmail.com>
	 <484a58e10c4bc9cde24ef731a4bd3051b9decac6.camel@mediatek.com>
	 <179578594781.39039.17064629203450675282@gmail.com>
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

On Fri, 2026-11-27 at 21:25 +0800, Ilia Snezhkov wrote:
> Should ufs_fde remain optional as ufs_mtk_is_clk_scale_ready() and
> clk_fde_scale indicate? If so, I will update Patch 2/3's commit
> message
> in v3 to describe the mainline 5e5976f5242d mismatch cleanly
> (dropping
> the misleading MT6789 example) and carry your Reviewed-by tags on
> Patches 1/3 and 3/3. Or if ufs_fde is intended to be mandatory
> whenever
> clock scaling is enabled, please let me know and I can adjust
> accordingly.
>=20
> Best regards,
> Ilia

Hi Ilia,

Thank you for your detailed explanation.

I checked different platforms, and FDE is indeed not a=20
required setting. However, these platforms set ufs_fde_max_clki
and ufs_fde_min_clki to the same value. This patch allows that
unnecessary setting to be removed.

As I said at the beginning, the logic is basically fine,
so update the commit message should be enough.

Thanks
Peter

