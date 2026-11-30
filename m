Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034928;
	b=33EiTQzUMwnLQeo2OVIH+efsNJbtWtlmSOmm9dHBRskYLg2LYo2B9vfuitBckD33WOm3
	 fwfm0FKu9nQVILAtPlp3MRJBoOHaw8IGG8BY9HdzdLxfr8XWec84zQdJo/a/8NpGt9JXB
	 9kYB7h/YIKPSME2crvzjMV3sNWWfTwNpig0+IeyYkmiAs5bgoa0DKXu75iCIPq1wqvmI5
	 39xcgzUEXmgyrWKnOV4aZehbHtyGM6TMn6DGVG+Ondh7wXXHnpguYuO5ssELKkLPbWJAA
	 SWtroB+GSDPA2nXa6gR0gcxhcnY4VVmNpAxpCtmtazRicWmKYLzeBaAE53HA/GlUtDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034928;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=D9QQGmYCXG8IJbBSp2eQphxqbRgpZ3psgS79bzniRvE=;
	b=MJD2ZmNy/nooKuLQzeLDMOXG6sbGKJ5LQLb9Q0PUd0Ab7ucpVDJBiDFrolP/YOGN1UIL
	 BwGL4aohLbMUf+53DWvhNUYB8OP6SlgjwLEf61sOBIowr0XgVKY5oELNakTLhRNbB9qba
	 YgiK36vcOYxWy/36Bv1cfBQWv4i1CUa2vgk3MR/TI4HA1hfVWhki5rGz9tr2mDdNcbr6P
	 Hy8tZJhnITiPtKKvnNChrMj7RUY0JT8yG+AOwSBK9lI62EGCCVkWRpuKysNK/FqXDK+aC
	 GhMKmolaRCfoWmjQROtPI0hE5qTyqiUQHP2MC/7IPK+aGxi75SqxRiBZdimdWMyQYFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k5vMOZL2;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218BE606A320;
	Mon, 30 Nov 2026 10:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 218BE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k5vMOZL2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=D9
	QQGmYCXG8IJbBSp2eQphxqbRgpZ3psgS79bzniRvE=; b=k5vMOZL2pJZFklexYi
	YWB+oTWbJ3bAoPqS2uW9lcDPhh5hsKpM8sxwpUeRWU2J3PQ2/2Hv5oJpj9wCOgRp
	F53EM3Qm+MM6AeZitqOEIfplkIfQYlXXL6VVaRxK6q9685I1F3irhi3FjBlmhvt/
	HZU1eQScQnC/eQypW5zfJKoaQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wC3fMxfUQ1rsrJMLA--.43842S2;
	Mon, 30 Nov 2026 18:35:11 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: hold cmd_lock and istate_lock across status SNACK recovery
Date: Mon, 30 Nov 2026 18:35:11 +0800
Message-ID: <20261130103511.1384218-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wC3fMxfUQ1rsrJMLA--.43842S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW5WF15Jry7tw1UZryfXrb_yoW5Xr1rpF
	yDWa9xCr1UWFWq9rnrX3Wq9rn0ga1rKr9xCa43XF1rXF1UArZ09F4UJ343WFZIvFZ2gFn8
	Xw4Dt3ZxCayYyrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jhEfOUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QCK2msNUWCS-wAA3H

In iscsit_handle_status_snack(), conn->cmd_lock is released right after
finding cmd, before acquiring cmd->istate_lock, and cmd->istate_lock is
released before writing cmd->i_state = ISTATE_SEND_STATUS_RECOVERY and
queueing the command. A concurrent iscsit_ack_from_expstatsn() (which
locks cmd_lock -> istate_lock) can transition the command to
ISTATE_REMOVE, unlink it, and free it in that window, causing a
use-after-free or overwriting ISTATE_REMOVE.

Keep conn->cmd_lock held from lookup through cmd->istate_lock and
iscsit_add_cmd_to_response_queue(), reject ISTATE_REMOVE as well as
ISTATE_SEND_DATAIN, update cmd->i_state under cmd->istate_lock, and pass
ISTATE_SEND_STATUS_RECOVERY explicitly.

Found by LLM-assisted static analysis and compile-tested on x86_64.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/target/iscsi/iscsi_target_erl1.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index d8ca06e69..22638e091 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -497,9 +497,9 @@ int iscsit_handle_status_snack(
 				break;
 			}
 		}
-		spin_unlock_bh(&conn->cmd_lock);
 
 		if (!found_cmd) {
+			spin_unlock_bh(&conn->cmd_lock);
 			pr_err("Unable to find StatSN: 0x%08x for"
 				" a Status SNACK, assuming this was a"
 				" protactic SNACK for an untransmitted"
@@ -508,9 +508,11 @@ int iscsit_handle_status_snack(
 			continue;
 		}
 
-		spin_lock_bh(&cmd->istate_lock);
-		if (cmd->i_state == ISTATE_SEND_DATAIN) {
-			spin_unlock_bh(&cmd->istate_lock);
+		spin_lock(&cmd->istate_lock);
+		if (cmd->i_state == ISTATE_SEND_DATAIN ||
+		    cmd->i_state == ISTATE_REMOVE) {
+			spin_unlock(&cmd->istate_lock);
+			spin_unlock_bh(&conn->cmd_lock);
 			pr_err("Ignoring Status SNACK for BegRun:"
 				" 0x%08x, RunLength: 0x%08x, assuming this was"
 				" a protactic SNACK for an untransmitted"
@@ -518,10 +520,12 @@ int iscsit_handle_status_snack(
 			begrun++;
 			continue;
 		}
-		spin_unlock_bh(&cmd->istate_lock);
-
 		cmd->i_state = ISTATE_SEND_STATUS_RECOVERY;
-		iscsit_add_cmd_to_response_queue(cmd, conn, cmd->i_state);
+		spin_unlock(&cmd->istate_lock);
+
+		iscsit_add_cmd_to_response_queue(cmd, conn,
+						 ISTATE_SEND_STATUS_RECOVERY);
+		spin_unlock_bh(&conn->cmd_lock);
 		begrun++;
 	}
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

