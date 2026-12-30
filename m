Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619660;
	b=xlb7Iy13veUv/66Ky5xY71ETdoe752JO+R/hM3d39FzW+6X89cePeDLpuP7Iwqyxv/xP
	 sFAqDV72UqIjwCJ70wJh6s2kX2GGTodTJxzMq/oh9xyzvOcVrKf1jGRyjs+u+p1eGSibE
	 fV8Id9ZwcSav26RGseF5QD3AvZ9eQwmPouc966g0xbpx+8pYk8t7OeZZddDGJarEsbbUo
	 PFIi3MmvjaKmJLbR8ov3B3J7uy7/U4aITAFLp1UZ9hTOWGiJtSFA7nnDR+2zCEWqJUlwv
	 N9rtN4h17xlWG6PfHjo4ZdnVaVnWBhXiemEpjoNLK+HFDY+7yLFG7C2MmVtzF7Ht43A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619660;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:Message-Id:X-Coremail-Antispam:X-Originating-IP:Date:
	 X-CM-SenderInfo;
	bh=4ytoY2UVNRkffXeH9XgTZjKIzPyDbLL5HEe3d8suyd0=;
	b=aWyxvlImG47wsrJ9bw9R9ffHNNeUk3vNEg7FQXoSNNvkvNOuonnlZr9QCKI1VLl39Y66
	 FS1e+nsRbiG2euPyl3u0tYLlWlLUpfUDSmX1GoRUur+msuFKaUxrJ0ukFw/kiv7RrqBab
	 GT02bDl8fJh4NXvhQgz4TPbYa7CF4A9NvQ+l/c1WVh0K+AbDP2M1HU6/w3UFUR6Y0QnoU
	 r74DbMhOEnCkZOYuRjZVuXcBZGHSuhrS83GeMedwgKKXIdlLHu5I7o+GmGQFA7quLWyEA
	 d7DnXA4wibqCSjTjNoZOlKAglvKzJX6xxtkanBTJ7A6XJC69XhEEK/6DFkWgP62FXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jzrQST8e;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD95606A335
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 08:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD95606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jzrQST8e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
	Message-Id:Date; bh=4ytoY2UVNRkffXeH9XgTZjKIzPyDbLL5HEe3d8suyd0=;
	b=jzrQST8eLwnM91ER15i5MqLmpx0e4pbIQdR2kIb308i2tAT2uJ1w1X+2Fai+4n
	P1WtLjZZXGPYBtIys1v4pT6N/Ff65zysjH250CNrQBeDLtaPjzHHekHMvEDlPiyA
	R7czFH12oHAnzk25bu3WaZ66bR/fw6PKNKNp7JVXbXqOA=
From: Yao Zhang <zhangyaohao@163.com>
To: linux-scsi@vger.kernel.org
Cc: Saurav Kashyap <skashyap@marvell.com>, Javed Hasan <jhasan@marvell.com>,
 GR-QLogic-Storage-Upstream@marvell.com, Mike Christie <michaelc@cs.wisc.edu>
Subject: [RFC PATCH v2] scsi: bnx2fc: clear ISSUE_RRQ before dropping the
 retire-queue reference
In-Reply-To: <6B34BC68.4E712C.00008@m16.mail.163.com>
References: <6B34BC68.4E712C.00008@m16.mail.163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PSgvCgDHKhrzwTRrbEnCNw--.61610S2
Message-Id:<6B34C1F5.59A1FA.08739@m16.mail.163.com>
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF1rCrW7Aw1rWrW5JrWkZwb_yoW5Gr1xpa
	nYqFyYkr1kAr4Ykr4UtF15Z3WrZ3Z5ArZ8GFyrZayFkw1UAr15KF18KFyFqF1DArs5Zw4I
	qFWFvwn5ZFWj9FJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jO5rxUUUUU=
Date: Wed, 30 Dec 2026 16:33:57 +0800 (CST)
X-CM-SenderInfo: x2kd0wx1drxtrr6rljoofrz/xtbC7RWVgGs0wfVP2wAA3S

bnx2fc_flush_active_ios() walks the retire queue and, for every request
whose timeout work was still armed, drops the timer's reference with
kref_put(&io_req->refcount, bnx2fc_cmd_release). Only afterwards does it
execute

    clear_bit(BNX2FC_FLAG_ISSUE_RRQ, &io_req->req_flags);

The timer hold can be the last reference. bnx2fc_cmd_release() then
takes io_req off the retire queue and puts it back on its per-CPU free
list (cmd_mgr->free_list[index]) under free_list_lock. The flush holds
tgt->tgt_lock, but bnx2fc_cmd_alloc() takes from that free list under
free_list_lock only, and it resets req_flags, so the request can be
handed out again before the clear_bit() runs on it.

The window needs the timeout work to be armed at flush time (an ABTS/RRQ
sequence pending) and no other holder of the request, e.g. a session
reset or target removal racing with the error-handler timeout.

Found by inspection; I have no bnx2fc hardware and have not reproduced it.

Clear the flag before the put. The flag is otherwise handled by the
timeout work, which takes tgt_lock first and so cannot run between the
two statements; the only change is the order relative to the put.

Fixes: 853e2bd2103a ("[SCSI] bnx2fc: Broadcom FCoE offload driver")

Signed-off-by: Yao Zhang <zhangyaohao@163.com>
v2:
- Fix function name typo in commit message: bnx2fc_alloc_cmd() -> bnx2fc_cmd_=
alloc() (noted by Sashiko AI review).

---
 drivers/scsi/bnx2fc/bnx2fc_tgt.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/bnx2fc/bnx2fc_tgt.c b/drivers/scsi/bnx2fc/bnx2fc_tg=
t.c
index e6942cb6cae6..06c5328b2594 100644
--- a/drivers/scsi/bnx2fc/bnx2fc_tgt.c
+++ b/drivers/scsi/bnx2fc/bnx2fc_tgt.c
@@ -243,6 +243,13 @@ void bnx2fc_flush_active_ios(struct bnx2fc_rport *tgt)
=20
 		BNX2FC_IO_DBG(io_req, "retire_queue flush\n");
=20
+		/*
+		 * The timer hold dropped below may be the last reference,
+		 * and bnx2fc_cmd_release() then hands io_req back to the
+		 * free list, so touch its flags before the put.
+		 */
+		clear_bit(BNX2FC_FLAG_ISSUE_RRQ, &io_req->req_flags);
+
 		if (cancel_delayed_work(&io_req->timeout_work)) {
 			if (test_and_clear_bit(BNX2FC_FLAG_EH_ABORT,
 						&io_req->req_flags)) {
@@ -254,8 +261,6 @@ void bnx2fc_flush_active_ios(struct bnx2fc_rport *tgt)
 			}
 			kref_put(&io_req->refcount, bnx2fc_cmd_release);
 		}
-
-		clear_bit(BNX2FC_FLAG_ISSUE_RRQ, &io_req->req_flags);
 	}
=20
 	BNX2FC_TGT_DBG(tgt, "IOs flushed =3D %d\n", i);
--=20
2.47.3

