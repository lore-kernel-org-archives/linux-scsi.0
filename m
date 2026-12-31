Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708228;
	b=fgVOtJm+ja80t5ZCs+D6KDP6AlWxaW+1FURPrUqvWe2nkzfNLnNVoHR93oAr6bxzF4Zb
	 wJA+pcLbqzwYjpbUj+DSvZae16HEtKyQx8j6RjmxN4LahVMCKkQ7Mdf6vLYMcUXqXc7eM
	 NisxFf6lrJ6Tt+obMl3UKvSPmAe1UKofjxUp8OjoRZkXt7kx2GKjkNTDmBzShR6Illw1J
	 VVZyLga+fUt0EsE3TdsPGmlLargAUGIEUqSI9K06sZt3XfGysmTqUjr5UEeJjADom4aZI
	 OJK0B+GTh3PHXFlMZyes5CLM8hNu0K8I+Ve0jNhZWv4ayL0fGeu32UbVokBBc2Ufi9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708228;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3kJ8GoPlxSGr8iU1WVPjhIuc4TFWkScH/Aflv3VtgtE=;
	b=NdT1w/F12OCWYEBgMWzcBnxOV5DpTpj2l9vig31gLY/F8YxNUcMtRdNMePRCeaRZ3sso
	 WKsokQBgxSHsvbbwTXwxtBAtomTp1Vn8t9EeORt27cD06Gy+KgQjz25j0RmjaVg7TcDi8
	 68Km3F4/kCzAS9lyAZxUuvSKoxk5pvPKrOxPJcNKHaxA+3QwpEob0BXnxEBWh00srd2ts
	 DaShlLZc476xyscpXPDlDJh3n4TBmZAiOxOEAaufSSTpHgWWil5YvLKIjQZMI3KngEOFy
	 +7LPZKubxMQ8A/0IWV5v+0jrpLB0meICb8sOGqLkzQN45cObrEXXfDKa0sDrZqnl/7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eySuAkEK;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE5E606A31F;
	Thu, 31 Dec 2026 09:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eySuAkEK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3k
	J8GoPlxSGr8iU1WVPjhIuc4TFWkScH/Aflv3VtgtE=; b=eySuAkEKMyf1q8zAsE
	yhuMDhu1JcYtJGJ8QROI1ZWhMScr4Yp99UmgiVMIam3nfhev+i3IpIW498gmlZQe
	D2MmuLSow7iG0j7nHHru0YLO0vAekxdohFAfICIPvakmVCgM6gPo67DrCvZ4D20y
	HCt0k4NI1ryz5rK1JmPAAASlg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBnbpftGzZr4y6FRg--.24527S2;
	Thu, 31 Dec 2026 17:10:05 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: loberman@redhat.com,
	jmeneghi@redhat.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Junlin Li <junlin_0118@163.com>
Subject: [PATCH v2] scsi: st: validate EOM sense residual against transfer blocks
Date: Thu, 31 Dec 2026 17:10:04 +0800
Message-ID: <20261231091004.2926086-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wBnbpftGzZr4y6FRg--.24527S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFy3Zw1rWrWUWrW3GrWrGrg_yoW5Aw13pr
	ZxCayYya95KFyvvF17Ka17X3sxJrZ8try7WF48W345AFs8Jr13Wr9Ygay3ta4UKrZ3t3yq
	grnrWry09F9F9aUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2D7DUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9w9q-Ws2G+8cZwAA39

In st_write(), when WRITE(6) returns SENSE_EOM with remainder_valid
set, cmdstatp->uremainder64 is cast to int and multiplied by
STp->block_size without checking it against blks.

In variable-block mode (STp->block_size == 0), blks == transfer ==
do_count. A buggy or malicious target returning uremainder64 > blks
makes undone exceed do_count and enter the fixed-block EOT retry
branch. That branch passes negative (transfer - undone) to
move_buffer_data() (OOB memmove()) and divides by STp->block_size == 0.
In fixed-block mode, large residuals can overflow int or byte counts.

Check uremainder64 > blks inside the SENSE_EOM block and route
out-of-range residuals straight to the ST_EOM_ERROR / -EIO lost-data
path. Keeping the check inside SENSE_EOM avoids skipping ST_EOM_ERROR
latching and dropping deferred EOM errors on multi-chunk writes.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
v1 -> v2:
- Move the uremainder64 > blks check inside the SENSE_EOM block and route
  out-of-range residuals to the ST_EOM_ERROR / -EIO path instead of
  skipping SENSE_EOM handling, fixing the deferred EOM error loss flagged
  by Sashiko AI review.
- v1: https://lore.kernel.org/r/20261230140348.2653192-1-junlin_0118@163.com

 drivers/scsi/st.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
index e9d41e3cc2dd..1d594cd7e39c 100644
--- a/drivers/scsi/st.c
+++ b/drivers/scsi/st.c
@@ -1827,16 +1827,19 @@ st_write(struct file *filp, const char __user *buf, size_t count, loff_t * ppos)
 			DEBC_printk(STp, "Error on write:\n");
 			if (cmdstatp->have_sense && (cmdstatp->flags & SENSE_EOM)) {
 				scode = cmdstatp->sense_hdr.sense_key;
-				if (cmdstatp->remainder_valid)
+				if (cmdstatp->remainder_valid &&
+				    cmdstatp->uremainder64 > blks)
+					undone = -1;
+				else if (cmdstatp->remainder_valid)
 					undone = (int)cmdstatp->uremainder64;
 				else if (STp->block_size == 0 &&
 					 scode == VOLUME_OVERFLOW)
 					undone = transfer;
 				else
 					undone = 0;
-				if (STp->block_size != 0)
+				if (undone >= 0 && STp->block_size != 0)
 					undone *= STp->block_size;
-				if (undone <= do_count) {
+				if (undone >= 0 && undone <= do_count) {
 					/* Only data from this write is not written */
 					count += undone;
 					b_point -= undone;
@@ -1857,7 +1860,7 @@ st_write(struct file *filp, const char __user *buf, size_t count, loff_t * ppos)
 				} else {
 					/* EOT within data buffered earlier (possible only
 					   in fixed block mode without direct i/o) */
-					if (!retry_eot && !cmdstatp->deferred &&
+					if (undone >= 0 && !retry_eot && !cmdstatp->deferred &&
 					    (scode == NO_SENSE || scode == RECOVERED_ERROR)) {
 						move_buffer_data(STp->buffer, transfer - undone);
 						retry_eot = 1;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

