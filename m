Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189103;
	b=d5SRuIkmPCHjcTLsvajyKzgcI1k9ZrX1HNZ8k2YNkXUtI0KFEqHlZraK/pPcAWulDyGF
	 QRokxg2K72sMlmynXlFMNqHScgQzZGkbEEkurfKK+xqE8dlATcqK8LyYFPZ4S/UAh0IWo
	 7MnR1o1F+5Ul+ximiTymD8HNIPH09r0aDW4bOtPvyZiWwwfdMtnKG2tNFCR8UNqHJaaWj
	 kK5oUBZI4wHymO3FvNiF4k08OAU5GdinQylOy4tz4c0itbPJNByekG+qx/WqjhjyTQRT1
	 DbS1fcF79579dW2Xh1f3eUgdEx9Ue9ksbHDRRVp8doIlfwnbNcRGwOgrU8BQNrbxDCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189103;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=AiKxCh+9BvOxEXLlSP5CqBkGQjFACk7dxQ5tMX2Ztfk=;
	b=oRzM3Yn37Is2sXHUdfheggovmi3iARJX1IkJQGF3NEOtgyEPCCqnWorovapVsYpIxtBs
	 XLZWxUgyShJJlBYLRqv2Gho7tBNN6cIxvCFFpr1sJHJ06OFTVYBbdqC0huqV3SzQuUYcr
	 9oHPZok88OsIHaOia1+7IPfIcaxZfGoCldGVRXL754H5jq1g7e5au+WblIUp2/qGo6IoQ
	 Eb4nXFVLmq3f5TF0fZ7fgalBXVCMW2nDvMgZuFzFfvsQa8sYyiUTjcuSdJWVFtOj/PuOB
	 HH/Ma+3B0A+qGxGBArY+Sei6+Y8zOpYOyV6WxFjLLjgt+lYT2gGz6b5VzqdtD7tfV9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C30H8Bel;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD3B606A31A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 05:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C30H8Bel
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ai
	KxCh+9BvOxEXLlSP5CqBkGQjFACk7dxQ5tMX2Ztfk=; b=C30H8Belrw5BacQNPr
	nYRJkV0pNVHionRzcMMnAlPI4iTnusE/3E4XZ34M8+Qh9QYlaCWi9BuKy+aC55Nn
	NoIY7BO1ULaHyvhSPmky3Lf+CB3LiqBoSJb+nWCvc6D+pgfYd0Nz6MtSzIxrsoRf
	pRsZVq9m6amklbrpH4vVakE3o=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBn14SMqw9rxL++JQ--.20703S2;
	Wed, 02 Dec 2026 13:24:29 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: njavali@marvell.com,
	GR-QLogic-Storage-Upstream@marvell.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	duane.grigsby@marvell.com,
	rhicksted@marvell.com,
	hare@suse.de,
	qutran@marvell.com
Cc: linux-scsi@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] scsi: qla2xxx: Release the EDIF free pool on probe failure
Date: Wed,  2 Dec 2026 13:24:27 +0800
Message-Id: <20261202052427.4048420-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgBn14SMqw9rxL++JQ--.20703S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jr15GFy3GF4rXF15Gw18Grg_yoWDGrbEvw
	48Xry2qr15KFW7Xr1xJr95A39xCF1qqryv9r1avryrAa4rZ3W7Jrs0qrW5Xa1SgayjyFW5
	Aw4DZayUur18XjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRK3kuDUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Q2sG2sPq43nAAAA3y

qla_edif_sadb_build_free_pool() allocates rx and tx sa_index
free pools, but the pools are not released on probe failure
after qla_edif_sadb_build_free_pool() succeeds, causing a
memory leak.

Fix this by adding qla_edif_sadb_release_free_pool() under
label iospace_config_failed.

Fixes: dd30706e73b7 ("scsi: qla2xxx: edif: Add key update")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/scsi/qla2xxx/qla_os.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3c412c7fb6fe..ba4b83547c3e 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -3785,6 +3785,7 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 			iounmap(ha->cregbase);
 	}
 	pci_release_selected_regions(ha->pdev, ha->bars);
+	qla_edif_sadb_release_free_pool(ha);
 	kfree(ha);
 
 disable_device:
-- 
2.25.1

