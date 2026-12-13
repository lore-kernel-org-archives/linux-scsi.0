Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181478;
	b=LOjT3escEPo8Yfq7GAl602T2CdZIQ4mtQFvj67Q2dOyJY4ZDyEqT6cPmQAv6lnCblPNa
	 ZGhDJA5VmCx5q/MtcqGRbkq0kec7NWX+Yxr0Eo9F5G90KHJHRMwoYvBtDZpabB4JTN8Bt
	 2tsI8MzZsZTu6QYS/8ASlO8++QM9gzpKo54P5aOjOWmYlrCKPdBCcS83w54II2Kroth7e
	 W2378+yJ4SiRl6ELuWcule4X3sS3R8rer6gz7hFVxEWTMaR9KOSZxnhqevehq+A+moci1
	 WNbKU7jAh1aNrQ3HwBNOskbEiaZxsMPZWbipmjwJMJ8UPlpvF9iHpLkCu7BvTT2Gjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181478;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WNwZjs1Ha09YELKpQdcDnT1hMF3Ol3SwTcKdJ4BdJkc=;
	b=fu3Uebzi+G6KKNYLt4Y+KmtceotDTMJWgtbQiDKjiMfN3t06jeeO6IH018AOGHdRbhBx
	 7omB/4ACfqaAAtIhYnlF6rKFXRtC0W1NMTrhseYOmHCx3C2ptQBXVC3yBfd4VCMGlL9ei
	 tH3x/M1ayzi+Y0fGkOr8cR9lniQ+9vshgUNqV6AdDzwRY/xAA9IwThcXYvS0VwlSueYUP
	 BJuG9qGl6o9KLDEs2h4GEa0E83FgdB5FooWav/n8m6sOddBKg2RBMA8iMSc4jqvGNWFG6
	 L6ugK8CVqAya7dX2NXpD5sz2HWIQnYusFQmxqzgbvTI6Qig4JDgwT9k4kPCfv/x3b5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PkeVqCJ2;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6233606A327;
	Sun, 13 Dec 2026 17:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6233606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PkeVqCJ2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=WN
	wZjs1Ha09YELKpQdcDnT1hMF3Ol3SwTcKdJ4BdJkc=; b=PkeVqCJ25ucaKaokhE
	C4nYozJ0OCiebWAKUgvT3/mFqsY2CraKloMkxp3MLCXYAOxj8UxdHe2shIkt4az1
	vDn1m87LWsS7VDS7U6miRye2MHi8GpMDpwqBsDTrj383hVXQ/xvytM+OkhlOo5c6
	QCFLGq5OG2DgcVkArqeQjHAJg=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD394sb0B5rL6NKPg--.36783S2;
	Mon, 14 Dec 2026 01:04:27 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] target/iscsi: reject transfers that overflow list offsets
Date: Sun, 13 Dec 2026 17:04:26 +0000
Message-Id: <20261213170426.632154-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD394sb0B5rL6NKPg--.36783S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF4fKw1fXw4rAr4fCr45KFg_yoW5KFWfpF
	4jv345tr4UXrWUKFnrJa1qva4YvayfurW5tFyfGw18uw1Ut3yqganrKw1agFyjyrsYg3Wa
	qr4q9a4avF4jvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UE38nUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxucqmse0BsBqQAA30

When either DataSequenceInOrder or DataPDUInOrder is negotiated as No, the
LIO target builds sequence or PDU lists using u32 byte offsets. A valid
READ(16) near the 4 GiB byte limit can wrap offset + mdsl in the list-count
loop. The loop then fails to reach the transfer length and keeps the
command-processing thread busy indefinitely.

Reject a transfer before list counting or allocation when its length leaves
no room for one negotiated data segment in the u32 offset space. The existing
caller turns the error into an iSCSI resource Reject.

Fixes: b094a4bd840e ("iscsi-target: Change iscsi_target_seq_pdu_list.c to honor MaxXmitDataSegmentLength")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: exact-HEAD baseline and patched x86-64 builds and QEMU/KVM
        TCP/iSCSI runs on 09a36f3815fa. With CONFIG_SMP=y and CONFIG_KASAN=y,
        two separate sessions each sent the READ and received no response for
        three seconds. QEMU used 4.01 CPU seconds in a two-second sample, with
        both vCPU threads busy. The final patched module returned an iSCSI
        resource Reject to each session in 0.001s; QEMU used 0.03 CPU seconds
        over the following two seconds. The target required a 5 GiB LUN and
        DataSequenceInOrder=No; both ordering keys default to Yes. The test
        target had authentication disabled. No KASAN memory error,
        corruption, or code execution was observed. `git apply --check` and
        strict checkpatch passed with zero findings.
Reproduction material: https://gist.github.com/shaos26/d302acdb99a9656d5bf3219a7fd0044b

 drivers/target/iscsi/iscsi_target_seq_pdu_list.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_seq_pdu_list.c b/drivers/target/iscsi/iscsi_target_seq_pdu_list.c
index dcae93e5c5ac7..c866893548362 100644
--- a/drivers/target/iscsi/iscsi_target_seq_pdu_list.c
+++ b/drivers/target/iscsi/iscsi_target_seq_pdu_list.c
@@ -9,8 +9,9 @@
  *
  ******************************************************************************/
 
-#include <linux/slab.h>
+#include <linux/limits.h>
 #include <linux/random.h>
+#include <linux/slab.h>
 
 #include <target/iscsi/iscsi_target_core.h>
 #include "iscsi_target_util.h"
@@ -202,7 +203,8 @@ static void iscsit_determine_counts_for_list(
 	struct iscsit_cmd *cmd,
 	struct iscsi_build_list *bl,
 	u32 *seq_count,
-	u32 *pdu_count)
+	u32 *pdu_count,
+	bool *length_overflow)
 {
 	int check_immediate = 0;
 	u32 burstlength = 0, offset = 0;
@@ -215,6 +217,10 @@ static void iscsit_determine_counts_for_list(
 	else
 		mdsl = cmd->conn->conn_ops->MaxRecvDataSegmentLength;
 
+	*length_overflow = cmd->se_cmd.data_length > U32_MAX - mdsl;
+	if (*length_overflow)
+		return;
+
 	if ((bl->type == PDULIST_IMMEDIATE) ||
 	    (bl->type == PDULIST_IMMEDIATE_AND_UNSOLICITED))
 		check_immediate = 1;
@@ -495,6 +501,7 @@ int iscsit_build_pdu_and_seq_lists(
 
 	struct iscsit_session *sess = conn->sess;
 	struct iscsi_node_attrib *na;
+	bool length_overflow;
 
 	/*
 	 * Do nothing if no OOO shenanigans
@@ -532,7 +539,10 @@ int iscsit_build_pdu_and_seq_lists(
 			bl.type = PDULIST_IMMEDIATE_AND_UNSOLICITED;
 	}
 
-	iscsit_determine_counts_for_list(cmd, &bl, &seq_count, &pdu_count);
+	iscsit_determine_counts_for_list(cmd, &bl, &seq_count, &pdu_count,
+					 &length_overflow);
+	if (length_overflow)
+		return -E2BIG;
 
 	if (!conn->sess->sess_ops->DataSequenceInOrder) {
 		seq = kzalloc_objs(struct iscsi_seq, seq_count, GFP_ATOMIC);

