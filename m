Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709531;
	b=FVMbFxM0K92Cp2eOyN2Iq6qm5dJ62W9C5k1/xGe6DQ1RLTOX/VGJ6HHOfFGFrrT1Ao/G
	 7CIJJmx5xvzK96rZ05n+PhxB1MXwtYgZzvBvFWcVg5QUsXboAJ8Ojoz9h8v481pta+3Nm
	 xqIie7Hsh4XwZyLNjpiumM0fxVDgcWvfLX58X2QXzE1R7vfXj6KXA9/snqX/3aAkS5BHA
	 ToMZKeB9PGtO3cIq5fRlMvn9D6lWZPyunIfAwpTxyOAStpr39CSA+kZcMwXW/NRhic/u9
	 Jl3NZhvKJfXJ0UCTF014HB3zETfX402vVVbnIgi/A9oG/IRo2FtNKD7MLhWe8yVaGNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709531;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JeqErl/Hqs4W0XsfT5T4y+6DGdSEUAy8yfN9pDAdDvw=;
	b=0yGrhPm73w7lNRKaX90Eh3xbekhNPSWuTDB/S48S6TdiPct4rspg2LlaaSQTbdFho/XS
	 YFDpCsxCeAcnk4uFYQdzDE57WoYMTAIrsVv/n59lhY59bOJTI0tBLRgASMUTHcykXIpV5
	 Z2ECzjMUFdQOcG4TwEhz2ly96e1TXL1cgd4bJFqxjg2e1h504vXJD4wH5XpV3J3ib39SG
	 H67wLCf0xYKfkk9+Vnc/T21mmmm7pv05Qcrtl+0772PA3Kajnm4E6oXxxLT0TqmJBEKW3
	 doQLK3bpUdn3FtGVYddPVgPilZzu6HXiS6bcTDoaM+UqtuWVvZzs8Blcqvcw3qWOVJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MGRimma7;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF967606A31F;
	Thu, 31 Dec 2026 09:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF967606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MGRimma7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Je
	qErl/Hqs4W0XsfT5T4y+6DGdSEUAy8yfN9pDAdDvw=; b=MGRimma7DMgrWM141m
	3yeVyZV7FTqCyAFVdvcII6tPysK7ukTsfEEWyFQo8pb/Dmq7Lqso20MJ3cOWp/Vq
	owqZsJU3Vf9bqUR5IAuMu3ZRVOun8galvehAtDEZ7+NCFi8eCSPiunzIPb2LqVFF
	EN96pPpkNe4gaHRbVk6THMqOw=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3X6f2IDZrb_7YOw--.62165S2;
	Thu, 31 Dec 2026 17:31:36 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: loberman@redhat.com,
	jmeneghi@redhat.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] scsi: st: validate EOM sense residual against transfer blocks
Date: Thu, 31 Dec 2026 17:31:34 +0800
Message-ID: <20261231093134.2932018-1-junlin_0118@163.com>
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
X-CM-TRANSID:QCgvCgD3X6f2IDZrb_7YOw--.62165S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFy3Zw1rWrW8AFy3Zr1UKFg_yoWrJw1rpr
	ZrCw4Yyas5KFyktFnrGa17X343K3yqyFy2gF1rWw13AFs8Jr13ua40ga1jya4DKrZ3tryq
	grnrWryruFnFkaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jMg4hUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2xmuQms2IPk3EAAA3N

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
path. Also restore count with count += do_count instead of subtracting
do_count a second time in the ST_EOM_ERROR branch, matching the non-EOM
error path. Subtracting twice underflows size_t count on single-chunk
writes and overwrites -EIO with positive (total - count) on multi-chunk
writes.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real tape hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
v2 -> v3:
- Restore count with count += do_count instead of subtracting do_count
  a second time in the ST_EOM_ERROR branch, matching the non-EOM error
  path (reported by Sashiko AI review).

v1 -> v2:
- Move the uremainder64 > blks check inside the SENSE_EOM block and route
  out-of-range residuals to the ST_EOM_ERROR / -EIO path instead of
  skipping SENSE_EOM handling (reported by Sashiko AI review).

v2: https://lore.kernel.org/r/20261231091004.2926086-1-junlin_0118@163.com
v1: https://lore.kernel.org/r/20261230140348.2653192-1-junlin_0118@163.com
 drivers/scsi/st.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
index e9d41e3cc2dd..441230b1c2ef 100644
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
@@ -1875,7 +1878,7 @@ st_write(struct file *filp, const char __user *buf, size_t count, loff_t * ppos)
 					else {
 						/* Either error within data buffered by driver or
 						   failed retry */
-						count -= do_count;
+						count += do_count;
 						blks = do_count = 0;
 						STps->eof = ST_EOM_ERROR;
 						STps->drv_block = (-1); /* Too cautious? */

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

