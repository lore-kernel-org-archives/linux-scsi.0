Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024078;
	b=t1mXbyNpRYs2tIIqv1RN/zqDeK8Qbz12yGNjNz4yT58Gy5ezSd4AN+s+HdaVzPURl2Ni
	 K1VAoayuZhBiel7ZVITpvju8Y8gh4ElHUiLsptSkQ1lcxegQV1couDvoRGRxK+v0t+e+d
	 hRjQVdY/O+tdJsHjwIqnik/0yjado5kU0OH6hiN3VsglDzfcgN8osi2CwwZ69wUS3SZlf
	 Y+lzThzvKPJ/HizRhQKcq4euQYqJbNRoB/Xm3k9xdXoq4q/08HrQKSB9HTWx5Q6XeySnW
	 m2ZrUi7l3aNbhnzNZIZNBkDeUUGsXikCHHyewvokq3shssrTd8c/j/xi2uJVrPhiidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024078;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=OayHqxfpl1ENHJaYgcff+3vE3sWao36/sOvZ+OzFoVE=;
	b=HTb5JgvjeNuFnETUd/Uf/9hU59kuEQUOSuspz4+bd83gFcuptyENiFEmq4z7EV8VidW4
	 7WcHneVNpIPZHRTvwIYtknKrPpMcQq66ydpBkdxpSke7YuqsqhagIKMzBudlzA1VyjcRP
	 9pc6MIgGgDwYkC78CSK3bjGrF5q6IEgnPTq93smZapu6E9m+cGVkqABLx8NTfFtkg1gkM
	 XmPZZOQbPk7xucGn2TIbylPSX/alqU0iLPBaX/GhUXgrCTmm8k46lPgi6CVyQ3HZzhot7
	 /6cN9H2FkVsd84HdSlBe8vqoAb7RWHKp0xk+teBpWYvVTLGYBjKfpcfjIZLkuKELhfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kz1Qp6DY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9137606A31C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 07:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9137606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kz1Qp6DY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796024076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OayHqxfpl1ENHJaYgcff+3vE3sWao36/sOvZ+OzFoVE=;
	b=Kz1Qp6DYw/n4yjhHGn0IztBeCDT1FjOKoNDouuGQJe2GJT+b56KyYFoKfSQPxLB6vTnQ3C
	T5Yzy5ZBF+Z7tm3JmfCP5h0hg8FSV2swRuQmblRHWKcDVOsvbo/Se8Fk6cI7ndgVRkuqev
	BGnHQOtLvzQYKMylA9ro32uihPOFIg8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-624-4E-_uC2VNc2i3BRaD7VEeg-1; Mon,
 30 Nov 2026 07:34:21 +0000
X-MC-Unique: 4E-_uC2VNc2i3BRaD7VEeg-1
X-Mimecast-MFC-AGG-ID: 4E-_uC2VNc2i3BRaD7VEeg_1796024060
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8FEA31800495;
	Mon, 30 Nov 2026 07:34:19 +0000 (UTC)
Received: from snishika-thinkpadp16vgen1.tokyo.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D9CAA1956042;
	Mon, 30 Nov 2026 07:34:16 +0000 (UTC)
From: Seiji Nishikawa <snishika@redhat.com>
To: Justin Tee <justin.tee@broadcom.com>,
	Paul Ely <paul.ely@broadcom.com>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Seiji Nishikawa <snishika@redhat.com>
Subject: [PATCH] scsi: lpfc: Put Fabric Controller ndlp initial kref only in UNUSED state
Date: Mon, 30 Nov 2026 16:34:09 +0900
Message-ID: <20261130073409.232816-1-snishika@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

lpfc_dev_loss_tmo_callbk() crashes with a NULL pointer dereference on
the Fabric Controller ndlp (DID xfffffd) when dev_loss_tmo expires 30
seconds after a link down. The ndlp was already freed right after the
link down:

0279 lpfc_nlp_release: ndlp: xXXXXXXXXXXXXXXXX did fffffd refcnt:0 rpi:3
**** lpfc_rport_invalid: Null vport on ndlp xXXXXXXXXXXXXXXXX, DID xfffffd rport xXXXXXXXXXXXXXXXX SID xffffffff
BUG: kernel NULL pointer dereference, address: 0000000000000000
...
RIP: 0010:lpfc_dev_loss_tmo_callbk+0x54/0x5c0 [lpfc]

The ndlp is freed early because it has one reference less than it
should before the link goes down. On a port that does not crash, the
Fabric Controller ndlp has nlp_flag x80000000 and refcnt 3 at rport
unregister:

0211 DSM in event xc on NPort xfffffd in state 6 rpi x3 Data: x80000000 x5
3184 rport unregister xfffffd, rport xXXXXXXXXXXXXXXXX xptflg x2 refcnt 3

On the port that crashes, it has nlp_flag x80010000 and refcnt 2. Bit
x10000 is NLP_DROPPED, which means the initial reference was put:

0211 DSM in event xc on NPort xfffffd in state 6 rpi x3 Data: x80010000 x5
3184 rport unregister xfffffd, rport xXXXXXXXXXXXXXXXX xptflg x2 refcnt 2

Commit 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric
Controller ndlps") added a put of the initial reference of the Fabric
Controller ndlp in lpfc_cmpl_els_disc_cmd():

        if ((cmd == ELS_CMD_SCR || cmd == ELS_CMD_RDF) &&
            !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
            !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
                lpfc_nlp_put(ndlp);

Its commit message says this is for an ndlp that remains in UNUSED
state, but the code does not check the ndlp state. It runs when an ELS
discovery cmd completes with an error and SCSI_XPT_REGD is not set. But
SCSI_XPT_REGD is not set while the REG_LOGIN issued by
lpfc_reg_fab_ctrl_node() has not finished. If the ELS discovery cmd
fails during that time, the initial reference is put on an ndlp that is
in use.

This is not the problem fixed by commit 8dbdaf88f4b9 ("scsi: lpfc:
Update correct ndlp refcnt when rejecting an unsolicited PLOGI"). The
crash happens with and without that commit.

Put the initial reference only when the ndlp is in UNUSED state.

Fixes: 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric Controller ndlps")
Assisted-by: LLM
Signed-off-by: Seiji Nishikawa <snishika@redhat.com>
---
 drivers/scsi/lpfc/lpfc_els.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 804aa7509b69..b1c0e23e6271 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -3491,10 +3491,12 @@ lpfc_cmpl_els_disc_cmd(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 				 ulp_status, ulp_word4);
 
 		/* In the case where the ELS cmd completes with an error and
-		 * the node does not have RPI registered, the node is
-		 * outstanding and should put its initial reference.
+		 * the node is in UNUSED state and not registered with the
+		 * SCSI transport, the node is not in use, so put its initial
+		 * reference.
 		 */
 		if ((cmd == ELS_CMD_SCR || cmd == ELS_CMD_RDF) &&
+		    ndlp->nlp_state == NLP_STE_UNUSED_NODE &&
 		    !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
 		    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
 			lpfc_nlp_put(ndlp);
-- 
2.56.1

