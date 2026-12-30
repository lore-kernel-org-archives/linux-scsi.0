Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639464;
	b=y0KxHjGzS+OS14omMZAGeXFB0DPPMZdhAXJrvs2DWaiVWl3Xxvo4XSKHydOIXFxV+La3
	 9kHkp3LpImdJSl0fUqnlYg/h3LcZTfY3NmCaLAOukZiltuu5pd/s5YWnuD9TULdfZ7zPh
	 pjIFE3wvTgOgffU0lvhbCEjMUoJJHJkRAVLi1jOBbWBFK4cU2I1YDv7oR+3Bo1xLdq7Yn
	 nA1JHOZdMP6W3pzXsE+qXaiNDVFv22FWlubpZfrM52ud3FEOnWFFH2tMvBfEFDfZEJWlm
	 YfGH6egMnhpPI+jP8bIqc4tuj4bezQ4sQIE2kp9yfvr15OtC/GbUkqOpcR3k3mc5rVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639464;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dvexH/7PMa3DA0ROrJJO4QlWx/PbXyYvV6wIgjhcLbI=;
	b=YHznt/ewr6tRC3Gje3DG9DbS+F65OCcRMMeHjcYcYF0nyIlliALWoy+LJ847xYHECKeQ
	 BCKyra42jdaRIQoIXWCVIUvDjG8MS/MDRJr3NocEuQ/TrrhQQc+NQ5UxczmU8Ddo3CZTv
	 Bh7/pEWrkzkm8JA1qGblz7VL6BmUy9LnRir02y7vVSZcc3371DJXJ6IikoN98i/Xo/0zU
	 gbngKk9zgiWBF8iXC78JfYRHdlU69V42YTq1eXLI6Z+qNHs0eDsOV4SPFAHAX7hWzp7Fu
	 C7yoOyGEdUUxO6wE7++8mi8kuhKEgDbIOhshjKIhugChhlT899meq3vq1iyvvxt6s7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NLtEqw4e;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB90606A690;
	Wed, 30 Dec 2026 14:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB90606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NLtEqw4e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=dv
	exH/7PMa3DA0ROrJJO4QlWx/PbXyYvV6wIgjhcLbI=; b=NLtEqw4eMQxdjr3K8p
	pWIQcOo3G7YzpkSiaclahdPMSzdjfQQfes/tUBc9F0xLxhNgSON8EH/CX3Fd3+iU
	iUtkL3wroBiq1yTtbTx7KGp8K9pUM/ix/lTwDk0JHyFthtGuZRAQRGNifJn8mlwv
	HwWuHNCId31QZo+LEDmamKxJ8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBHSpREDzVrSf0yOw--.41417S2;
	Wed, 30 Dec 2026 22:03:49 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: loberman@redhat.com,
	jmeneghi@redhat.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: st: validate EOM sense residual against transfer blocks
Date: Wed, 30 Dec 2026 22:03:48 +0800
Message-ID: <20261230140348.2653192-1-junlin_0118@163.com>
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
X-CM-TRANSID:QCgvCgBHSpREDzVrSf0yOw--.41417S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw1UAw1fXw13Xr1fWw4Uurg_yoW8Zw1kp3
	9xK3yYya98Ka4vyF17Ga13XFyay3s8tFy2gr15Wa45Za4DJry3uw1kKay2qa43GrZ7try2
	gFsrWF9Y9F4qkaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jNUUbUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9wX8kGs1D0UUsgAA3s

In st_write(), when WRITE(6) returns SENSE_EOM with remainder_valid
set, cmdstatp->uremainder64 is cast to int without checking it against
blks.

In variable-block mode (STp->block_size == 0), blks == transfer ==
do_count. A buggy or malicious target returning uremainder64 > do_count
makes undone exceed do_count and enter the fixed-block EOT retry branch.
That branch passes negative (transfer - undone) to move_buffer_data()
(out-of-bounds memmove()) and then divides by STp->block_size == 0
(kernel panic). Narrowing uremainder64 to int or multiplying by
STp->block_size without an upper bound can also overflow byte counts.

Require cmdstatp->uremainder64 <= blks before entering SENSE_EOM
residual handling. Fall back to -EIO on invalid residuals. Because blks
equals do_count in variable-block mode and transfer / block_size in
fixed-block mode, this blocks both the negative offset and division by
zero.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/scsi/st.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
index e9d41e3cc2dd..018ef7b43e19 100644
--- a/drivers/scsi/st.c
+++ b/drivers/scsi/st.c
@@ -1825,7 +1825,10 @@ st_write(struct file *filp, const char __user *buf, size_t count, loff_t * ppos)
 			struct st_cmdstatus *cmdstatp = &STp->buffer->cmdstat;
 
 			DEBC_printk(STp, "Error on write:\n");
-			if (cmdstatp->have_sense && (cmdstatp->flags & SENSE_EOM)) {
+			if (cmdstatp->have_sense &&
+			    (cmdstatp->flags & SENSE_EOM) &&
+			    (!cmdstatp->remainder_valid ||
+			     cmdstatp->uremainder64 <= blks)) {
 				scode = cmdstatp->sense_hdr.sense_key;
 				if (cmdstatp->remainder_valid)
 					undone = (int)cmdstatp->uremainder64;
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

