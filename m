Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254762;
	b=fXiyGJicLsRMTWLAH3Mt5zESVOvihCMWCphVfDuhuoLRw1DRW/vMe3Pf0wAReISoNw7b
	 ypTEHGM9mjG6CpIm12SZJwNpdnkJf7MkHLb/qgE4fn+q0HS0Ng84mBFDHq3CButl7/H14
	 TK96k8WxVmCL3vkS/l/UTssFnCDMHZuZjOo/QfVw730cfPYvDB6nj/GOaZbBol7Q90PWn
	 yUcUzUJI2vGAIj9TZRc/GKiIWZYtaZkFRTmLdrcG1ZC7nhQCvSlRHQcYRTXda2+OxAHhR
	 QX58+tPBsHFgH9VHdu+vXRJUhmQ+m6ZhMyUyRz2XiFZAI8pli6kdTNqkTzQmKmJYlKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254762;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fUumSyOzmt2IKsUvCF1GhXKaK0TRzKiXUoQvzHMBcuA=;
	b=rLwlgmtJHG3QfwcIRzpYqZTSIB4E8LLB4DR8mNZDM5eeMbfpPjFopDgzW2ZhVqPmEt+P
	 lUAMarAahRhCHo2Na5tlF29RrFppydYC+huBEhe7zsp5btL3460yt43IkhtqtpJvRHu5D
	 XDbKA/YLBOZuY9o7Z0p8uXZxriWUyGNjPbFXho98dk3EcREwCg234Sp01g20gpmagL0iC
	 VfCWKekgVzl8FsU9PS28SxarNLNsbawPrlQlIQg3Vr0z28BeMnpV1UKuYT1/i/5p+OFdt
	 Bg8xQirQ4ZLheWXFONGIy6CJZfFy1ASv7st3PN63Orkxp7REE0GXkSTqfX3U3i19rYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JYnjeZLU;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71C2606A31D;
	Mon, 14 Dec 2026 13:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JYnjeZLU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=fU
	umSyOzmt2IKsUvCF1GhXKaK0TRzKiXUoQvzHMBcuA=; b=JYnjeZLUQzsnmm74Hq
	CInOT2J4Qiok85nvHWfkK7CtnxAH8uchNADVzlVDJe3Zxu7JYC4HMQwdkvVSsgMo
	LQjzKKl/WJLtVSyzGKBV635LWNLY00s/DrPDIT+nP0dFwUKqcSfJPzGk//nu0jwi
	oD7NeaIOTPGXp9WMGnizRd++c=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAnqZJI7h9rstD7Lg--.36688S2;
	Mon, 14 Dec 2026 21:25:29 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Satish Kharat <satishkh@cisco.com>,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Karan Tilak Kumar <kartilak@cisco.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: fnic: start notify timer after probe initialization succeeds
Date: Mon, 14 Dec 2026 21:25:28 +0800
Message-ID: <20261214132528.227838-1-zihengw03@163.com>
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
X-CM-TRANSID:QCgvCgAnqZJI7h9rstD7Lg--.36688S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kry8JF1fCF4xXrWrJr1DZFb_yoW8ur15pF
	Z8G3y5CayUW3y0v3WUGw10kry3Z3s3u34jkF4kJwnrJFnxCFyDJF47AFy7WF15GFZrGFy3
	Zrn7tryUua1xJ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jtL05UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7glwwGsf7kmAEAAA3U

fnic_probe() calls fnic_notify_timer_start() before fnic_fdls_init(),
fnic_scsi_drv_init(), and fnic_nvme_drv_init(). In MSI mode,
fnic_notify_timer_start() arms fnic->notify_timer immediately, which
queues fnic->link_work, re-arms itself, and can start FDLS discovery
timers (such as iport.fabric.retry_timer).

If fnic_scsi_drv_init() or fnic_nvme_drv_init() subsequently fails, the
error unwind path frees interrupts and kfree(fnic) without stopping the
timer or pending work, causing use-after-free. Calling
fnic_notify_timer_start() before fnic_fdls_init() also starts link event
handling before FDLS state and host setup complete.

Move fnic_notify_timer_start() to after vnic_intr_unmask(), once all
fallible initialization steps in fnic_probe() have succeeded.

Compile-tested only on x86_64.

Fixes: 9243626c211e ("scsi: fnic: Modify fnic interfaces to use FDLS")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/scsi/fnic/fnic_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/fnic/fnic_main.c b/drivers/scsi/fnic/fnic_main.c
index a19c0b0d812d..2dc7140ce98a 100644
--- a/drivers/scsi/fnic/fnic_main.c
+++ b/drivers/scsi/fnic/fnic_main.c
@@ -1193,8 +1193,6 @@ static int fnic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		goto err_out_fnic_request_intr;
 	}
 
-	fnic_notify_timer_start(fnic);
-
 	fnic_fdls_init(fnic, (fnic->config.flags & VFCF_FIP_CAPABLE));
 
 	if (IS_FNIC_FCP_INITIATOR(fnic)) {
@@ -1216,6 +1214,8 @@ static int fnic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	for (i = 0; i < fnic->intr_count; i++)
 		vnic_intr_unmask(&fnic->intr[i]);
 
+	fnic_notify_timer_start(fnic);
+
 	spin_lock_irqsave(&fnic_list_lock, flags);
 	list_add_tail(&fnic->list, &fnic_list);
 	spin_unlock_irqrestore(&fnic_list_lock, flags);
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

