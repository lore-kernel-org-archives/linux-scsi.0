Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232547;
	b=Ns/2cuJE9r0yQrjPvDMAdqkbBMFNrVSjynUTxQhZlBaOUa4395MgFUqHGlEiEkkrQtl1
	 NcZYwBxrux15TkVXkTL2o33+tgFFq5GDP/fPQ86LE3Y3TDcXvugNWP4r+vSCOCtumSns7
	 Zx8ZPz3mxQYmYX1nXpW+H2q031CXYLcE5z1m8ZinzHYzVJE22UwNghH/M47CjKuoP4hE3
	 EItX03YGfS9rfYRkza+saiQsconOYP90Vkvavih45VbCLbdDmRBkFZRML1YszB06g/aKL
	 DmGofANspavN5Eoxs6y7hvgHnJHjm15bOjLsMvqjXYlyMZMSFjqCa5saMGtk+/1rYrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232547;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OFykWNXoR0xowbonHUTjWkHYzNjImDV5PSCRJVbKTBY=;
	b=OWNVoI8cnUuqSKiY51CpQo0kC8ix8lAUoDG+iQm4MgM9DbTOFemakNbt258elPGTcMjz
	 LyWil6y3cBIfW+mMs/g2WKyLfMXgfraEPv7Qz4lcayIYYq3KMrO3zB9H4JeVQa6KE8K7m
	 aHBCpEEzm+KHxeHFOtZy4a5GDFAZF9Qav+C69Gr+eOh7A/o8WokF18Ne507aAFWwZvOg7
	 KkIusex22zkj0NR4c6AZ52jE8KcmsvUmIFWlf/PVg/PGgwHXyjMigPB7BIOAv7uneKmK/
	 vLdZ4ABFCDJ8Y87NLJ9Qxu3mGD0oQlKkEfNi03/yL+sEdx+ma/uLzv9CC+B0hv7Qalg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNFT0LaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52417606A69B;
	Wed,  2 Dec 2026 17:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNFT0LaX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232547;
	b=roNunAQyxLmRS3OuCWd1+C5DxcJBUCUOXjJzsStFNwHJlpmZHebGiAgJ75MCjRxNmejX
	 yxFOFD+HjdmbncaJ0hDdmyby25FYfOVetpa674uxroBekuAc+JbX5DDVRG3tgBKOJqRFx
	 hMpLGEQVjGEgpfRmaaHlBF9npIAUUCoiXdPNU3DlD6hNKxv87ifqvsO3P01sqSPE2otXk
	 CrFoqGh1Di50cB5ZBLls8Gy3kphKo5HdqKEmgy+I8qih7pATWRrEGx85HY9c9Dm1s/kEA
	 Fr6FzV5DgZUTETE84j+LRfscYo7urgLffYlsFVi0p4LWAe07ft4SjCiQxTSkpMe2Atw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232547;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OFykWNXoR0xowbonHUTjWkHYzNjImDV5PSCRJVbKTBY=;
	b=PWNP+rl60WS2YY2iVvPOfkxsUItACt1MS+icFJL5ZIAK7TOoSth90klMByvG9ZNCT5qG
	 3DmKe30Q3T4odCtWfYWx6yrOU/p5stEphdpa+hQK2fQU2adf0VKMQk0XIFSwKmmcS8HUs
	 d3p1PLAPkGQ29K9DzQ+9WNycFWqfnbOq1Lo3DdP7IWHlhaZF4NywexRTtBX17znwVLhUM
	 fw0IKuY6+hCHvqgkh2eRpghTq3nQCc2AKQAiRYOcNAiiJBmHJuQwEVrqzTw9WDwRV7TMQ
	 F/wWhfsCVlqLSobDdsbFxXCSuMx/5PFD6V/n5QH0uAzJbz3BHx6ljGk2oE6rvGDDbEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18C4A1F008A0;
	Wed,  2 Dec 2026 17:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232546;
	bh=OFykWNXoR0xowbonHUTjWkHYzNjImDV5PSCRJVbKTBY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nNFT0LaXsPMHzl45fjPU4y1I/ULwv1Ll0+Tf0xc9jR6VDI0gD8vyVEi0C6uz/qQrL
	 W20W2PszWzJU7HtZ/4t0+gKgqc0+vqq1qupwlYojWBbjDTFS2/wezedk1icNG3Y6Fb
	 Y3XYGh5qH7NXyB5YfuQlFLGqvfqsOjmtfA5NQX/1Tr6MGq9hCRULKzzOKFb1te4kD8
	 FfWRZxr0YRwuNh4H42gZV3/wIutbnTDQWpXwUdWxsX5uZcrsq4tk8B2XdkbnON5E+P
	 rHavkICTAr1kI234QIzadHyDLadkXIOsmfai5ocJEYUiCmbLnTstp1dWwPNprkoJHJ
	 CNA23aeQuMOIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80B9F4F56B;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Wed, 02 Dec 2026 11:29:01 -0600
Subject: [PATCH v21 07/13] scsi: ibmvfc: add NOOP command support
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
Message-Id: <20261202-ibmvfc-fpin-support-v21-7-f678de2c7bb4@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232537; l=4964;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=LnEyUGO2BjT9LfyE1wdcTKE18GxtKfNuL4n39GgQfuY=;
 b=Dtv/ZTi8ZHYcaZYTza6gxLEUR/dU18fqPIa5mRP+3Qzua+AcF99LOc2zpZA/JagoX18bmxuYS
 Wga4sGZk1qIAyuicsLjKJy0k2rOFvwsvaktDtM7hnFfCl/nD4SKnKbU
X-Developer-Key: i=davemarq@linux.ibm.com; a=ed25519;
 pk=vy0/nfobrje6EqZxuyw6a3ZstytG8WK2vf5Y3xtGrEg=
X-Endpoint-Received: by B4 Relay for davemarq@linux.ibm.com/20260216 with
 auth_id=689
X-Original-From: Dave Marquardt <davemarq@linux.ibm.com>
Reply-To: davemarq@linux.ibm.com
Content-Transfer-Encoding: 7bit

From: Dave Marquardt <davemarq@linux.ibm.com>

Add support for handling IBMVFC_NOOP format CRQ messages from the
VIOS partner.

Advertise the client's ability to handle NOOP commands by setting the
IBMVFC_CAN_USE_NOOP_CMD capability in ibmvfc_set_login_info().

Handle and ignore IBMVFC_NOOP format messages in both ibmvfc_handle_crq()
and ibmvfc_handle_scrq(). In both handlers, log a rate-limited error if a
NOOP is received while in the IBMVFC_ACTIVE state without the partner
having advertised IBMVFC_SUPPORT_NOOP_CMD.

In ibmvfc_handle_scrq(), also fix a typo ("Got and invalid" -> "Got an
invalid"), add a missing return on invalid message types, and guard
against null event pointers before processing CRQ responses.

Change ibmvfc_handle_scrq() to take a struct ibmvfc_queue *scrq
parameter instead of struct ibmvfc_host *vhost, deriving vhost from
scrq->vhost internally. Use &scrq->evt_pool for event validation instead
of &evt->queue->evt_pool, avoiding a potential wild pointer dereference
if crq->ioba contains a non-zero garbage token before ibmvfc_valid_event()
has a chance to validate it.

Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
Acked-by: Tyrel Datwyler <tyreld@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc-core.c | 36 ++++++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc-core.c b/drivers/scsi/ibmvscsi/ibmvfc-core.c
index e797ffb4665e..ea3bfc010270 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc-core.c
+++ b/drivers/scsi/ibmvscsi/ibmvfc-core.c
@@ -1580,7 +1580,9 @@ static void ibmvfc_set_login_info(struct ibmvfc_host *vhost)
 		login_info->flags |= cpu_to_be16(IBMVFC_CLIENT_MIGRATED);
 
 	login_info->max_cmds = cpu_to_be32(max_cmds);
-	login_info->capabilities = cpu_to_be64(IBMVFC_CAN_MIGRATE | IBMVFC_CAN_SEND_VF_WWPN);
+	login_info->capabilities =
+		cpu_to_be64(IBMVFC_CAN_MIGRATE | IBMVFC_CAN_SEND_VF_WWPN |
+			    IBMVFC_CAN_USE_NOOP_CMD);
 
 	if (vhost->mq_enabled || vhost->using_channels) {
 		login_info->capabilities |= cpu_to_be64(IBMVFC_CAN_USE_CHANNELS);
@@ -3729,6 +3731,14 @@ static void ibmvfc_handle_crq(struct ibmvfc_crq *crq, struct ibmvfc_host *vhost,
 	if (crq->format == IBMVFC_ASYNC_EVENT)
 		return;
 
+	if (crq->format == IBMVFC_NOOP) {
+		if (vhost->state == IBMVFC_ACTIVE &&
+		    !ibmvfc_check_caps(vhost, IBMVFC_SUPPORT_NOOP_CMD))
+			dev_err_ratelimited(vhost->dev,
+					    "Received unexpected NOOP command from partner\n");
+		return;
+	}
+
 	/* The only kind of payload CRQs we should get are responses to
 	 * things we send. Make sure this response is to something we
 	 * actually sent
@@ -4248,9 +4258,10 @@ static int ibmvfc_toggle_scrq_irq(struct ibmvfc_queue *scrq, int enable)
 	return rc;
 }
 
-static void ibmvfc_handle_scrq(struct ibmvfc_crq *crq, struct ibmvfc_host *vhost,
+static void ibmvfc_handle_scrq(struct ibmvfc_crq *crq, struct ibmvfc_queue *scrq,
 			       struct list_head *evt_doneq)
 {
+	struct ibmvfc_host *vhost = scrq->vhost;
 	struct ibmvfc_event *evt = (struct ibmvfc_event *)be64_to_cpu(crq->ioba);
 
 	switch (crq->valid) {
@@ -4259,7 +4270,20 @@ static void ibmvfc_handle_scrq(struct ibmvfc_crq *crq, struct ibmvfc_host *vhost
 	case IBMVFC_CRQ_XPORT_EVENT:
 		return;
 	default:
-		dev_err(vhost->dev, "Got and invalid message type 0x%02x\n", crq->valid);
+		dev_err(vhost->dev, "Got an invalid message type 0x%02x\n", crq->valid);
+		return;
+	}
+
+	if (crq->format == IBMVFC_NOOP) {
+		if (vhost->state == IBMVFC_ACTIVE &&
+		    !ibmvfc_check_caps(vhost, IBMVFC_SUPPORT_NOOP_CMD))
+			dev_err_ratelimited(vhost->dev,
+					    "Received unexpected NOOP command from partner\n");
+		return;
+	}
+
+	if (unlikely(!evt)) {
+		dev_err(vhost->dev, "Received null event\n");
 		return;
 	}
 
@@ -4267,7 +4291,7 @@ static void ibmvfc_handle_scrq(struct ibmvfc_crq *crq, struct ibmvfc_host *vhost
 	 * things we send. Make sure this response is to something we
 	 * actually sent
 	 */
-	if (unlikely(!ibmvfc_valid_event(&evt->queue->evt_pool, evt))) {
+	if (unlikely(!ibmvfc_valid_event(&scrq->evt_pool, evt))) {
 		dev_err(vhost->dev, "Returned correlation_token 0x%08llx is invalid!\n",
 			crq->ioba);
 		return;
@@ -4310,7 +4334,7 @@ static void ibmvfc_drain_sub_crq(struct ibmvfc_queue *scrq)
 	spin_lock_irqsave(scrq->q_lock, flags);
 	while (!done) {
 		while ((crq = ibmvfc_next_scrq(scrq)) != NULL) {
-			ibmvfc_handle_scrq(crq, scrq->vhost, &evt_doneq);
+			ibmvfc_handle_scrq(crq, scrq, &evt_doneq);
 			crq->valid = 0;
 			wmb();
 		}
@@ -4318,7 +4342,7 @@ static void ibmvfc_drain_sub_crq(struct ibmvfc_queue *scrq)
 		ibmvfc_toggle_scrq_irq(scrq, 1);
 		if ((crq = ibmvfc_next_scrq(scrq)) != NULL) {
 			ibmvfc_toggle_scrq_irq(scrq, 0);
-			ibmvfc_handle_scrq(crq, scrq->vhost, &evt_doneq);
+			ibmvfc_handle_scrq(crq, scrq, &evt_doneq);
 			crq->valid = 0;
 			wmb();
 		} else

-- 
2.56.1


