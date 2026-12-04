Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350575;
	b=A2+/JMxeDsgbZ4eRLEQKJjDpj5FVyXmAxExxvBY3PHxJkzXYnPch5ortcntS4hPycvG7
	 cdg/1HpRdS+JqdBPu+uhr3K9GozsERVt4VoxRUaZJcuYE1TxmOp9hfqK52E93N5y62Nip
	 H/c1U8BDI3Ad5IRcbip0uQShr3Lxeu1FwvA4qQur3U2zdaeiP2E0vLpBlrSq8zD6RN3O2
	 VOg+JZJV5TdmXe3jn/X5Sk9I3PLAHR9EqzeLr3qb4EssOMSB09X+FmKBSGNjahCA5BfGw
	 dRohEQ/32Y0ZObu+Nz3kdS3Sue8O8zdCLtKqB3zJkYBjGQFaXJCsravYzyG+AgYz7QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350575;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=YIATkL3ShxUUxPxmLjaR6c2kkzpuVuSVrkNRgmGQjbg=;
	b=xJO7Y9A14GTqnMg4iEV+x2kvVtDCJJ6LbNCnYnL/X8ZRsF31gs3pQTaIhacSDVhsgXoF
	 GISdkK6MoYPsjHzIKU9F6G6BnKmr2qwBowE5y9DZCVx3jsijF06O3wRLPcT6TIsvTniwo
	 Clq322cOlk6rXVoKD3dRz25h+YbRmKGxYjhnLJvkmCiEHMizu1JnAo+QvhqMqtiwDMpxh
	 1U5VBOQVsYDKzgQs2YeRBNICOud7TdYiAex0u9FY7+GaTz2gNiLMBAIqBA9uc4tELyCfA
	 4xvA71GcDcA4lfXre8HMT/mcIYoi4dyrE0OCNr0NH6SRorsCdsMpg8rDoAWFsCPFaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E8AC606A32C;
	Fri,  4 Dec 2026 02:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8AC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=YIATkL3ShxUUxPxmLjaR6c2kkzpuVuSVrk
	NRgmGQjbg=; b=qFKcM0ERtS2nhRzF3YENHSW33HVoXiHkI+zVhEcz73ruoUH+IF
	QXKqKeQWLXeh7kvQGAtJgyvc5JtLOSjpZMnutfLZpDa0GX3Bf+C9PyHOQV8co1b0
	U46iSnSeY8W59bp10DrKFm9DS3DWwIpCoFJ14C7RGT0Alznh6lDneXD2E=
Received: from q.localdomain (unknown [113.200.174.40])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDmCwJWIhJrLN+IAg--.23001S2;
	Fri, 04 Dec 2026 10:15:58 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Bart Van Assche <bvanassche@acm.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH v2] scsi: core: Free the tag set after unregistering shost_dev
Date: Fri,  4 Dec 2026 10:15:49 +0800
Message-Id: <20261204021549.30623-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <9388782a-ac9b-48ab-ae76-095e4cb888cc@acm.org>
References: <20261202120443.15341-1-23159100078@stu.xidian.edu.cn> <b47251c7-dcc1-41c4-81b0-db03f5e2fcc1@acm.org> <20261203024144.22289-1-23159100078@stu.xidian.edu.cn> <9388782a-ac9b-48ab-ae76-095e4cb888cc@acm.org>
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
X-CM-TRANSID:BrQMCkDmCwJWIhJrLN+IAg--.23001S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXw1xGry5Ww1kZr18XFykuFg_yoW5GrWUpF
	s3Wa4SkrWDJr47KwsxJFW7JFyF9an5JrWFga4xGw13Zrn5JrWFy34q9a4jqFy5tFW09F4U
	XF4DK3W7uayDArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Cb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j8eOJUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQURCWsRhdpJfAAAsM

scsi_remove_host() can free the tag set while host_busy is still
readable through sysfs. show_host_busy() walks the tag set and can
access the tag pointer array concurrently with its release.

Drop the host's tag-set reference after unregistering the host
devices. Unregistering shost_dev removes host_busy and waits for
active callbacks, so the tag set remains valid throughout each read.
Keep the completion wait in scsi_remove_host() so that low-level
drivers can release resources used by .exit_cmd_priv() after it returns.

Fixes: 8fe4ce5836e9 ("scsi: core: Fix a use-after-free")
Cc: stable@vger.kernel.org
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
Changes in v2:
- Move tag-set teardown after host device removal, as proposed by Bart.
- Keep host_busy unchanged.

 drivers/scsi/hosts.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/hosts.c b/drivers/scsi/hosts.c
index e8361ba655..20e92fb1b1 100644
--- a/drivers/scsi/hosts.c
+++ b/drivers/scsi/hosts.c
@@ -184,15 +184,6 @@ void scsi_remove_host(struct Scsi_Host *shost)
 	scsi_proc_host_rm(shost);
 	scsi_proc_hostdir_rm(shost->hostt);
 
-	/*
-	 * New SCSI devices cannot be attached anymore because of the SCSI host
-	 * state so drop the tag set refcnt. Wait until the tag set refcnt drops
-	 * to zero because .exit_cmd_priv implementations may need the host
-	 * pointer.
-	 */
-	kref_put(&shost->tagset_refcnt, scsi_mq_free_tags);
-	wait_for_completion(&shost->tagset_freed);
-
 	spin_lock_irqsave(&shost->host_lock, flags);
 	if (scsi_host_set_state(shost, SHOST_DEL))
 		BUG_ON(scsi_host_set_state(shost, SHOST_DEL_RECOVERY));
@@ -201,6 +192,14 @@ void scsi_remove_host(struct Scsi_Host *shost)
 	transport_unregister_device(&shost->shost_gendev);
 	device_unregister(&shost->shost_dev);
 	device_del(&shost->shost_gendev);
+
+	/*
+	 * Keep the tag set alive until the host sysfs callbacks have drained.
+	 * Wait for tag set teardown before returning, since .exit_cmd_priv()
+	 * implementations may still need host resources.
+	 */
+	kref_put(&shost->tagset_refcnt, scsi_mq_free_tags);
+	wait_for_completion(&shost->tagset_freed);
 }
 EXPORT_SYMBOL(scsi_remove_host);
 

