Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717972;
	b=jjTRRN504mjlHrx67cQh6BHKld1ctYC/QlPp2/MLsZBFh6qhdWsOoA1ymyBmqrqpOfXU
	 qWzXOVyOgBFLOz1sF2YiLtydDs6zP7FSlRN+MZkwXegcjFl+NvWFj41L/AZTd2L/QnBLh
	 XZQbLDWWTxaZXYhO87RAMYrA2/tWSyZYFfO51K65R9nixaP76A6kz5cVfFpW6Y4V0ODYr
	 +Uyw6kcsRL7/RZ3lc3Jw8ugycNsmeMylcrMQuqkixnq0KfWNxznTGuYEmEUR4gMt6eEzV
	 76O1elnmFHkoxpdPE0TePj6L3rSSa+W/LR1860V25loAFCWFT53KWE/dbmt+zNadwlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717972;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=2yj76six25ZWRI/TCRtS/pslNpOiDc8h3pSJ1+JZyH4=;
	b=DAi7QDHbnnCWo4VmxLWaN7eFbqMTeINfGfgS8bNxrIn3O51XVD6vJCCG1YvMnMc2csYN
	 kidNNgpq+BRK2MeoewB4dFn/J0gSNP2/n/9IZ2kNCx2dkBD/YODUHMaT30Rf79fZvqpv2
	 wcqf9bgF0NMf1v3yQeUVc77Y5ImzslFboBpzg38KgHVbvzY0ZwMRHh18xb31eQ4SX7k5J
	 eCmBRAwcThh+//ApNtGmSY3QXa5+lt63ctGH4FgM3q2jwvoUkI3tofTdoXFvY8G6TBwEn
	 +EX2VsAbNcnNfXRiDqgwqnzt8iUvk9p4eWadHK3ADsHF1x980KDEuF66wg0tpPN9RKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="E/D1y4iS";
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C58606A32F
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 08:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C58606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=E/D1y4iS
X-UUID: 1417fefaf2e011f1b9cf3d4034dccee2-20261208
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=2yj76six25ZWRI/TCRtS/pslNpOiDc8h3pSJ1+JZyH4=;
	b=E/D1y4iSKCAcxUOLUIO3pn0UOcwNVIWRPVezF6+VbuvlqIpgJrlzpO75N28UuqIdWdy9/cjDsKEIFuGChk+acBPKua2/inpmWA1qgzW562LNQDlk8vFO5o3vSIEo46Jk5SpPbBfrVmo2h69VTqBemlTFDiafZTCEe7nYq0/bWrk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:becc8f98-16a3-4efe-acfe-e8836ea14fd0,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:bf569b1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1417fefaf2e011f1b9cf3d4034dccee2-20261208
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1120688497; Tue, 08 Dec 2026 16:19:24 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 16:19:23 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 8 Dec 2026 16:19:23 +0800
Message-ID: <8ea47f41c7df1b87daec01de5c39b016780783ec.camel@mediatek.com>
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
Date: Tue, 8 Dec 2026 16:19:23 +0800
In-Reply-To: <05cf76c6-756b-45c1-8840-aff46873d688@oss.qualcomm.com>
References: <20261202104637.1339868-1-manish.pandey@oss.qualcomm.com>
	 <20261202104637.1339868-2-manish.pandey@oss.qualcomm.com>
	 <a7b3e7cf2b5c2d6a8e0c221666ce25df305a9bf7.camel@mediatek.com>
	 <05cf76c6-756b-45c1-8840-aff46873d688@oss.qualcomm.com>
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

On Thu, 2026-12-03 at 12:26 +0530, Manish Pandey wrote:
> On some SoCs, the vote is not just a latency optimization, it
> prevents the CPU/GIC power collapse that can drop a UFS completion.
>=20
> With MCQ + ESI the completion interrupt is a platform-MSI
> (ITS-pMSI-...ufshc), i.e. a write to the GIC ITS.
> A 0-latency cpu_latency_qos vote keeps the CPUs out of the deep idle
> state in which the GIC is power-collapsed. Without the vote, during
> active UFS I/O the system can enter that deep idle state, and a
> completion MSI then targets a powered-down GIC and is lost/delayed,
> so the command may time out. On a failing boot we see exactly:
> high ESI queue interrupt counts, and a NOC snapshot with
> xm_ufs_mem and gic transactions stuck.
>=20
>=20

Hi Manish,

Thanks for the explanation. If a completion MSI can be lost
because the GIC is power-collapsed in a deep idle state, this
looks like an SoC or platform issue rather than a generic UFS
core problem. The same would affect any other MSI device
(e.g. NVMe), so it should be handled at the platform level,
such as the idle states or power domain constraints.

The PM QoS vote was added for performance (2777e73fc154), and
holding it whenever the clocks are on will cost power on
platforms that do not have this issue. If a workaround in UFS
is really needed, could it be limited to the affected SoC,
for example in the vendor driver?

Thanks,
Peter
