Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784814;
	b=0GAXQLFRSRVGVLWWwyAS+LaYz/rAuOo/xbeelIcv7nOrUbk92fOKdyL8o+U+vi3KGLVn
	 KojGhLh3+CsA9xW1gtXLDEEwy+g1CZcXzv8RZngrvk531dZtEghqKXd6BFi8GwcwBmACi
	 4hLOly2smefifPGfc4ED/fe0pf7C0StEYDavihaxeq3RbIBjlgc6Q6RzKwOaecLanb0Vp
	 yGoAql1gk1jmliwBYyvN5E7MfGeL18f0WW24pfO46gHwy+hecj3lxVtNbI87YVoHZWYlQ
	 tYAEs4UG+DLAmA7XWOV6N8YYoYbAhP1tiUylEECLdtgkf7plPwg71gnZSiFwWl2A/kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784814;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Te/28xEq2Fed4+6lXKqyEHichncgBlXm2Nf2pnDOTQk=;
	b=h0DYrM03rFyB6AdBUnT/JWuhnupVr0yFB8EP9WSUiU2Jcj1287pKmNeP0y/SV3n7UVY8
	 1elxX02T7qWDqmNpIJyW4tmfGuDx5q/qtS8PzZ4jnFN70gFK0cClbvDr2nkX7IY/2R0Gz
	 j5Aq7HS9mkQyD+BicO6yaaYlO+nmRE8X5ZOchFQhyYB7g56AGnijrGoER6TnHc/rc5XFJ
	 xGvwVqZICkFtiwV4e2OZZas/iZZlNP1sCRzJ4z9Orf6Argq8GBc1e+btZMO2AQtAEIgwH
	 F5CwuOtv+V5i7/XUdUPNT9Zyr+J1WQMiYKBkiAGuysEjs+Bl4L3/91avV6ZnB9wrhqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B796606A31D;
	Wed,  9 Dec 2026 02:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B796606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Te/28xEq2F
	ed4+6lXKqyEHichncgBlXm2Nf2pnDOTQk=; b=yglrMhXHD2BUHIoC45cJKgkGXM
	c6+thYZLyiqbnU7SsymkHRkBItB9HWapGYcBfXKUnY7/QBC3Han6RRJgvst6OhUz
	t2tlm96WAejL7+nkPRdnokVqmXqJhFnevTkRTv0nWTYLeoi0WdI/0geqHnPXgEvL
	WnukmHjwMZIU14DM0=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAmSpBowhhrIPIQAA--.11799S6;
	Wed, 09 Dec 2026 10:53:24 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: XinCheng Wang <26031212453@stu.xidian.edu.cn>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Finn Thain <fthain@linux-m68k.org>
Subject: [PATCH] scsi: esp_scsi: Free pooled command entries when unregistering
Date: Wed,  9 Dec 2026 10:52:23 +0800
Message-Id: <20261209025223.3453-5-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAmSpBowhhrIPIQAA--.11799S6
X-Coremail-Antispam: 1UD129KBjvJXoW7uF43uFW8WF4fXFW5uw4Durg_yoW8Ar1fpF
	4fCa45CrWqqr47Kw43Aa1aqFyYva1kWFWUu3W293s3Zr1DGrWIqr9Yva4jgF90qr10yrW7
	JFZ8tFy5CFWjyrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPKb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4l
	Yx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrw
	CY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8
	JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU
	0xZFpf9x07j0FALUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUCCWsYGH9VuwAAs1

esp_get_ent() allocates command entries when esp_cmd_pool is empty, and
completed commands return their entries to the pool. scsi_esp_unregister()
only removes the SCSI host, so the pooled entries are lost when the host
allocation is subsequently released.

Drain the command pool after scsi_remove_host() has stopped new commands
and drained the devices. Hold the host lock while draining the pool to
serialize with the completion path returning entries after scsi_done().

Fixes: cd9ad58d4061 ("[SCSI] SUNESP: Complete driver rewrite to version 2.0")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/scsi/esp_scsi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/scsi/esp_scsi.c b/drivers/scsi/esp_scsi.c
index 9993b0ae9c4f27163e0f87d52e0461655ad62ad1..5d51ce9efd72678e70e244816ba78311142ba08d 100644
--- a/drivers/scsi/esp_scsi.c
+++ b/drivers/scsi/esp_scsi.c
@@ -2419,7 +2419,17 @@ EXPORT_SYMBOL(scsi_esp_register);
 
 void scsi_esp_unregister(struct esp *esp)
 {
+	struct esp_cmd_entry *ent, *tmp;
+	unsigned long flags;
+
 	scsi_remove_host(esp->host);
+
+	spin_lock_irqsave(&esp->host->host_lock, flags);
+	list_for_each_entry_safe(ent, tmp, &esp->esp_cmd_pool, list) {
+		list_del(&ent->list);
+		kfree(ent);
+	}
+	spin_unlock_irqrestore(&esp->host->host_lock, flags);
 }
 EXPORT_SYMBOL(scsi_esp_unregister);
 
-- 
2.34.1

