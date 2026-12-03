Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265051;
	b=tbuHwtl2VvehUSM/3SJnYggh4XHUnBhuNq9CCp/P3WilfC6poTfD1OjZBHAQXz8/V3wx
	 9PovtqGITlCfgDWTxp3oy0PYGcsgYXFKlhkp8p0V+9MZLy+0tQMJc6h4AocnF7F/LPPN8
	 G9DIywZTgR73NV6MG401hBSXyoCgkMyxJEvDlG+WWk/Ku+L9vVJ+zbreGuk+qHme55rzr
	 whzx28ngtvWifsYxe5kKUr4UA3AlHLAh4TDBFLSabY9HOQ4g7KrSUZ0gj5MjYk5AQq+C2
	 zPAZpcj/i/iEi82j3YLmG+hwX4DKdoCU2WDknMMZCuzKrWFMTMzwkXDsD1Tv8QB681g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265051;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=KNnpom8VlwHDJwBXg/eZfQjXAQ/7z+83FGTsZNC2Eac=;
	b=W4gK1Ltu/qkGsaTFO4UH5vg6ISe0ySOHCL4g9CaqBqzKGqCPfM/7mGvXLrCZu0OCOrLZ
	 rbHiqrnwXXIXjX/90in0O7EnfiqAm0vY19BGrg8mkEwbweiorhfGAnmLRX+v9qFjcpk7X
	 +HQqtboxjVF3IRsOis4hFsNlegGjBU7bnRwFPYW8aP9sCUR7mO6nZT/v5moHUW21otUpz
	 +nJLJUv93oRNLDahIwTqHioE4Gs4DTdUYV7Pv3cM6M2vd6UR2K/GgKVyDOedm5pmxdXU7
	 byX280JT2JSalj9LEu2M+02crWEP8CYztzS4yqnD2BwHku+TYwV6AVo0kLsGy2aoUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D9e132Lr;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB58606A32C
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 02:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB58606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D9e132Lr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=KN
	npom8VlwHDJwBXg/eZfQjXAQ/7z+83FGTsZNC2Eac=; b=D9e132LrFcsedcPDHI
	jw7YJbIZz/GfLiJiAANDT9S5MhpoGwyDL78nQJXqeChZeTuIKDdqf9Xvqnf40Mb3
	lyIlPKV7W2CyOA2R6WNS3UjO5yB75j1mOLaIB2AS1TyTlDTw2ZtkZPG9BtHHj4e0
	IDGWo/5D598mKc8CPLBuFGyrw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCXno451BBrRL81Jg--.13278S5;
	Thu, 03 Dec 2026 10:30:22 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	kewei@marvell.com,
	jgarzik@redhat.com,
	ayan@marvell.com,
	jasonchu@marvell.com
Cc: linux-scsi@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 3/3] scsi: mvsas: free SAS host resources on probe failure and removal
Date: Thu,  3 Dec 2026 10:29:47 +0800
Message-Id: <20261203022947.575455-4-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203022947.575455-1-fuwh1120@163.com>
References: <20261203022947.575455-1-fuwh1120@163.com>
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
X-CM-TRANSID:QCgvCgCXno451BBrRL81Jg--.13278S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7AryDWFyfXFyUWw1fAw47Arb_yoW8Aw18pa
	yrGa4Ykrn7Krn29w4DGa18Aa45Ka1kC3s7Kay0k34fWr17Aa40qFy2kFyUuasrAFWkG3Zx
	tFs5KF1kWFyUta7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joeHDUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h4jwmsQ1D6rzQAA3m

The SAS host structure leaks if mvs_prep_sas_ha_init() fails. Failures
later in probe also leak the PHY and port pointer arrays and the
Marvell host private data. The private data survives driver removal.

Free the SAS host structure on preparation failure. On subsequent
failures, free the arrays and private data after unwinding the
cores. Free the private data on removal after draining the tasklet
and releasing the cores. Clear the PCI driver data before freeing
the SAS host structures.

Found it by self-developed static analysis tool.

Fixes: 20b09c2992fe ("[SCSI] mvsas: add support for 94xx; layout change; bug fixes")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/scsi/mvsas/mv_init.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/mvsas/mv_init.c b/drivers/scsi/mvsas/mv_init.c
index 13b37b5e6511..5ff45a066f19 100644
--- a/drivers/scsi/mvsas/mv_init.c
+++ b/drivers/scsi/mvsas/mv_init.c
@@ -511,7 +511,7 @@ static int mvs_pci_init(struct pci_dev *pdev, const struct pci_device_id *ent)
 	rc = mvs_prep_sas_ha_init(shost, chip);
 	if (rc) {
 		rc = -ENOMEM;
-		goto err_put_host;
+		goto err_free_sha;
 	}
 
 	mpi = sha->lldd_ha;
@@ -566,6 +566,12 @@ err_free_cores:
 	pci_clear_master(pdev);
 	while (nhost)
 		mvs_free(mpi->mvi[--nhost]);
+	pci_set_drvdata(pdev, NULL);
+	kfree(mpi);
+	kfree(sha->sas_phy);
+	kfree(sha->sas_port);
+err_free_sha:
+	kfree(sha);
 err_put_host:
 	scsi_host_put(shost);
 err_out_regions:
@@ -597,6 +603,8 @@ static void mvs_pci_remove(struct pci_dev *pdev)
 		mvs_free(mpi->mvi[i]);
 
 	scsi_host_put(sha->shost);
+	pci_set_drvdata(pdev, NULL);
+	kfree(mpi);
 	kfree(sha->sas_phy);
 	kfree(sha->sas_port);
 	kfree(sha);
-- 
2.25.1

