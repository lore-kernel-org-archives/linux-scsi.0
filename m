Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612488;
	b=s4qAMMH0E/e3IttEy4qA5wXZC8zvxDbo+vPJ0zxcwaEqiVFXe5Wc0TLYZteNTjXzJax2
	 p9kPIkGkcw/iYXaOAucgbofvKwkv9XP4KLXPUf0orXz8y7zaW4Cgxwe6tvMrLmPWoNM9t
	 IcQDTrUED+pPgH848iCKgo+PFQhaftOairt0+F4rvsUv9YqHsSOnW9KPdijYgHsvcqL1G
	 kT39JAXqSPcSxPug7blr5hnxDCooKF6ttBcpTy7optR96TakHF0HNLUYI+MKO6s7HwQz+
	 bRcnMYQ0nDNgXUfTE4EZ8Ogm9q/umTXeBX3sYhTYPI/4HwUUm4ocbYquEyspWL0EDCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5K3/csFvBSZsUft72yBwtPMMaDRmcbJ4xgGxR9WQ0Ek=;
	b=5RFOPNQ386Asfsdz0++7sDuq2ZgJe66CDk4BJX7T0E4W6dMflhQ+h6S5msY/2dj7i9Y4
	 zRl3EzeXeaP4EcjJ7B8xuFqfu+ynaCHaQAfU/T1j7Ir4RImyQZ9K+JWslaCPhZXYOwkUh
	 0Jjzj6D87YyaFZ3ToEBG4ljaj/hXWi64JuUhDe6wBBwVjynCWKMl4dkJsP/4MPbP3FKOx
	 a5sl8OEtmwigyW1Z5ZL+C9S1FoVe5NM8YyCAKIoHsvVz0jZPt771hqQtPoD49/sogmZUH
	 k02urNBu+gJMZM/LVq8y8GD+d3hKyBKdNKwzHFd7yJKpXzxhiIxFoAzRubTmM0Cn+1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSK7smfs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686C1606A6BB
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 16:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSK7smfs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808A21F000DB;
	Fri, 18 Dec 2026 16:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612488;
	bh=5K3/csFvBSZsUft72yBwtPMMaDRmcbJ4xgGxR9WQ0Ek=;
	h=From:To:Cc:Subject:Date;
	b=VSK7smfsn2fmWDj4zl97HTFe78uvllSC/OeDANKPgRTpSsk4w7I5ajbTCOV7zab6w
	 tZIJfxalx0E6xHKFU6qaJtkk1lopXsub8Z5sQ0mTMZpjchlcFrnWmdVxkaMRaXNo+c
	 xzJ3TM2rL4DLISny/0Z0XTqjj0aYINDso4sSB4+3tc+EbzJrR53ACeXHCVxF8HLHyS
	 IyDW4dr59elFr1vRDP9L3XC0pyiYs8Wabtr8Fr4S0DHb3L38Cyl03Vo46UcO/t3wnl
	 Y7xc8tAITG9tERsxoi1SSsB2xskaO/h9Pw2mejXdN1TTF/UN/F+S7AWj76tIRS6PfI
	 Iv9TeODXyd1rg==
From: Sasha Levin <sashal@kernel.org>
To: Brian King <brking@us.ibm.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: ipr: Don't take ipr_driver_lock under the host lock in __ipr_remove()
Date: Fri, 18 Dec 2026 11:48:06 -0500
Message-ID: <20261218164806.3544346-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

__ipr_remove() takes ipr_driver_lock with the host lock held to unlink
the adapter, while the ipr_halt() reboot notifier takes ipr_driver_lock
and then each listed adapter's host lock. Lockdep reports the inversion,
and a removal racing a reboot can deadlock.

Unlink the adapter before retaking the host lock. Only ipr_halt() walks
ipr_ioa_head, and it does so under ipr_driver_lock.

Found with slockdep.

Fixes: f72919ec2bbb ("[SCSI] ipr: implement shutdown changes and remove obsolete write cache parameter")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/ipr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/ipr.c b/drivers/scsi/ipr.c
index a68ec85a77801..e6fa104cf3c18 100644
--- a/drivers/scsi/ipr.c
+++ b/drivers/scsi/ipr.c
@@ -9711,12 +9711,12 @@ static void __ipr_remove(struct pci_dev *pdev)
 	if (ioa_cfg->reset_work_q)
 		flush_workqueue(ioa_cfg->reset_work_q);
 	INIT_LIST_HEAD(&ioa_cfg->used_res_q);
-	spin_lock_irqsave(&ioa_cfg->host->host_lock, host_lock_flags);
 
 	spin_lock_irqsave(&ipr_driver_lock, driver_lock_flags);
 	list_del(&ioa_cfg->queue);
 	spin_unlock_irqrestore(&ipr_driver_lock, driver_lock_flags);
 
+	spin_lock_irqsave(&ioa_cfg->host->host_lock, host_lock_flags);
 	if (ioa_cfg->sdt_state == ABORT_DUMP)
 		ioa_cfg->sdt_state = WAIT_FOR_DUMP;
 	spin_unlock_irqrestore(&ioa_cfg->host->host_lock, host_lock_flags);
-- 
2.53.0

