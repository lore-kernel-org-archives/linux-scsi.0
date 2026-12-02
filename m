Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230192;
	b=pz5OZUoDeqpQ5UvCSFEqfO4FYQgsu2l+1vM9OKV0e4nV/S7oZ2ijhu0wThj9A4LDvyDW
	 WN2Xz4hBnHvMa7/ffAtQzbdEhMtBuVRnKBG2ouIqd0+apOSpHLYkccMi1r5nzYmmON0SQ
	 d4Dna//Yjjm67OY81OjTKYKBeqqToRDjQV6bNtR7sIUQ4TNU1EFKDlNKGQU2S4iwNZPu7
	 tT1Vjlx8WdT3NQX5IFKxChlloIL6TewiYG++MSdJASHm0Cwdofd6Kt5Yw29PvpJvkHgrW
	 XgFpByS7UYb2tzN5rEqRXPnE95e1t8GgKiO0bkLzM9vH76JPphjZpHgF/LL0nUSmT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0dvoTxrQY249Sxo7jklVHTmGpByakREWWwYYoxGM1yM=;
	b=pIqLsqRPtGkvCEzmsTxdTt9p2ES3CCo9tWf2yykpkujDRiEUfLaZNQuIkurYVOMC2aNU
	 zKqpXAXFlNNkAQx19hjj/RZEqkrqptaM9XGWQKvuIPuUfTv0zwLQ7dqeaXkMLaeLwWWQo
	 Fm2TDl17zWMQ2fxfU1gPZtPhL/Ow4JSwQG6Hevqo/D8MliNPoXHmukf5JVQSrsCG8dHec
	 z8hDSjfS5oAy/Zjer6IifWK8WdDAprrWLfSnaTMo51rq4qtHZkpjIBh8tR9ezTS33Vq3U
	 9MMVp3EYjMMrRHN/Kcx+PW2hrHVzw4xOPqQ/ou7uDQulLIl8pBMpqfiVckpKNvqR7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PCWfcybS;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF3F606A32A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 16:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF3F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PCWfcybS
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53644b28706so184020551cf.3
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230191; x=1796834991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0dvoTxrQY249Sxo7jklVHTmGpByakREWWwYYoxGM1yM=;
        b=PCWfcybSBitHJIiqhnn4ulOdVQrJIQzrydryF1liOCT99zztr+VYoSFZ55jjaguCCX
         eAy2wQwA5dRUB14gg/RXU9R0xc0nCEI+slwoB2LakMzCm691RZxIuk1czCM8dPsFKYz9
         Rky/TCSIaf3GqBoVDPW5HF/kaY/SEro5zhdh5MpUhquH2XC7cLu+s8LCaFMuI0yCkaeu
         rPmdPQuNA34HmI+XnnEfzg/jKLRFGVZGDKE1Lr6uHnhBBlyxfXldOpytPUJI3HLeTEEf
         6hAJP5eBb6sLCU1o5JNaUFNOzIvL250w1W98HdFHLSUYD67HXCkIhFt2l3jOOyR/MHIx
         s3Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230191; x=1796834991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0dvoTxrQY249Sxo7jklVHTmGpByakREWWwYYoxGM1yM=;
        b=nqIcgWPFrwsUvwGV/lNeWXy/LUmJVbxoVxCqSlLalKaar83HQ8B5ff4eRe0nNdJ7Vu
         +eOwmdHy/EHml3dfX307EEwAWC48bZq5JYfljmlnlqQoGcREuUxmTMbWpnT7ibqMzu7V
         nTaSUHiR/1SEgWk7bm7gGfaKKaDMDftv19Q5QZ+ljTQjWxDypQJxmgKxQRuFreOxRusp
         N3w7WaydwwtTNmK1PvdhkcFvm151OIQETKtDBgxRAX7RlXMXj/JzTyoxf8CixJcUXuHo
         O4rfDaJOHcSXxUvDV42f5CI6fkb0yXJHayEY4bQHytrBSheoiP7ZS7OiYfHrlKDkHO7z
         ba9w==
X-Forwarded-Encrypted: i=1; AL+hErF8aDtFodhadiq/MQsDbNizBeY9bqcvXtfAfSQSg2a9p30YBQKlPSylQf+uyNzNrvUOuQUCEN8+/p8L@vger.kernel.org
X-Gm-Message-State: APuU4Z9sjdE92z7mgylOJvR4LOvrPoXGTaz4eaMeSWOLmOVV7MVyT6/X
	Byldgl+n6pdpAPXBinGFKAE1hPCr0VDjIBjtbtvE5y/B6cubg1hfzjvBwfzNHjAmt1AV9EATqpr
	6VBV3uM8=
X-Gm-Gg: AZFdTZdE1rhrxGIj4bp4jg1oVWCNu5M8VOLxW6aqR66c6ffHfTn0j5Wslh6N0s7T1H5
	KYfFcux5NJeoZizUQecJytS89a0C7/ZQtbvIF0bqzqjAZsUUQnlXtnlo4oAx8RDhJ0Y/MuaO7Kc
	8h0y26/AI2Quz3ocia90f+vEXOkdgNvS8DU2Yz3KfMUyOAteQgYf/v2dzGgPIg2F60qTEFyNAhP
	ofKJit1QRbDmgdJkBFNLkJtaN3bwittDNLT9xEl8ZlJAvGZOcBp8IfL/70iftbdpoBklfjto0QA
	jTV+Fek9+UJ2mVJsbaSbo5AAs7BoUn5WASATTg3PheLQaZBMX1ykCDRn7IA/vA7ecBB1pR2aYyV
	xkVaY8PPao/Udm2eVWJ5SiMX/CTQA00ufZit8yLGNsWHCENrn+o4a+n5Jryjqk2uHLpTUkB4hoz
	4YMRkrMmdayu6RDfN/2d87hmyYQ63PVcJ7r0AhezP1m8MG1NGDPQTV79qP+PLLSB8wqsAiQBBN+
	a42zCzC/Mwr0bPBBOfBkdnxSS39FXves1jYJBnrLYQ8mcAZvqR3sO/GskOU+B57ZpqO4DMNhU7m
	7d6MsKt2LrVFNL5Pxy8OR/G58QxNqSCJiCbfoS+W9SRCGx9Me2WId8JLyNXAX2jNlzGXaKwm89W
	3
X-Received: by 2002:ac8:5a53:0:b0:55c:cfe6:80c0 with SMTP id d75a77b69052e-55d769e8dffmr829091611cf.26.1796230191490;
        Wed, 02 Dec 2026 08:49:51 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349cdfbasm357074846d6.17.2026.12.02.08.49.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:49:51 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 2/2] scsi: target: iscsi: Fix UAF on an immediate data digest error
Date: Wed,  2 Dec 2026 11:49:50 -0500
Message-ID: <20261202164950.49838-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202164950.49838-1-bugs@stellman-greene.com>
References: <20261202164950.49838-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

At ErrorRecoveryLevel >= 1, iscsit_handle_immediate_data() queues a
Reject on a WRITE whose immediate data fails the DataDigest check, and
iscsit_get_immediate_data() then queues the WRITE as ISTATE_REMOVE, so
the TX thread frees the Reject header in cmd->buf_ptr before sending it:

  ==================================================================
  BUG: KASAN: slab-use-after-free in _copy_from_iter+0x770/0x10d0
  Read of size 48 at addr ffff0000e43f4b00 by task iscsi_ttx/376

  CPU: 0 UID: 0 PID: 376 Comm: iscsi_ttx Not tainted 7.4.0-rc4-gf4585067150b #15 PREEMPT(full)
  Hardware name: linux,dummy-virt (DT)
  Call trace:
   show_stack+0x18/0x24 (C)
   dump_stack_lvl+0x60/0x80
   print_report+0x17c/0x4d8
   kasan_report+0xbc/0x124
   kasan_check_range+0x100/0x1a8
   __asan_memcpy+0x3c/0xa0
   _copy_from_iter+0x770/0x10d0
   tcp_sendmsg_locked+0x16dc/0x33dc
   tcp_sendmsg+0x38/0x60
   inet_sendmsg+0x90/0xdc
   sock_sendmsg+0x144/0x228
   tx_data+0x140/0x1e8
   iscsit_send_tx_data+0xb0/0x198
   iscsit_xmit_pdu+0x62c/0xbb8
   iscsit_response_queue+0xa84/0x1340
   iscsi_target_tx_thread+0x224/0x420
   kthread+0x36c/0x420
   ret_from_fork+0x10/0x20

  Allocated by task 377:
   kasan_save_stack+0x3c/0x70
   kasan_save_track+0x20/0x4c
   kasan_save_alloc_info+0x40/0x60
   __kasan_kmalloc+0xb8/0xbc
   __kmalloc_node_track_caller_noprof+0x1b0/0x458
   kmemdup_noprof+0x34/0x60
   iscsit_add_reject_from_cmd.isra.0+0xc4/0x2e0
   iscsit_get_rx_pdu+0x2410/0x24a0
   iscsi_target_rx_thread+0x110/0x260
   kthread+0x36c/0x420
   ret_from_fork+0x10/0x20

  Freed by task 376:
   kasan_save_stack+0x3c/0x70
   kasan_save_track+0x20/0x4c
   kasan_save_free_info+0x4c/0x80
   __kasan_slab_free+0x78/0xa4
   kfree+0x124/0x410
   iscsit_release_cmd+0xbc/0x2c8
   lio_release_cmd+0x14/0x20
   target_release_cmd_kref+0x2e0/0x87c
   transport_generic_free_cmd+0x200/0x2e0
   iscsit_free_cmd+0x80/0x14c
   iscsit_immediate_queue+0x104/0x8ac
   iscsi_target_tx_thread+0x194/0x420
   kthread+0x36c/0x420
   ret_from_fork+0x10/0x20

  The buggy address belongs to the object at ffff0000e43f4b00
   which belongs to the cache kmalloc-64 of size 64
  The buggy address is located 0 bytes inside of
   freed 64-byte region [ffff0000e43f4b00, ffff0000e43f4b40)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x1243f4
  flags: 0xbfffe0000000000(node=0|zone=2|lastcpupid=0x1ffff)
  page_type: f5(slab)
  raw: 0bfffe0000000000 ffff0000c00028c0 dead000000000122 0000000000000000
  raw: 0000000000000000 0000000000200020 00000000f5000000 0000000000000000
  page dumped because: kasan: bad access detected

  Memory state around the buggy address:
   ffff0000e43f4a00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff0000e43f4a80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
  >ffff0000e43f4b00: fa fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
                     ^
   ffff0000e43f4b80: fa fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
   ffff0000e43f4c00: fa fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
  ==================================================================

Free the failed WRITE in iscsit_get_immediate_data() and send the Reject
from its own command with iscsit_add_reject(), in the TCP and cxgbit
paths. This changes existing behaviour: the RX thread now frees the
WRITE before it reads the next PDU.

Fixes: ba159914086f ("iscsi-target: Fix iscsit_add_reject* usage for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: https://lore.kernel.org/r/20261129155252.2217-2-bugs@stellman-greene.com/
Tested on mainline 7.4-rc5 with 1/2 and this patch in arm64 QEMU with
KASAN: the bad WRITE got a reason-2 Reject with no KASAN, WARNING or
refcount report (the trace above is from 7.4.0-rc4 without this series).
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5.5 and Claude Haiku 5.5; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 15 +++++++++------
 drivers/target/iscsi/iscsi_target.c         | 17 ++++++++++-------
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e3..a3814438af621 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -871,8 +871,6 @@ cxgbit_handle_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 			return IMMEDIATE_DATA_CANNOT_RECOVER;
 		}
 
-		iscsit_reject_cmd(cmd, ISCSI_REASON_DATA_DIGEST_ERROR,
-				  (unsigned char *)hdr);
 		return IMMEDIATE_DATA_ERL1_CRC_FAILURE;
 	}
 
@@ -946,8 +944,8 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The Reject uses a separate command, so this WRITE can be freed.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -955,8 +953,13 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, conn, cmd->i_state);
+		spin_lock_bh(&conn->cmd_lock);
+		list_del_init(&cmd->i_conn_node);
+		spin_unlock_bh(&conn->cmd_lock);
+		target_put_sess_cmd(&cmd->se_cmd);
+		iscsit_free_cmd(cmd, false);
+		iscsit_add_reject(conn, ISCSI_REASON_DATA_DIGEST_ERROR,
+				  (unsigned char *)hdr);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 359c66d1051ab..a8d44ac00abb6 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -1317,6 +1317,7 @@ static int
 iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 			  bool dump_payload)
 {
+	struct iscsit_conn *conn = cmd->conn;
 	int cmdsn_ret = 0, immed_ret = IMMEDIATE_DATA_NORMAL_OPERATION;
 	int rc;
 
@@ -1360,8 +1361,8 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The Reject uses a separate command, so this WRITE can be freed.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -1369,8 +1370,13 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, cmd->conn, cmd->i_state);
+		spin_lock_bh(&cmd->conn->cmd_lock);
+		list_del_init(&cmd->i_conn_node);
+		spin_unlock_bh(&cmd->conn->cmd_lock);
+		target_put_sess_cmd(&cmd->se_cmd);
+		iscsit_free_cmd(cmd, false);
+		iscsit_add_reject(conn, ISCSI_REASON_DATA_DIGEST_ERROR,
+				  (unsigned char *)hdr);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
@@ -2656,9 +2662,6 @@ static int iscsit_handle_immediate_data(
 						(unsigned char *)hdr);
 				return IMMEDIATE_DATA_CANNOT_RECOVER;
 			} else {
-				iscsit_reject_cmd(cmd,
-						ISCSI_REASON_DATA_DIGEST_ERROR,
-						(unsigned char *)hdr);
 				return IMMEDIATE_DATA_ERL1_CRC_FAILURE;
 			}
 		} else {
-- 
2.53.0

