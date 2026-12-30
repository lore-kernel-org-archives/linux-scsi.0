Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618236;
	b=JwMN/Z39cIdGAIuxlQTG92g07cTxGkDnypDL+qMQYQnZ5DKzF0KM1sfmng+D+OqZBQwr
	 sy0es59ZX/faAuWkC8qdN/TX8E1phGwtLBJyhhaGtqYUJhc+20Ukn8B102fgTiTpsPE5U
	 hismuZ4OkqMzuEl5TlgJtXWvyH1yWFIBCqN9JLzx8zT/DtwueZjtI7eAqb7LxSZseJBIm
	 IvXULu7FLMmsXgEKePGRQzmj+QbC4ORWU51X42f4gzlYvzXZ1g0H5vgXA+Er6VIrYqWxt
	 iDSrW/gH1jgaqu4+L5N9oURWgCbtr6l+umI7ZjLvNrORdY9dIl9MYDeykY36YsYCA9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618236;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:Message-Id:
	 X-Coremail-Antispam:X-Originating-IP:Date:X-CM-SenderInfo;
	bh=RjQfqzttqHCwqKz1DKzArIyfh8dMVyUxj81EphHWhFI=;
	b=KCWWNJg9DQk7rgWtcWlE+i+juP4X/+zYbf37LSNwByjbaf7sk04MOIXKQmY0CM/tzOg/
	 IEJdoFuOFXwkEi/23DMGMTGKuT75H+JYqbUObPnQeZk/sjUaMxMV2jTbnJxiB2Ps6gg2G
	 Y1k28hvGcNaU6dlTKpCBuR0tNWt58Va0EUClQdi0DegNPzFjFztH/QcEG3Ep623dAQEOk
	 l3YOeUiYwM6vMkhgjzDTORLwbafvJ0Jx96UvKbFE1X96uGEH2tQTHhiNYwN4dwYTyN7uV
	 kfQn0gRJNif6hoM7zuh8E4NXk7BlayJSsoqprdc6xsExkw4bdHiqxFN7gDkscINftXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="V8/VKGdJ";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0267C606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 08:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0267C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V8/VKGdJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
	Message-Id:Date; bh=RjQfqzttqHCwqKz1DKzArIyfh8dMVyUxj81EphHWhFI=;
	b=V8/VKGdJeaL256GpbPqkPf2cRkkt0ADxWW9p7/cb0Dm7XHKb0N2BRiHHlNIe3k
	AM+xiPpZtBuExBPJsR0XtRt0PEZnEPjrN653m1xCKDHidoJMw591qHwSmOkg7fXw
	r8UlrGeL14eHy+9BkJ4OtjsgNP8dP65iqh8oze8EUCdA4=
From: Yao Zhang <zhangyaohao@163.com>
To: linux-scsi@vger.kernel.org
Cc: Saurav Kashyap <skashyap@marvell.com>, Javed Hasan <jhasan@marvell.com>,
 GR-QLogic-Storage-Upstream@marvell.com, Mike Christie <michaelc@cs.wisc.edu>
Subject: [RFC PATCH] scsi: bnx2fc: clear ISSUE_RRQ before dropping the
 retire-queue reference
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
X-CM-TRANSID:_____wCnA2xbvDRrWi56Sg--.64025S5
Message-Id:<6B34BC68.4E712C.00008@m16.mail.163.com>
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww4kJF4kuF13AFWDKr4kZwb_yoW5Jr1rpa
	nYqFyYkr1kAr4Ykr4UtF1Uuw1rZ3Z3ArZ5CFyrAayFkw1UAr45KF18KFy0qF1DCrs5Zw42
	qFWFvwn8uFWj9FJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jG9a9UUUUU=
Date: Wed, 30 Dec 2026 16:10:17 +0800 (CST)
X-CM-SenderInfo: x2kd0wx1drxtrr6rljoofrz/xtbC7ggxHGs0vGjGgwAA3F

bnx2fc_flush_active_ios() walks the retire queue and, for every request
whose timeout work was still armed, drops the timer's reference with
kref_put(&io_req->refcount, bnx2fc_cmd_release). Only afterwards does it
execute

    clear_bit(BNX2FC_FLAG_ISSUE_RRQ, &io_req->req_flags);

The timer hold can be the last reference. bnx2fc_cmd_release() then
takes io_req off the retire queue and puts it back on its per-CPU free
list (cmd_mgr->free_list[index]) under free_list_lock. The flush holds
tgt->tgt_lock, but bnx2fc_alloc_cmd() takes from that free list under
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

