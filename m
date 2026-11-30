Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072407;
	b=HM0OjkrhSAprZkbocZOelNqw05cUyyguVrjYxQyCLhaPNNAF4hjdzln2TUyQbAwO7wIb
	 Klp81fNSicOvMZw2zR/CDtVOKCveMChXnzgiius8tn3CqQPpHUR1EQCw6pAmL2WKiMP3l
	 kikRnCzwKfQIul+ESkN+MwPfS/M/kq+BFD8xJnmqqnWskekNOm11VT7VnMLJoARC7UNYH
	 yTutO2QBqpu6erPVNbwylhGSuxT1s8jQCbJlaUifpyc1bG4V3Ldesk56LOPzjhOJdt1oy
	 c/A2VfJbWbN+i2bqDrr+ay/pQjHO3qeIfLTdOifJOPMc5RV8vwsJwzS+7TsZyDJ+2Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072407;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	b=n/xC6eENIb0klOiU/Ac4Ke2izEAe1h6stCe7Q2CCkUW7nXjXB17/rplWNGmkab/zFRPX
	 EO4loIv21xwnp326HOcbLvtQ11UIhUe7/OuaoeNnRzEx18iVIYS+QMQiJlykJB9ohia+l
	 VcZeVyg9xAgaQRS1SkEE6IHEi7CAMNzAgea4uCw35Hl7ko19TO/q1HKfO5yYqnx8nph5v
	 3UpIKYcMJfww8tZ/OaunN41NHmI2f3YFTfz0wRVJEy9UNQ5y39PXyHcIYv/dnKCKxWtCY
	 sHE26XlTsXyHPNxmd22pbdMOrZibOGY0utVxXQXJmkRjK1pWGHPrZMyBAheNNxuvsbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XY5/4zBw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A311606A327;
	Mon, 30 Nov 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XY5/4zBw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796072407;
	b=WppvVFyPB8Pc955hj3Cy4rqdBcxAU7ythwZYf403z4FVKSnshY7eTpfCnuzCZBDqGWWq
	 gRgJDqrjihGfRKm5Z9I3rRzIm34IVpTqWiQCKBvY759BZB8C2MTDzh1FnlDyiQGGG6kyr
	 nq0OP3BmUJfhBV5TqylZ5WNtdHJuuhy3z7zKR8kUMOliwzRkgv4BJM+3gpRyNPXLSrSfj
	 qym5hrFjI8hCaI/Fd+D+ZXlLo49uCcizq/aArg2Ntj8DJXuzCSYqsuixbBfjWsJNb2Pu3
	 ucw4qZbYWxVA9k48+elHpbCzaGZxMy8D+l2GkumqJvBJCpGqCDTfHwnqQq6rxwnNa0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796072407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	b=cAxOtFxdD9RtdNavfkPz/S3ZcLefoZKgctMkp8J6iJt2BnRwVe8qamw/BHLHIN+tIlYE
	 ZK2q4/pxnXS5JX7hO3sOUoZ36csJZbDxwLho+J4d8qHLtwhKegIbYnq0wICuoNY+V7Pfx
	 DARk8PJ06TkuQxitz8MzkGxsHh8LzRqKYpYGUxT52TGkxAkyB8o1XwpI2PY1YPma86AwM
	 owpVjG9Hvjfh8IIHxcNP18fsTSOwF1UmaY3zjiADtnmcGfX1CZhn3rBLuscKGA6sAVXtP
	 OhlkalZuZKu4V+T2iRRDOpMU1laFz9PDWCqxQ9aE0RxHCKEC/Q4pmh2pC4Jr/sz3Iug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFBFF1F00896;
	Mon, 30 Nov 2026 21:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072406;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XY5/4zBwg5iQWCpSyVjy33i4pmYvHOhJrRb9pKtpapQzy2S7m2uGZGtJTopmU05Au
	 tWBA5Rft16ld+Kc//Z9NW+I4YOGi/oYiJPWf+m6XjCQrUmt8EK9+OCi6ahvwBocWco
	 uC7M8Y/R5bcLqpGifQv47NEAf9YR7aR7Gvgon7bieXrLgoeYwdbl2tgpMKr/tTXlfJ
	 6CwFj9BaDKSKJuuDyvz/0xB5mO6WdqmwOVUfEAgcXw5hTlOpH4CBfJCbbwUADSOfi0
	 +84cTuHHExZxgLMlI6vP3tPkDL17NHESX0e79zn4B6KLIGEKUtfs1kalQvismwOXSb
	 vVPqp/ZK/gCvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 46F634E9ED;
	Mon, 30 Nov 2026 21:00:04 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Mon, 30 Nov 2026 15:00:02 -0600
Subject: [PATCH v20 01/13] scsi: ibmvfc: fix IRQ leak and guard deregister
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
Message-Id: <20261130-ibmvfc-fpin-support-v20-1-50beb6e4b62a@linux.ibm.com>
References: <20261130-ibmvfc-fpin-support-v20-0-50beb6e4b62a@linux.ibm.com>
In-Reply-To: <20261130-ibmvfc-fpin-support-v20-0-50beb6e4b62a@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796072403; l=1858;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=PqpeaGjATK20+p1RuPooqclbYqoknJZAm1YZ2mnXXO8=;
 b=0I/y6cGFEaLtLcbFP4HqrHcuihVm6t24cqJM0oQLc1I1YIS3Y8YU350YEmpEIjVnoTiJeEkqt
 zZzEzwQiOtOAVlpdXeTpZJZ4AsfpLH4vVBpr1qbPS857augYEBXo0MV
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


