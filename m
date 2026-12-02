Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216254;
	b=rnCt0/p+mrn6hcTzWoINs8D7/S28lue3Ep/DtwSuKGZY2I7eD2+xCTbLX6YYsLJUPArq
	 sVP+lewJNYbVkCBwwc6H0ESBFGRjtt6ApKsrlCwRGNllsUk+iMhMHHmS/dxWCafJ8M3qC
	 iowWr62yVFkglJI4gF/CCPGjrs79P5aKLWzOD6KCXfArHB6hEsrKguZIpO1YhSwLvldfE
	 ahFx8gfL3osXpUzubvjZ2OKblbmuppYocNo/G8ZncYsPBZv1Gheh/C/q+VFjq9xvdkKrl
	 eHQHqkfELoVgcZ0CJbAPczUVo1YSfi2Lh5QNvKIMfhmaU7rXvIooNI8AXHXpOXHQ83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216254;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=n6UJXCSBOiAxUUQSZZ2R+bViuxlIxxX/5JFdY2mUbe4=;
	b=XTFXK9lHDRWb5bYWOAVPT7GlQyMIgCPkICNOoJfOOFrIE1STIE+T/cqaWXkrjzL+9fXt
	 Iv/UjRtHCOZJU0tc7glN5Xdxu6UiTpmI4RXF9bHKwqmjC5pA0eEwEtis+bC807B1bYjba
	 1Wtmst8DCpTg5D2z1wEJNXdSiVUQkZ61lbpHcN7BucCMHFzP9bzhsbFuMZshpo7JXDDfd
	 /K/2fA4PSsqX6DtgoTcpVXRq+sAqbKtUvXsPEaDN3Uu6ue7CxcO72QfKZy/BWG245HhPm
	 M1OGs5d1mA3Ln73dKCuItjzPIRemT/FeVlatAOql1jk9Nyg4q5xubO5GxCYiAfmtupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="Gi2/UgLI";
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD6B606A31A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 12:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Gi2/UgLI
X-UUID: ee80b680ee4f11f1b9cf3d4034dccee2-20261202
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=n6UJXCSBOiAxUUQSZZ2R+bViuxlIxxX/5JFdY2mUbe4=;
	b=Gi2/UgLI7vY9LQswo+O6DssfXhwWrcpPoARFMNO5CqKKb1QVRrujCvxjUKTRiy1WLJNKWVeH/nSe39iwc4mzUSyEisF/qQIqNmnb10motRXctdwSMeB1FOJT9hd5hvmZoQCCvRR0MOBLHgucAVa+QApq0OnY1wR3GUg+bQ/KQMw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:a2509c26-bd1e-48f7-8b3a-2d73d6d0888f,IP:0,U
	RL:0,TC:0,Content:2,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:2
X-CID-META: VersionHash:d36851b,CLOUDID:e5135d1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	4|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ee80b680ee4f11f1b9cf3d4034dccee2-20261202
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 758997453; Wed, 02 Dec 2026 20:57:29 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 20:57:28 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 2 Dec 2026 20:57:28 +0800
Message-ID: <a7b3e7cf2b5c2d6a8e0c221666ce25df305a9bf7.camel@mediatek.com>
Subject: Re: [PATCH v2] scsi: ufs: core: Apply PM QoS vote whenever the UFS
 clocks are on
From: Peter Wang <peter.wang@mediatek.com>
To: Manish Pandey <manish.pandey@oss.qualcomm.com>, "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Naveen Kumar Goud Arepalli
	<quic_narepall@quicinc.com>, Bart Van Assche <bvanassche@acm.org>, Maramaina
 Naresh <quic_mnaresh@quicinc.com>
CC: Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>, Nitin Rawat <quic_nitirawa@quicinc.com>,
	<linux-scsi@vger.kernel.org>
Date: Wed, 2 Dec 2026 20:57:28 +0800
In-Reply-To: <20261202104637.1339868-2-manish.pandey@oss.qualcomm.com>
References: <20261202104637.1339868-1-manish.pandey@oss.qualcomm.com>
	 <20261202104637.1339868-2-manish.pandey@oss.qualcomm.com>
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

On Wed, 2026-12-02 at 16:16 +0530, Manish Pandey wrote:
> ufshcd_setup_clocks() applied the PM QoS vote only when clock scaling
> was not supported, relying on ufshcd_scale_clks() otherwise. But that
> only updates the vote while scaling up or down, and a scale-down
> drops
> it while the clocks stay on. The CPUs can then enter deep idle while
> a
> request (e.g. a Query request) is still outstanding, delaying the
> completion interrupt and causing command timeouts.
>=20

Hi Manish Pandey,

It is not reasonable.
If a request may time out without CPU latency QoS support,
how did it work before patch 2777e73fc154 was added?
The CPU latency QoS concept is to speed up IRQ handling.=20
It does not mean that without CPU latency QoS support,
things will become so slow that problems occur.
So, only in scenarios that need the speedup should the
driver get the PM QoS.

Thanks
Peter
