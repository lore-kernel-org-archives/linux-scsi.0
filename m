Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515119;
	b=ncxfvW35KKP1aQg3x7qyx2+Oectvb7aQaKFe5BVlFcfSv2un8RsAsuvXjnpwSaAmV2BL
	 ecGiki/0Vz1IBeAE54ahdlEwhqYFz4ukQkCT7sq27i0ESH2lmLHtZA0QapWF3GvAbOWCs
	 KAP7KAItcJIG7qetFDc/XiZk8IiGHGCWR37Xy9gL6G8ZddS1PhqHMtttCHVFq2+7m3FXT
	 pIt5SYKvU0dpFTgTHBdZsYalbwD9tu/C9wpxHNEleolOXv1NOApTVlGNlF0yfHaEeCVoU
	 hb6n+jIR1jh/SwNmphCcasahLuBXbe4qlehpX+QQvXQNT4ejpGDm5281JRN/lWmYPWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515119;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/eSeaftk5fuwbFX0d/+CTCn0oXS58iRuS2/mo+MXsn4=;
	b=OFfRGiXbq2zXDrt+hAUu+pOkPEJ5UpgTwB9hj+F0J1Dh1wfCk/20ZmZF8ZmM8Pzcun8x
	 CasjmaGy3ufmxKyYs2N62PD9p06lJ/5DolQ7aQvOIeq4DE9Cq8+CYRWDz9q++0kJJdEl0
	 lwfLJ19XfVpeFVOmicbj2XhhNjQMHYxDtDdDX0swA+KoMtO4IoPNQN5ASLYmDjc+9Z6ZT
	 5uMKqEPh1e3GBVJ4sGLRjKUY63ntZGyLw5ADex++Xc3S8F7OccUmcogaorTL3t7sN7ipg
	 8fxFl8JTx5g1Sh08R5au2IW2L+hD5Eqmz8RzqidYjpnnaQZfBdE5BSqpfASQOb2d1Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lu/bfgMw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA9B606A31F;
	Tue, 29 Dec 2026 03:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu/bfgMw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798515119;
	b=kwb9Bunn2ScYi+tvTdOrpuk70YxE5M4itZIeAUzeFD6egVi+nvCKejGTQqX6y4jeYnzE
	 Mw5bG6a7P6Xi6MPcWpnHormokREKiCX9IPFE83AL85wocmCfF5rLAlHKjaA1JkhGkINyQ
	 T+6QfLg5XlWNMknxIavP7YsSiwyX+mbK0W00QeRr24dJa7Ug1PqZXrXBSrEH1TJS4x34S
	 eSocSa6jBycLL2s3KVfhaN3pphqG52FHt5GHm/uHTtDc+jFMWGUqSq14cHfP0uxww6mXx
	 z0cNtps8AiAo1k1zTPEPPopDYDoZfcn5BQdH/uFQ5kD9auPn8yjGfAevq54WwewPE8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798515119;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/eSeaftk5fuwbFX0d/+CTCn0oXS58iRuS2/mo+MXsn4=;
	b=EvpRtcV3emI63SlcY19o5R38sPOEZCT8jp0rHP57u30ah81htxoHPMxufM181dTSdnRo
	 hs7ot/UJd8C4URd74chc/imgodFwWaWmdhnT6h41rdiqv62MKKhy4LyO5jpBtmCjcX6kl
	 AhESg6vv+TXhCWEaPBx+5hSyxK+6V8B48vfSju5ik3oMItZcEpYrVjrBeWjHCj9UsXtlf
	 PgHE2JJwBZ5I6JlUVRDkYCtun8BizuQaaQ9esjuNOBZ8M8WcWxvaTrWw9WJxEcLjb0RUz
	 S2iyEIi2DXr5DL9LbD64o9S/5LvL8jbuMDfPjBQRHmRGxXhIhuIXiji5/p29domsfYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD7A41F000DA;
	Tue, 29 Dec 2026 03:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798515119;
	bh=/eSeaftk5fuwbFX0d/+CTCn0oXS58iRuS2/mo+MXsn4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lu/bfgMwBnyyubD1GZ5xKuHsNVMz3OWg31OHwuj19WiRfT7V64fzJBawCvt7K0dz8
	 VKlOSbQTdtoUnuv4fm/Hb0pul3fEcpemTzpIw9q3I5M43l/e+KCbljH+bBL9QSbCQA
	 oopSy5HXwvhu8Cb56PgOIjrB9PIimZ844/XcYvBsrRV9ADSvdODKYOmXYml/pm8Ie/
	 CGMbwTX4uqRSMT50fJ0j/7nH9syzWYKpy7u1DfqAmXX30Kn5Q26VTiqPW9Fw+uwuRx
	 0NyTKFBwyUuGRAtJz1AdGYgndR1x/pccgefFcvObBg2PCjqDYrTNQ/H9ChvewwH7ZV
	 DHV6h6SS9rAOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C6D758527;
	Tue, 29 Dec 2026 03:31:58 +0000 (UTC)
From: Jiasheng Jiang via B4 Relay <devnull+jiashengjiangcool.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 22:31:56 -0500
Subject: [PATCH] scsi: scsi_transport_fc: Complete bsg job if the rport is
 not ready
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-fc-bsg-rport-prep-v1-1-86732c843e9f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKwpM2sC/yXMwQqDMBCE4VeRPXdBU0htX6X0YOLErgcNuyoF8
 d2b1uM3MP9OBhUYPaqdFJuYzFNBc6kovrtpAEtfTK52vnGu5RQ52MCaZ104KzLfcG3v0QckeCq
 /Mib5/JvP12lbw4i4/EJ0HF9ZgHADdQAAAA==
X-Change-ID: 20261228-fc-bsg-rport-prep-7e389c6befe6
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Johannes Thumshirn <jthumshirn@suse.de>, Jens Axboe <axboe@kernel.dk>, 
 Hannes Reinecke <hare@suse.com>, Omar Sandoval <osandov@fb.com>
Cc: linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
 stable@vger.kernel.org, Jiasheng Jiang <jiashengjiangcool@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798515118; l=2845;
 i=jiashengjiangcool@gmail.com; h=from:subject:message-id;
 bh=zMdV6rOQsY8X1QXRCyH10CjWLsf7ATn5+c/lBXYvnNs=;
 b=I/MjdwEWEI5iexLpmUrfk5SiPsv7v7Y+DeUABMaNe5y5MgHE8Xf+WznmZTKEHVBWzWeNLsDgB
 EaMq1tsQqO5D96cZTQUvz0n+VlSHacT1wvmWDvBaMF7eVyynqVHQc28
X-Developer-Key: i=jiashengjiangcool@gmail.com; a=ed25519;
 pk=lrFAlNKofvrA4qAFkZ63F8OfpfzLX64KYGCzxbSx0jk=
X-Endpoint-Received: by B4 Relay for jiashengjiangcool@gmail.com/default
 with auth_id=2032
X-Original-From: Jiasheng Jiang <jiashengjiangcool@gmail.com>
Reply-To: jiashengjiangcool@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiasheng Jiang <jiashengjiangcool@gmail.com>

If a BSG request is sent to an rport that is not ready, for example one
that is blocked after its link was lost, fc_bsg_dispatch_prep() returns
-EAGAIN or -EIO without calling bsg_job_done(). bsg_queue_rq() then ends
the request with BLK_STS_IOERR without running bsg_complete(), so
bsg_teardown_job() is never called.

This leaks the request and reply scatterlists and the job's reference on
the rport device. bsg_transport_sg_io_fn() also ignores the return value
of blk_execute_rq() and only looks at job->result, which is still zero.
So SG_IO reports success to user space and copies back whatever a
previous request left in the reply buffer.

Complete the job with the error code and return zero, as the other error
paths in this file do. SG_IO now fails with -EAGAIN or -EIO. A blocked
rport still does not cause the request to be requeued.

Found by AI-assisted code review. Compile tested only.

Fixes: cd2f076f1d7a ("bsg: convert to use blk-mq")
Cc: stable@vger.kernel.org
Signed-off-by: Jiasheng Jiang <jiashengjiangcool@gmail.com>
---
This was found by static analysis and has not been run on FC hardware.
It was compile tested with W=1 on x86_64.

The issue is visible from the block layer's bsg-lib contract as well, so
linux-block is copied.

A blocked rport returned BLKPREP_DEFER before the blk-mq conversion. This
patch fixes the leak and the false success only, and does not restore the
requeue behaviour.
---
 drivers/scsi/scsi_transport_fc.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/scsi/scsi_transport_fc.c b/drivers/scsi/scsi_transport_fc.c
index a935e0c723c2..76bba4aa9d38 100644
--- a/drivers/scsi/scsi_transport_fc.c
+++ b/drivers/scsi/scsi_transport_fc.c
@@ -4309,19 +4309,27 @@ static blk_status_t fc_bsg_rport_prep(struct fc_rport *rport)
 static int fc_bsg_dispatch_prep(struct bsg_job *job)
 {
 	struct fc_rport *rport = fc_bsg_to_rport(job);
-	blk_status_t ret;
+	struct fc_bsg_reply *bsg_reply = job->reply;
+	int ret;
 
-	ret = fc_bsg_rport_prep(rport);
-	switch (ret) {
+	switch (fc_bsg_rport_prep(rport)) {
 	case BLK_STS_OK:
-		break;
+		return fc_bsg_dispatch(job);
 	case BLK_STS_RESOURCE:
-		return -EAGAIN;
+		ret = -EAGAIN;
+		break;
 	default:
-		return -EIO;
+		ret = -EIO;
+		break;
 	}
 
-	return fc_bsg_dispatch(job);
+	/* return the errno failure code as the only status */
+	bsg_reply->reply_payload_rcv_len = 0;
+	bsg_reply->result = ret;
+	job->reply_len = sizeof(uint32_t);
+	bsg_job_done(job, bsg_reply->result,
+		     bsg_reply->reply_payload_rcv_len);
+	return 0;
 }
 
 /**

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261228-fc-bsg-rport-prep-7e389c6befe6

Best regards,
--  
Jiasheng Jiang <jiashengjiangcool@gmail.com>


