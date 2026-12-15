Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323298;
	b=nbN4YSmmV9kf0pjLqfFEMa1Lte1NC+pP03KFfwokxwr65DZCfVc23cyyoTwyodt7IQxo
	 WSfeXZYSdo1xRkNE3BgoE2Qr0hICGt2w7q3iSgpWl7OdOXm4zYLCefrNlucjfgyNb8dVA
	 n4Tt5uqS2tIz08O3r1fQhO61/XBhkewNMrheKwtwGXGzOnm48Qynns8APADscjquQSTr/
	 vImNZ9kjlOaO1/uJ3rZtvVe74wVHNLlle7ViH52eWcLv7huACE49dIT6W4Li1BcMavs/j
	 /f7y79r514/O17jj2Q+MLr6OcD0KmJZ/rKMgb52qPj3eG73/uethtbgm3D3TYONyunw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323298;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:X-Hop-Count:
	 X-CMS-RootMailID:References;
	bh=PjBeVCDvfVjBjDUP4MMnsPDplyMzGtgmlqsxMjK8DuI=;
	b=u/zR0AsxYFerqvOQvHRrcr/T8WD3F5YAIIcqCE3ruGYRocJ9hcOAehGODkeLc3fSQJ0W
	 yiCgTP9Aljwuz5EhGN5fdx68CRafoAmUkGBcXiFeibPFDwC01QsGSVH3HUmJ3CuS9OFIz
	 PFJ16addgHo+iupW1L9jKmhN0hip8499GWSyq1bBBMXBj5zGsI8/g/kNgSw9gM7cO1rFo
	 5Mvm6csvz7mK7oYG9rqumStZ8zGT9DeLuuzCWu+zlSGuCMo+VRi7EbtO4uE0+qKYxRBTq
	 mRJ7PYHN8MDIxxQmG+bhH89N4slOaHRnvxGJ/gj99u4UFj/77+ABUrSDco+mKLyykdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uCf2LsHN;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DCA606A31D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 08:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8DCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uCf2LsHN
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261215082809epoutp014d3add82181ba5f664f70be47ecb1692~xYAJjArr-0544805448epoutp01g
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 08:28:09 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261215082809epoutp014d3add82181ba5f664f70be47ecb1692~xYAJjArr-0544805448epoutp01g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797323289;
	bh=PjBeVCDvfVjBjDUP4MMnsPDplyMzGtgmlqsxMjK8DuI=;
	h=From:To:Cc:Subject:Date:References:From;
	b=uCf2LsHNE4nz1ut01KSQGrsAaKkulOWqG6kOyql26lQq3UiHaqHUoVGj2Ck11oKYL
	 2WDmMlpm8TZHPVnLM652ZprPshrfNcPOdXNufQ5hy8KwK5ghzDUGtU0pBYaarAa4ZZ
	 jt3k6+k16qloJ5zoD8bctXj1qvoKDP+m25rqRptY=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261215082806epcas5p2828d4c458dee74daf407a4a951c580ba~xYAGLzi4M1813218132epcas5p2N;
	Tue, 15 Dec 2026 08:28:06 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jpVYL07sGz3hhTC; Tue, 15 Dec
	2026 08:28:06 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261215065131epcas5p211041a3ba224040e066c410f62576109~xWrxu_8DZ0313603136epcas5p22;
	Tue, 15 Dec 2026 06:51:31 +0000 (GMT)
Received: from raman.samsungds.net (unknown [107.108.83.7]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261215065129epsmtip1b920ee116f47744cbeba4cf83d5fdc74~xWrv_whXW1414114141epsmtip1w;
	Tue, 15 Dec 2026 06:51:29 +0000 (GMT)
From: Pranab Nandy <pranab.nandy@samsung.com>
To: alim.akhtar@samsung.com, bvanassche@acm.org, beanhuo@micron.com,
	stanleyjhu@google.com, James.Bottomley@HansenPartnership.com,
	mkp@kernel.org, peter.wang@mediatek.com, can.guo@oss.qualcomm.com,
	hy50.seo@samsung.com, john.garry@linux.dev, hyenc.jeong@samsung.com,
	linux-scsi@vger.kernel.org
Cc: Pranab Nandy <pranab.nandy@samsung.com>
Subject: [PATCH 2/2] scsi: ufs: ufs-exynos: Set
 UFSHCD_QUIRK_SKIP_ACTIVE_ICC_LVL quirk
Date: Tue, 15 Dec 2026 12:26:51 +0530
Message-Id: <1384010761.101797323286007.JavaMail.EPCPADP2NEW$@epcpadp2new>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261215065131epcas5p211041a3ba224040e066c410f62576109
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261215065131epcas5p211041a3ba224040e066c410f62576109
References: <CGME20261215065131epcas5p211041a3ba224040e066c410f62576109@epcas5p2.samsung.com>

Enable UFSHCD_QUIRK_SKIP_ACTIVE_ICC_LVL quirk for the
ExynosAuto v9 virtual host (VH) to skip the configuration.
Without this quirk, the VH reads the power descriptor
during probe and that query times out three times at
1.5s each, delaying the VH boot by about 4.5s.

Signed-off-by: Pranab Nandy <pranab.nandy@samsung.com>
---
 drivers/ufs/host/ufs-exynos.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 265e01467a9b..3c3a53202b14 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -2201,6 +2201,7 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_vh_drvs = {
 				  UFSHCI_QUIRK_BROKEN_HCE |
 				  UFSHCD_QUIRK_BROKEN_UIC_CMD |
 				  UFSHCD_QUIRK_SKIP_PH_CONFIGURATION |
+				  UFSHCD_QUIRK_SKIP_ACTIVE_ICC_LVL |
 				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
 	.opts			= EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX,
 };
-- 
2.34.1


