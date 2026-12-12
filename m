Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072914;
	b=hNNFLZMgYdS+Rq2HP9JTTx9m0r3OOWWfAsL7L+ghqPpUkBNP3F5SYdP+CAW51CJHzyBy
	 VlS3cmKs35+pUIZ4A1BJdsVjgn3CwhJ/BipSaXDYyCwPacsr06ojCluDsUEMcDiP+bxT1
	 rMyXpCeKMHzS6ZOsr7wEYS7c0TusXKh1tlt+UzDbWzBKqeXG57ySL/XOrOrMjsP6+rkVM
	 w/GqlZw3G2cQ/hXttXaJ6CItzlnMT+V0AP9K66dPWc6trAIHQukVX6sw4ivSSFVBGS7Ja
	 62cUTjHPMpNrtwAOmkLuR2UjLgZ8BhmWpFI9P2cchg+s67RMXV3BcK7V0D2zf3WDAzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072914;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GbZOtTf+OmQLSeZRoRey6+F+tI3NqoQ4zCMm0SwOhWc=;
	b=kX421/El1TKffI9NwkqIvOwU7J/6kwQtaTajX0W6Quz7HSv9j8X5OuX36/OVdFPUnU0I
	 H6gMgXFEdsPGh10GHlfM830lOHz/iF2Y2gVUVVH64vraWF/uFbnbP784ejL7IuKK7Anhr
	 fJRLl+BcrNS8eIbMv0seKt/FpFMQ815r6ARY5YvRMVEKjeFvm4umX6qe3/Lf7pOrG3QYq
	 UKV4urJSmn9Yq0tIUIcZGLOQXQzwj+OrQhzO1H7ws1QuJssYvNPq5Re4KfTjPAMMh70SH
	 66kTpxYBwDFF6bNgwSUGbiVtx+7nKIYIKJFjc7suQBpkkpZN4QEUyDZsGwdsqYlcA2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F6axPh0j;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D56606A31D;
	Sat, 12 Dec 2026 10:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F6axPh0j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Gb
	ZOtTf+OmQLSeZRoRey6+F+tI3NqoQ4zCMm0SwOhWc=; b=F6axPh0jR9fyZzNGz4
	zRDDJ0fiMo5OJX/0TOvX9018Jyrq3CXbWtFW/yu5bD7/zgBR5JxaAtqtl4zVhlIo
	JDYzSqFONlOtlZU1fMPYnHFQ5/ZSH4nzCOcTruHMmngCcCa7AwmalHrw2URWmINM
	+NIEus2GV8GfIe8m5R1+kHb84=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3Rx77Jx1rjXvVOQ--.8413S2;
	Sat, 12 Dec 2026 18:54:52 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Hannes Reinecke <hare@kernel.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] scsi: myrs: pass io_base to disable_intr() and free IRQ before unmapping
Date: Sat, 12 Dec 2026 18:54:49 +0800
Message-ID: <20261212105450.82961-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3Rx77Jx1rjXvVOQ--.8413S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw1xWw43Ary5Kw47Xr13urg_yoW8AFyxpa
	yxX3yayr4xXFWS9a1DG3WkCF1YqaykGrykWFyaga9IyF45GFyYyry8tasFqF9xKrykAF47
	XrWvq348ury8Aw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jgsqXUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3BwrvmsdJ-wZkwAA3y

In myrs_cleanup(), cs->disable_intr(cs) passes struct myrs_hba * instead
of the MMIO register base cs->io_base (void __iomem *). Because the
disable_intr callbacks write to base + IRQMASK_OFFSET, this corrupts
struct myrs_hba instead of masking interrupts.

In addition, myrs_cleanup() calls myrs_unmap() and iounmap() before
free_irq(), allowing an active interrupt handler to touch freed DMA
mailboxes or unmapped MMIO registers during probe rollback or removal.

Pass cs->io_base to cs->disable_intr() and disable/free the IRQ before
releasing DMA buffers and unmapping MMIO.

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: 77266186397c ("scsi: myrs: Add Mylex RAID controller (SCSI interface)")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/scsi/myrs.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/myrs.c b/drivers/scsi/myrs.c
index 1192b01fa..2d37cd849 100644
--- a/drivers/scsi/myrs.c
+++ b/drivers/scsi/myrs.c
@@ -2268,17 +2268,18 @@ static void myrs_cleanup(struct myrs_hba *cs)
 {
 	struct pci_dev *pdev = cs->pdev;
 
+	if (cs->io_base && cs->disable_intr)
+		cs->disable_intr(cs->io_base);
+	if (cs->irq)
+		free_irq(cs->irq, cs);
+
 	/* Free the memory mailbox, status, and related structures */
 	myrs_unmap(cs);
 
 	if (cs->mmio_base) {
-		if (cs->disable_intr)
-			cs->disable_intr(cs);
 		iounmap(cs->mmio_base);
 		cs->mmio_base = NULL;
 	}
-	if (cs->irq)
-		free_irq(cs->irq, cs);
 	if (cs->io_addr)
 		release_region(cs->io_addr, 0x80);
 	pci_set_drvdata(pdev, NULL);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

