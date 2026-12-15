Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323295;
	b=GAMfzBGQD2qDTg9D803OL5Y3i1sFu/TfoyXqnKFnzcQELXnMI2i7DDRc80mfB3TzKAiI
	 dsKyolKGig2y20Bm+M6kucwFZffw6DxthZVP0pPsgsp8JnGhxhl71fOWMWyjLhY5G/zwf
	 mUjGcvG6o1azt1bPusFjUTKVq6O8oG0Rb9R1KrvTywpn7puR7BB9PTVo1KaQXdhmQYY2d
	 EwnVY9AFozmhLqwyCm7IB1xOWLeyd/cxO4tYMgb1NPUZSI0L0vU47/K7lKOhzXGeFYZZ9
	 0SpKEpp1KVEN4V4wG5OT2bxGnZR6AXfliIqfIImd/buzoZwANRtLsalDPA+XMorxeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323295;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:X-Hop-Count:
	 X-CMS-RootMailID:References;
	bh=qcWtLRmY0WpI7XtdkwnyeDNABbvVuBcHOh6vvBAEbNk=;
	b=iU6dNu/coVBQ964NCC9b0NXgYyKugGtRXaLYjgyKGXXwe1ptBgc77IfSrJ8XCaGupCbI
	 io1Eq57+da/3MoiRpdUMsYHEmx56ICCJsZCtidySsTqODEePXS0BayJVk2HSgbSdNagtn
	 GGCytJ3dYtwxojm8cU+39vmP/gD3gUzLINZSpBJS5kYFaokrAuPl5/eGxP0KjvCOWc89d
	 MCjFmZmClFl4ZKtLlZHWgL0OkVPz05WUgj6r7Swln0Qq+2PQc+C0WisXH3AKPDYWTkkRM
	 ztO0vY1NuoZOTc5HVsyzOs2R3OKzzC6JQUHNVnVHPwavui+DnN9J+xsYoEpKdgLbC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hI7bBplz;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6B8606A31D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 08:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hI7bBplz
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261215082805epoutp017328bb5533cfcfd2cba9037d6d05e0a3~xYAFsvcNM0544405444epoutp01O
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 08:28:05 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261215082805epoutp017328bb5533cfcfd2cba9037d6d05e0a3~xYAFsvcNM0544405444epoutp01O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797323285;
	bh=qcWtLRmY0WpI7XtdkwnyeDNABbvVuBcHOh6vvBAEbNk=;
	h=From:To:Cc:Subject:Date:References:From;
	b=hI7bBplzo+YIZAP2VELLJJcvOrvqpPSZ6/6gK/Jd61FXgNBkkIQ5Kwb9I8g9/pIpe
	 wUp90ok2ydNAMBmB/CwiZU8tfs92OtXi0nbtolCrttBekJ+It5cjChFBWuL55sqbhH
	 EbK66KYus8qxNG7z8bYX+jmje4xXugdMxI7HnwCQ=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261215082805epcas5p4481b82dcb8e991d3dac941e864d07fc3~xYAFSXXdr0058700587epcas5p4g;
	Tue, 15 Dec 2026 08:28:05 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jpVYK0Phlz6B9mJ; Tue, 15 Dec
	2026 08:28:05 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261215065106epcas5p2ec30a6006760aab4d42cfa553f916ab2~xWraJNbAw3274932749epcas5p2w;
	Tue, 15 Dec 2026 06:51:06 +0000 (GMT)
Received: from raman.samsungds.net (unknown [107.108.83.7]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261215065104epsmtip1dedc24eb88bf3b3cd74b602ccae341a4~xWrYY9LV40964409644epsmtip1i;
	Tue, 15 Dec 2026 06:51:04 +0000 (GMT)
From: Pranab Nandy <pranab.nandy@samsung.com>
To: alim.akhtar@samsung.com, bvanassche@acm.org, beanhuo@micron.com,
	stanleyjhu@google.com, James.Bottomley@HansenPartnership.com,
	mkp@kernel.org, peter.wang@mediatek.com, can.guo@oss.qualcomm.com,
	hy50.seo@samsung.com, john.garry@linux.dev, hyenc.jeong@samsung.com,
	linux-scsi@vger.kernel.org
Cc: Pranab Nandy <pranab.nandy@samsung.com>
Subject: [PATCH 1/2] scsi: ufs: core: Add quirk
 UFSHCD_QUIRK_SKIP_ACTIVE_ICC_LVL
Date: Tue, 15 Dec 2026 12:26:35 +0530
Message-Id: <2052256418.81797323285051.JavaMail.EPCPADP2NEW$@epcpadp2new>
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
X-CMS-MailID: 20261215065106epcas5p2ec30a6006760aab4d42cfa553f916ab2
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261215065106epcas5p2ec30a6006760aab4d42cfa553f916ab2
References: <CGME20261215065106epcas5p2ec30a6006760aab4d42cfa553f916ab2@epcas5p2.samsung.com>

In UFS I/O Virtualization, virtual host (VH) does not own or manage
the UFS device power resources and is not allowed to set bActiveICCLevel.

Add UFSHCD_QUIRK_SKIP_ACTIVE_ICC_LVL quirk to skip the configuration
for the VH. The physical host (PH) does not set it, so its behavior
is unchanged.

Signed-off-by: Pranab Nandy <pranab.nandy@samsung.com>
---
 drivers/ufs/core/ufshcd.c | 3 +++
 include/ufs/ufshcd.h      | 8 ++++++++
 2 files changed, 11 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 0ee1479b4984..33b325aceadf 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -8539,6 +8539,9 @@ static void ufshcd_set_active_icc_lvl(struct ufs_hba *hba)
 	u8 *desc_buf;
 	u32 icc_level;
 
+	if (hba->quirks & UFSHCD_QUIRK_SKIP_ACTIVE_ICC_LVL)
+		return;
+
 	desc_buf = kzalloc(QUERY_DESC_MAX_SIZE, GFP_KERNEL);
 	if (!desc_buf)
 		return;
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 4465e06fd394..23f8fbd3be8d 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -808,6 +808,14 @@ enum ufshcd_quirks {
 	 * allowed by M-PHY spec ver 6.0.
 	 */
 	UFSHCD_QUIRK_EXTENDED_TX_EQTR_ADAPT_LENGTH_L0L1L2L3	= 1 << 28,
+
+	/*
+	 * This quirk needs to be enabled when the host does not own the UFS
+	 * device power resources, e.g. a virtual host (VH) of a UFS I/O
+	 * Virtualization system, where bActiveICCLevel is managed by the
+	 * physical host (PH).
+	 */
+	UFSHCD_QUIRK_SKIP_ACTIVE_ICC_LVL		= 1 << 29,
 };
 
 enum ufshcd_caps {
-- 
2.34.1


