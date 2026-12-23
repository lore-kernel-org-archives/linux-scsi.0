Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003066;
	b=gIuuT7vDAtOA46J/kyp6j9nBIXci+CR/4ktsqn0vrLL7QiFQddf21X3uGq+eb95xQjBA
	 4pz20YWrvvdeDpi4bDMDlEJSd2CuaS4Nff1orhOKrlMrB2gWBGXCR0YY5rgICmlcGJCo6
	 dZsL/iIaRcpKWlFT8MHwihnEYHEWQTWnxY1ZNRL7w0VnD7rjtRQ7h76VbTshb+c74AWqp
	 wn4eDQs+mG+UELUXvbIxdtcZ0M0KtrcEgQRX50pJwY1DbFWnAAJ4ojnWWkU2d/LK6gWr0
	 yBN0omittBOdnQYxcJtk8EJrMgGC+SmmKTnEr9LKIZ76dLCMWZGvlWFZlnNQ7sGigMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003066;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Pn0pP8srNZvZu2NKr+r2xvMtiSGY+InDuTv2ZbNwANI=;
	b=sSrdL+1IaAw7sdO3JlTyvStUKE8qYZlo6AVL3YPjsAWPznBcckCzCNxsN+z/Y5Y5fH3M
	 P+JA/VXk66F3eLk5gdFNrEtZ0pq9BPTY2JxY9b1SoicD99kq2ud6VDcYI1LvU5bKj0Vln
	 DPDe17a8ea486Gx3551FpME8ewn02IsoEPFEbG3W4ItcCALqlNBY97nxvNuIFTUzuc9XO
	 nz38iuyoXGyM3p0CT0xxZ1N80FCEfQIdW+JGML/A4yZmi0lFqMd/3B7ploHTH0SMEXArP
	 8zcjM1t7p9qv6/giNdezi6PpuQysEC24GvjS0zSXY97tETtRuTkU/Bx64xgeMY2D1GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CYog8RD5;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72126606A333;
	Wed, 23 Dec 2026 05:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72126606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CYog8RD5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Pn
	0pP8srNZvZu2NKr+r2xvMtiSGY+InDuTv2ZbNwANI=; b=CYog8RD5issAbopmZR
	uoSyqYR1wbpHduCRMYqv99U8luzLwYdEz/BpByPZ53+FC8YjRe0TrMKuXXL5SCQm
	JfNBLTVu3HOtPNS/I/mqC/N0o1kRTGTSbUzcS85nboDKTs6xOMSuaPswKff7SGBD
	at3/djaTe2GOOtMMYuNij8T+s=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDnhyZwWStr+hHEQg--.31717S2;
	Wed, 23 Dec 2026 13:17:36 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: bostroesser@gmail.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: tcmu: reject malformed completion ring entries
Date: Wed, 23 Dec 2026 05:17:36 +0000
Message-Id: <20261223051736.632431-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wDnhyZwWStr+hHEQg--.31717S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw4xKrW8XFy3Aw4fXry8Grg_yoWruw47pa
	yrC348tr4Fqr18Ja92qF4rXF1rZrs3Wr1DK3yaga4rA3Waqw1jgFykKry7trWDAF9a9F43
	GayjqFs8GrnrXFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0tC7UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RAYJmsrWXBXsgAA3T

The TCMU userspace handler controls cmd_tail and completion-entry lengths in
a shared mapping. A zero-length PAD leaves cmdr_last_cleaned unchanged while
it differs from cmd_tail, so tcmu_handle_completions() loops indefinitely in
the UIO irqcontrol path with cmdr_lock held.

Validate the tail and each entry's progress, alignment, ring bounds, pending
bytes, and type-specific minimum size before consuming it. Mark the device
broken and stop processing malformed ring contents.

Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: On the baseline, an empty-ring control write returned, while the
        zero-length PAD irqcontrol write did not return before the 12-second
        QEMU timeout. The patched kernel logged the malformed ring, returned
        from irqcontrol, and powered down. Baseline and fixed x86-64 builds
        passed; strict checkpatch.pl passed.
Patch: https://gist.github.com/shaos26/a61f3ae0f5ff4a6e82c5015b176b6653

 drivers/target/target_core_user.c | 50 +++++++++++++++++++++++++++++--------
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 481b16f3e61eb..3c3c62351ecd0 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1444,6 +1444,7 @@ static bool tcmu_handle_completions(struct tcmu_dev *udev)
 	struct tcmu_mailbox *mb;
 	struct tcmu_cmd *cmd;
 	bool free_space = false;
+	u32 cmd_tail;
 
 	if (test_bit(TCMU_DEV_BIT_BROKEN, &udev->flags)) {
 		pr_err("ring broken, not handling completions\n");
@@ -1452,31 +1453,55 @@ static bool tcmu_handle_completions(struct tcmu_dev *udev)
 
 	mb = udev->mb_addr;
 	tcmu_flush_dcache_range(mb, sizeof(*mb));
+	cmd_tail = READ_ONCE(mb->cmd_tail);
+	if (cmd_tail >= udev->cmdr_size ||
+	    !IS_ALIGNED(cmd_tail, TCMU_OP_ALIGN_SIZE))
+		goto broken;
 
-	while (udev->cmdr_last_cleaned != READ_ONCE(mb->cmd_tail)) {
+	while (udev->cmdr_last_cleaned != cmd_tail) {
 
 		struct tcmu_cmd_entry *entry = udev->cmdr + udev->cmdr_last_cleaned;
+		size_t ring_left = head_to_end(udev->cmdr_last_cleaned,
+					       udev->cmdr_size);
+		size_t pending = spc_used(cmd_tail, udev->cmdr_last_cleaned,
+					  udev->cmdr_size);
+		u32 len_op, entry_len;
+		enum tcmu_opcode op;
 		bool keep_buf;
 
 		/*
 		 * Flush max. up to end of cmd ring since current entry might
 		 * be a padding that is shorter than sizeof(*entry)
 		 */
-		size_t ring_left = head_to_end(udev->cmdr_last_cleaned,
-					       udev->cmdr_size);
 		tcmu_flush_dcache_range(entry, ring_left < sizeof(*entry) ?
 					ring_left : sizeof(*entry));
+		len_op = READ_ONCE(entry->hdr.len_op);
+		entry_len = tcmu_hdr_get_len(len_op);
+		op = tcmu_hdr_get_op(len_op);
+
+		if (!entry_len || !IS_ALIGNED(entry_len, TCMU_OP_ALIGN_SIZE) ||
+		    entry_len > ring_left || entry_len > pending)
+			goto broken;
 
 		free_space = true;
 
-		if (tcmu_hdr_get_op(entry->hdr.len_op) == TCMU_OP_PAD ||
-		    tcmu_hdr_get_op(entry->hdr.len_op) == TCMU_OP_TMR) {
-			UPDATE_HEAD(udev->cmdr_last_cleaned,
-				    tcmu_hdr_get_len(entry->hdr.len_op),
+		if (op == TCMU_OP_PAD) {
+			if (entry_len != ring_left)
+				goto broken;
+			UPDATE_HEAD(udev->cmdr_last_cleaned, entry_len,
 				    udev->cmdr_size);
 			continue;
 		}
-		WARN_ON(tcmu_hdr_get_op(entry->hdr.len_op) != TCMU_OP_CMD);
+
+		if (op == TCMU_OP_TMR) {
+			if (entry_len < sizeof(struct tcmu_tmr_entry))
+				goto broken;
+			UPDATE_HEAD(udev->cmdr_last_cleaned, entry_len,
+				    udev->cmdr_size);
+			continue;
+		}
+		if (op != TCMU_OP_CMD || entry_len < sizeof(*entry))
+			goto broken;
 
 		keep_buf = !!(entry->hdr.uflags & TCMU_UFLAG_KEEP_BUF);
 		if (keep_buf)
@@ -1493,9 +1518,7 @@ static bool tcmu_handle_completions(struct tcmu_dev *udev)
 		if (!tcmu_handle_completion(cmd, entry, keep_buf))
 			break;
 
-		UPDATE_HEAD(udev->cmdr_last_cleaned,
-			    tcmu_hdr_get_len(entry->hdr.len_op),
-			    udev->cmdr_size);
+		UPDATE_HEAD(udev->cmdr_last_cleaned, entry_len, udev->cmdr_size);
 	}
 	if (free_space)
 		free_space = tcmu_run_tmr_queue(udev);
@@ -1512,6 +1535,11 @@ static bool tcmu_handle_completions(struct tcmu_dev *udev)
 		tcmu_set_next_deadline(&udev->inflight_queue, &udev->cmd_timer);
 
 	return free_space;
+
+broken:
+	pr_err("malformed completion ring on %s\n", udev->name);
+	set_bit(TCMU_DEV_BIT_BROKEN, &udev->flags);
+	return false;
 }
 
 static void tcmu_check_expired_ring_cmd(struct tcmu_cmd *cmd)

