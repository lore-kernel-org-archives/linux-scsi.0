Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232540;
	b=EgpiZEFc53NogXF5lXYj/2wuQgr+qkRfICyhXYVBT9i3RPm6SvvEFp7mDq/rRFUOOEIV
	 tFHQmoC6nX+5Re6jE4lVkdSyNKcRedeZyKvl9wT22u1eZ64UaTLJfbJgyZMwDLPgumCm8
	 ndCwO41asvVnfyzgmG5nkwIFt4/UUBJ3Bx0l0p++0tgKMHA390395EHMVURnHbp7cclxJ
	 vSiwNM53V4v4yv2OPx/wY5ghVXmjF5SV+V9UbyPrnDwKIz0opr7l6V6+/BU8wRo4k4t2u
	 /cWu1xdAjusjTSAD9Ai8WOUN71pDUoA+fdgX1UPt55Iaxrv1PlUYJ8Vo1xhUzrsUMEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232540;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	b=2hW3+mCGhZQvc+juz++7c4KpdoDm/XBBEUeC10MT4cKl/s0GQ2LZTouWgWCpIhdidwkE
	 o4UyUsW5wv7ZWrOxrTs2d4cn/y0bkC/U0ExrD3XjctpWVa0qGPoPweOdYXRT3GxJ/wyCI
	 Yr6MjJ3AFPGvhr6nKgJhyGehD5bz9uDXyC+HVfAF/zQYVgp/JZDO6BXY4LtkBsoa8l5V+
	 21bu9EkKwdJQ45ePoOuTZWmtnqk+9Poc1G/TX6iMMJWJpwCvWfnxkvBcKtfc6DyQNT1zN
	 RZGD+JPk0e9NpFH6hxF+Y7P4xawvqiFqm/MIB31NFeP+XrLd+YwDCMUoi8P51/or67Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI+BjaO+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19020606A31A;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI+BjaO+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232539;
	b=1cqrbDHGgj3Hwiztk9gb7VyGAKtifc4hjHuLW2b22ysD5XcjrMuRpdeZlMdp6LMVe6ed
	 L0ppiK/h7JBYokDdJBD11YLkpUVWYjf/BQEoLD67xSS7Mp6CZU6m166eWa21RBsB0C0Fn
	 A40JrVONhF8Fi9zDCbA+sURfLPORvnOhuKvG4C00rjRlpFxL9A2UkdW+l78lIVA1/xHAn
	 VsAr7OGv3jAZ1aKCD36vXMw7WCW5Zn1GrBBcCJEoLcLG/j7RQqBZiqUb/fTFB6NedXS+r
	 WVdEC7ziYC+7bQRfZRy5KjA8fxPEADyPTurDNEAHmSTdW3JYS4WsfiWXKTNSrW1O/bQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	b=fjJeyO8WlgTWzLHHPCYHX4kNeA0KHwYMhJTZfp7ikUkZfgT94edcz2zfIyqmYotcJVlc
	 Ab8BVbklD7CXyASwjkfXdzHxVW/YMSdJJFg73GC85VQSVN6Eu3DaINZODnfhq33YnKy36
	 2dQADOXvQKwQxk7eF3p58D3XrZyG/ZoYXLn/wl2knHr0kptoZCANaM6HRz6JCv61asHuX
	 JZE0b179gMF22NiQol2d3jZEt+BpSyLO0nDQJO7KMDwOtj8qI9eJKmF0yyrBEWxUQQkpO
	 /5EQ+PxEkhS+ghr6l0v3aTVbpjMu6BjJRDIVetOu7bdfRGj7fMBB03OlG/crdgtxRnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03BEA1F00896;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232539;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cI+BjaO+OWyoNxvoQVnOB4f4s4r39F0R8Y20PbuMOLOIdMGOTsoDuU++BlqstxF36
	 72hQhQoyWdxg8OHMOnVD3B72fI2vYtNcEBO/SZrUc/RtjX8FV1igX0yG42CwYRiM4V
	 RzKp+dgb6agtQYQfM/4HtNPdqyp8P5UTpE139QMZLWR+uTKArwiUlUiKAYnmXj+d1X
	 SjTtNnqabeKs82rNTUDmZ/9S9JITzT0aYS5F0Lc5ExvAQR9afMd4prRrvG6RClWstD
	 cOiZdfvCBIWzxIUVOTdHXbFqOfe/n8OG67eJbgg7zBC+zXYtgluk8hDBm50bSzUTvZ
	 TTqlI7P4QUQ1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85B784F545;
	Wed,  2 Dec 2026 17:28:58 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Wed, 02 Dec 2026 11:28:55 -0600
Subject: [PATCH v21 01/13] scsi: ibmvfc: fix IRQ leak and guard deregister
 on channel reg failure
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
Message-Id: <20261202-ibmvfc-fpin-support-v21-1-f678de2c7bb4@linux.ibm.com>
References: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
In-Reply-To: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Tyrel Datwyler <tyreld@linux.ibm.com>, 
 Brian King <brking@linux.vnet.ibm.com>, Brian King <brking@linux.ibm.com>
Cc: linux-scsi@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Dave Marquardt <davemarq@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232537; l=1858;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=PqpeaGjATK20+p1RuPooqclbYqoknJZAm1YZ2mnXXO8=;
 b=Rf7OO9INOLr4kZ/QqEc+9njhn+ExwtxamEbETLUu9ajvNB6LvU9H5Woy+Yrpz7CgnLfY9l4TJ
 IR3fIWJshHYA/9lklr5yimPqqzxW3O73fdgrCppmuJNmjCzziIPY4ON
X-Developer-Key: i=davemarq@linux.ibm.com; a=ed25519;
 pk=vy0/nfobrje6EqZxuyw6a3ZstytG8WK2vf5Y3xtGrEg=
X-Endpoint-Received: by B4 Relay for davemarq@linux.ibm.com/20260216 with
 auth_id=689
X-Original-From: Dave Marquardt <davemarq@linux.ibm.com>
Reply-To: davemarq@linux.ibm.com
Content-Transfer-Encoding: 7bit

From: Dave Marquardt <davemarq@linux.ibm.com>

If request_irq() fails during ibmvfc_register_channel(), the error path
disposes of the IRQ mapping via irq_dispose_mapping() but leaves scrq->irq
populated with the stale virq number. A subsequent call to
ibmvfc_deregister_channel() during teardown or reset cleanup then
unconditionally invokes free_irq() and irq_dispose_mapping() on the stale
IRQ descriptor, triggering kernel warnings.

Fix this by:
1. Explicitly setting scrq->irq to 0 after irq_dispose_mapping() in the
   ibmvfc_register_channel() error path.
2. Guarding free_irq() and irq_dispose_mapping() with a check for scrq->irq
   in ibmvfc_deregister_channel() so unmapped or unregistered queues are
   safely skipped.

Fixes: 39e461fddff0 ("scsi: ibmvfc: Map/request irq and register Sub-CRQ interrupt handler")
Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
Acked-by: Tyrel Datwyler <tyreld@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc-core.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc-core.c b/drivers/scsi/ibmvscsi/ibmvfc-core.c
index 0b154e07299c..7818838669ae 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc-core.c
+++ b/drivers/scsi/ibmvscsi/ibmvfc-core.c
@@ -6435,6 +6435,7 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 	if (rc) {
 		dev_err(dev, "Couldn't register sub-crq[%d] irq\n", index);
 		irq_dispose_mapping(scrq->irq);
+		scrq->irq = 0;
 		goto irq_failed;
 	}
 
@@ -6463,9 +6464,11 @@ static void ibmvfc_deregister_channel(struct ibmvfc_host *vhost,
 
 	ENTER;
 
-	free_irq(scrq->irq, scrq);
-	irq_dispose_mapping(scrq->irq);
-	scrq->irq = 0;
+	if (scrq->irq) {
+		free_irq(scrq->irq, scrq);
+		irq_dispose_mapping(scrq->irq);
+		scrq->irq = 0;
+	}
 
 	do {
 		rc = plpar_hcall_norets(H_FREE_SUB_CRQ, vdev->unit_address,

-- 
2.56.1


