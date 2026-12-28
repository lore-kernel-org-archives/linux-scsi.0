Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491189;
	b=1X3aNFEsvPzIjm8tsefhHRXlizglO2yGYHog4xYPIuylcOFknZJY5w5FJX/KmtYPn/Pl
	 YSJ5z1Wgg3WDTVgsEmbhuA1XnOLdRnxDTJFJ/3IzEnN+Djy6aJcxkL0xsaGDM2TKhvW5X
	 zbS0b9S6PNpdI53aIFMX4Y6SAfyRsGMmwwjpJEMMZC6/elZG5eDX2LIcVctyrxxdFkhFb
	 g8/krUSUodYtcUVkBBGU5Tq+IsWY7o/1aToEn7MbFpskxAUXlhUej/IK7Ta3J6ThKI3/J
	 pgI9QVohnGWTmIROxoyhYpvZXFgsgO0pz9mCZm2lE5uH/rGsxB5WjVKqsBb6s1UttSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491189;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Xvy0vjYG4d/N1OD9KjmxjZVYgsRkmHkPecbzPNsZ6lc=;
	b=kvloXIejUlOOW1NG3BVyiVOBM90DR7fn4Pwi6Ac0SxOp0yp+46CmrypBY6dELzIBlxgD
	 Dgr/7E7zdpa/EutNrWcVbeHh/AK5EeMisneTBmXJkkT9+pcjX5jj0SbnarXSL+7A0Xqqs
	 lmqvDyN3ldr9qxhvbNa5UzOcWPFPVXaHtWWCGH91mpAEi548SjqTDwZ4tLSG0P30GC+ee
	 UNHdQ64zu+GYNShD3pXmFp9SjGpmCDMuJye9QwsB18QQAcGL85v2YGew+XmyQNURu4mmz
	 ODH60Q33yXV0d91tAWcVR/YLehFpYhqOEOzjUnyJRJVdNQrUrJ2Z/uBgiElj8m+mXNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ikkAdg3o;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C04E3606A31F;
	Mon, 28 Dec 2026 20:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ikkAdg3o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=Xvy0v
	jYG4d/N1OD9KjmxjZVYgsRkmHkPecbzPNsZ6lc=; b=ikkAdg3oONENG0VkjAtNX
	ClzswhYJKnx2DYnG7JQthX//1GXcvZCH13cM+OF9X0G+eJV4trTZA9GDJ6sTFZKy
	/pMoVpX+ebM8wCLJ+PP7QDZO5wE8APOJNlaf4aCrNxvIeNN7YT1OYV/uDoEgV32y
	MCYYt+FM0dJEHG+BD0lcqo=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQCnLbktzDJrVRBTAA--.37305S2;
	Tue, 29 Dec 2026 04:53:02 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Brian King <brking@us.ibm.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: ipr: Avoid nesting ipr_driver_lock under the host lock on removal
Date: Tue, 29 Dec 2026 04:52:59 +0800
Message-ID: <20261228205259.69674-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yAQGZQCnLbktzDJrVRBTAA--.37305S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KFy7XFy8urW8uw17trWkZwb_yoW8Xw45pF
	Z8XFyak3s7Z39Fva1DAry7ZFyYyw4vgrWjgrWxGa43uF10y39Igr17Kas8tFyUtFs7XFn8
	JF4qyryru3WqvrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9mb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
	52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtV
	WrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAK
	I48JMxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW7MxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IY
	s7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr
	0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jqVbkUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

ipr_halt() holds ipr_driver_lock while iterating over ipr_ioa_head
and takes each adapter's host lock. During removal, __ipr_remove()
holds the host lock while acquiring ipr_driver_lock to unlink the
adapter. A reboot notification racing with removal can therefore
deadlock.

The adapter list is protected by ipr_driver_lock alone, as in
ipr_probe_ioa(). Unlink the adapter and release ipr_driver_lock
before taking the host lock to update sdt_state.

Fixes: f72919ec2bbb ("[SCSI] ipr: implement shutdown changes and remove obsolete write cache parameter")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/scsi/ipr.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/scsi/ipr.c b/drivers/scsi/ipr.c
index a68ec85a7780..aca40dae9513 100644
--- a/drivers/scsi/ipr.c
+++ b/drivers/scsi/ipr.c
@@ -9711,12 +9711,11 @@ static void __ipr_remove(struct pci_dev *pdev)
 	if (ioa_cfg->reset_work_q)
 		flush_workqueue(ioa_cfg->reset_work_q);
 	INIT_LIST_HEAD(&ioa_cfg->used_res_q);
-	spin_lock_irqsave(&ioa_cfg->host->host_lock, host_lock_flags);
-
 	spin_lock_irqsave(&ipr_driver_lock, driver_lock_flags);
 	list_del(&ioa_cfg->queue);
 	spin_unlock_irqrestore(&ipr_driver_lock, driver_lock_flags);
 
+	spin_lock_irqsave(&ioa_cfg->host->host_lock, host_lock_flags);
 	if (ioa_cfg->sdt_state == ABORT_DUMP)
 		ioa_cfg->sdt_state = WAIT_FOR_DUMP;
 	spin_unlock_irqrestore(&ioa_cfg->host->host_lock, host_lock_flags);

