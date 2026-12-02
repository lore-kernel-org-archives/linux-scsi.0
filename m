Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230192;
	b=x9URDZAdKzqkahuDEFtWR2cBp202DmIFnBJohQfP2uhcjhRup7XdPyroGWzRIrnOEq7C
	 w3SbEkDjB+ctGB75hhMSPXPcBrBPGi6U7pseVrQS/Hms/ei1O+jn15K7J1CDc0vxmsaLq
	 K96lefvL0/qsp+HyNHkDMhFNmgQ5CzoY8bt9LS8f2S13hvaeml9ql8aAtq1i9+snGf3Nz
	 aQ5O9IyNwAJLLFtaJIGBAXhWuKs0GkF6jFEigF2G5LNbDh0Ifj9kMrulyhrTuyLR7DTLd
	 y5p7Lc7fSoFqY/Wnvm4PWbcbsXgHNUiNwUIA2Vh4KFQsLwKP2oCHHStYCYWIHdEcYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CB1nHbDsx/qdYN84WiRLuxubj2+Ckl4Xm6dVdejlwDs=;
	b=jCyBKb7ZkFS4qU94svMHP3tHxJTM8C9E1SGvPgMkKNRZVOhg3cv1dHlq8+fCE25puV/n
	 eudFvpVKg4/VuRaxwWicFbfAbo1U8/UC/p6SQMoQaC4Qthv9MBkQXxWkXwQ7bIrlfaJ28
	 KYLGT29e4/GjrqcCt8l3rT8z9ReQgl9XoRkp6AclnQbXcq9eKW9WAbYf/J+pz3muJdImI
	 /IMHPKrZBmMOkzQweDYrUBDmYwZ9kdEsgjFQ3ueQyi+9udp3I/K66evz8dqOXD8MKWzBx
	 qR4GJU2qGuzGwg8oh10P8CyXMIN8/emXqwWiZcGS81sPjd3lpV07KclNtypkQU8ltZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EPgLWtsY;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F042606A329
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 16:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F042606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EPgLWtsY
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55b8cd4e2abso134010231cf.1
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230191; x=1796834991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CB1nHbDsx/qdYN84WiRLuxubj2+Ckl4Xm6dVdejlwDs=;
        b=EPgLWtsYhUf2F3VdrvepnLfYvLDBaWJd7F1YwXwNXURolsMM9gAlllKGVmO5Q62NYR
         O1LTtDUvsufNFWv/VL24vjcOhXJzlvW44EtA4BwcAKrXwrikXmlZgcnl+OfP7qmmU+H5
         KzBr/7jbz9SiWzLPPAsrLBHZXOvYzkjey+nnsG25JUL2n56yejFvgm9+UYB8YGlEUmJ0
         hzZ7OOFcyO8WO34N338/QKlPbiR98sL8s2y7MmyV+N0ilLDvApfrrwMMDQdopecFt48K
         D1W/IhGOL0/DqC+0CL5cRKUkRabU4eslrZ+N8Q358OSk3zxADtB7iIr5Ff0qHkfT4nvE
         gQTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230191; x=1796834991;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB1nHbDsx/qdYN84WiRLuxubj2+Ckl4Xm6dVdejlwDs=;
        b=QDlKIoXTMZkI8Ekc/lM9ovu9pLWBfu7WhKZxmYDi/6F1sC1hDeSm4MXXD1QdygIpPn
         yT/irLZgYZr2MZThCFGnwKwVi1C0/YY2Det8ehecHmMzRstRQxM3ryeRDl24w52/qAPq
         B9tAQ2w0895hutSMvh/bhbGsPT2CXQXXM/rbs5ITIcKWMMUjbHJfyKf+sbr7C7BEsWaj
         im3xKMGLbe+d4XzprAJKz01HRdMFvKPD5We1ZFHBXra0CS00ZclQgtzV0Vdkb94Y+1Kz
         VraSgdLa/prgOaZHkuzCbcNkzfRSeU2VXQ4wZzJa7Xt1JYPkQaNas/NfsXTlsVNM1aVd
         vBNQ==
X-Forwarded-Encrypted: i=1; AL+hErEGaDrmToLZFgXEEyyv3NYn6o1wylryVHoMXzk5ibW3BW0cHem2teVzhxYQoU7yr3xQj2U3F0VcAhDd@vger.kernel.org
X-Gm-Message-State: APuU4Z9Qc8njRUB3XmnnH13DFDqZigDc0p0/H3xV0j264tK6czC/pYZ9
	3Ubl4nE8BIWGfwRylrDOv5tx8fqoGXs3pnsmK3yQQsC5liykmE4EMAbKb2NDkqaNfDw=
X-Gm-Gg: AZFdTZf1AZdNJZ2l3rA80OFz79+ye7B6oV4JG50E7G8+JtJND3hggmoXyGjcm/4/ASD
	GLwzcukqxba5CNgNYFfz826lra4IvjmpsrsTgNYcRTobn5grsAB5lO7ffcX5fhxKOQ9gRwo0PNe
	/z3dbh5WZxBffxoaR+Cq8sVwUEyCd324P5WHEzxhZ09QL+THo3v72tPdca98figkTsnamODNE3Z
	1h/R56lsS90FOHWOLtPYHR0BW3nNRaNKktIKHKj17c+Ouvf7iRPQxrGEbs+RD+424NKODqE/wRw
	P8Ni1ttjAB5oA5Hm3oTXwCk7HxOki1Rr3L69Ty7fbNdB9NAHfuhOhICQ6eyn1bEozTgRhMO++Vt
	uojK8bwotu59sREBA3IbH7GuShUOefaqv8UXPeZwJ9riPG8i/RUUahy1F3PW+sZ3xw4lkDPA1Hv
	l4h3EGiABCiPk3ua+GySayRUAc4Oc3opNUG9HP6OlKH04eNjx2YO0ZWBVGVW3jYN9PNMQRmn68u
	hCre27p1dgQjeNCfW9kXDqtq94zjlgfXVTcFjKBJqp9LV7KPGFzzOXy4bQr/1inNuRIqIo6lm8R
	5ijzhex6ASJ8OBels12snlFTphNeAE6c9GsawbizR6AvJqTaS8pFvMkpBAMvm4LwshiECDSq3hQ
	G8Emq7xFnYiOIur5/gSjTsg==
X-Received: by 2002:ac8:5753:0:b0:55d:2d44:9ae5 with SMTP id d75a77b69052e-55d76a6e9b5mr815683061cf.18.1796230190925;
        Wed, 02 Dec 2026 08:49:50 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349cdfbasm357074846d6.17.2026.12.02.08.49.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:49:50 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 1/2] scsi: target: iscsi: Reserve tags on standalone Rejects
Date: Wed,  2 Dec 2026 11:49:49 -0500
Message-ID: <20261202164950.49838-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

iscsit_add_reject() allocates a zeroed command, so a Reject's ITT and
TTT are both 0 while it waits on conn_cmd_list for its StatSN to be
acknowledged. After an oversized Data-Out gets such a Reject (the
connection stays up), a NOP-Out with ITT 0xffffffff and TTT 0 matches it
in iscsit_find_cmd_from_ttt(), and iscsit_process_nop_out() queues it as
ISTATE_REMOVE, so the TX thread frees the Reject header before sending
it:

  ==================================================================
  BUG: KASAN: slab-use-after-free in _copy_from_iter+0x770/0x10d0
  Read of size 48 at addr ffff0000e8094780 by task iscsi_ttx/381

  CPU: 0 UID: 0 PID: 381 Comm: iscsi_ttx Not tainted 7.4.0-rc4 #1 PREEMPT(full)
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
   iscsi_target_tx_thread+0x404/0x460
   kthread+0x36c/0x420
   ret_from_fork+0x10/0x20

  Allocated by task 382:
   kasan_save_stack+0x3c/0x70
   kasan_save_track+0x20/0x4c
   kasan_save_alloc_info+0x40/0x60
   __kasan_kmalloc+0xb8/0xbc
   __kmalloc_node_track_caller_noprof+0x1b0/0x458
   kmemdup_noprof+0x34/0x60
   iscsit_add_reject+0x94/0x210
   iscsit_check_dataout_hdr+0x294/0x350
   iscsit_get_rx_pdu+0x3d4/0x24a0
   iscsi_target_rx_thread+0x110/0x260
   kthread+0x36c/0x420
   ret_from_fork+0x10/0x20

  Freed by task 381:
   kasan_save_stack+0x3c/0x70
   kasan_save_track+0x20/0x4c
   kasan_save_free_info+0x4c/0x80
   __kasan_slab_free+0x78/0xa4
   kfree+0x124/0x410
   iscsit_release_cmd+0xbc/0x2c8
   iscsit_free_cmd+0x100/0x14c
   iscsit_immediate_queue+0x104/0x8ac
   iscsi_target_tx_thread+0x340/0x460
   kthread+0x36c/0x420
   ret_from_fork+0x10/0x20

  The buggy address belongs to the object at ffff0000e8094780
   which belongs to the cache kmalloc-64 of size 64
  The buggy address is located 0 bytes inside of
   freed 64-byte region [ffff0000e8094780, ffff0000e80947c0)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x128094
  flags: 0xbfffe0000000000(node=0|zone=2|lastcpupid=0x1ffff)
  page_type: f5(slab)
  raw: 0bfffe0000000000 ffff0000c00028c0 dead000000000122 0000000000000000
  raw: 0000000000000000 0000000000200020 00000000f5000000 0000000000000000
  page dumped because: kasan: bad access detected

  Memory state around the buggy address:
   ffff0000e8094680: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff0000e8094700: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
  >ffff0000e8094780: fa fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
                     ^
   ffff0000e8094800: fa fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
   ffff0000e8094880: fa fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
  ==================================================================

Set the Reject's ITT to RESERVED_ITT and its TTT to 0xffffffff, as
iscsit_add_nopin() does. This changes existing behaviour for every
iscsit_add_reject() caller.

Fixes: 561bf1589237 ("iscsi-target: Fix iscsit_sequence_cmd reject handling for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: https://lore.kernel.org/r/20261129155252.2217-1-bugs@stellman-greene.com/
v2: https://lore.kernel.org/target-devel/20261129001755.78909-1-bugs@stellman-greene.com/
Tested in arm64 QEMU with KASAN and a test-only 100 ms delay in the TX
thread: without this patch KASAN reported the above, and with it there
was no KASAN, refcount or WARNING report.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5.5; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c132..359c66d1051ab 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -797,6 +797,8 @@ int iscsit_add_reject(
 
 	cmd->iscsi_opcode = ISCSI_OP_REJECT;
 	cmd->reject_reason = reason;
+	cmd->init_task_tag = RESERVED_ITT;
+	cmd->targ_xfer_tag = 0xFFFFFFFF;
 
 	cmd->buf_ptr = kmemdup(buf, ISCSI_HDR_LEN, GFP_KERNEL);
 	if (!cmd->buf_ptr) {
-- 
2.53.0

