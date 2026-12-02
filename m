Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232540;
	b=U5ZtRT/ap038jLe50FuLXcfQZaFjAQJ+OhP1uQMvtp5/m82UT8N74f+hqXgWu37zXUlY
	 VexRlOFiVbmA+tROb602FhiVETVKkYNjMrp26YGA1i7/9G6neVJIQgHo6hE3/IsGjpI0N
	 IB+SmTmzTDCrAqGxnutiDwQmAR94WDAI3mp+1lhcE8ojh9xTMYoazLjhCj7+Aen8w1RVI
	 t/N9a1tWmS2bTOnN2WdkvsNWlmfx8CD54btNoK6B68O94CK3eWPQ4neIrkP2HfRLDsDTb
	 EwpM55hOKzt5n7PNR3Dz4uK73hJ6e8RYVvBUgp6lVKcg1VB1Uln1+RP7jtlBNDTDvCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232540;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h44QlF6ZFSLt54Cw1JVGiqOhGRt9w3+sNjcH7qwlL40=;
	b=q6dxutGLe9KSaD3ND1hYBDUK+grLtc4u0mJ+HgytPk46eGJUtcCpTRxLmV2fPJU6qKUt
	 moXalQAdejtgRTvIpDdkJNgKXi2mLYrrbQucu99es9sU7nTWKS/Ivq1aNPStz6zvu5tq3
	 jpSdkLgKofgPAHGQUS/GkW/GXW9Xn/Ntp7Je52D9/vA9uUyLHs3nK35mtEg6Ic9bfS+Qq
	 5KIjd2PTmosQM6/2Q9fTylZRen8ZQFzJR5AKS6b3F0zoFMkmPcL7CNO7brgGrQSBmZ22S
	 rJTTral/a4qOtptQs/uEjECQ2dP/37ihzJzA92gZhiSIDYpHyl4+OYLTJilhNwD7/jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jt+XQtU7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA465606A325;
	Wed,  2 Dec 2026 17:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jt+XQtU7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232540;
	b=woy+nWO6evGUJrGSzXSl54plivnimLosd2C/NPh9nb0zi2iCNoVMX4ClqjuKDNnhHTZA
	 lQOToWtW8/slTz/4HlTyalOeDdqFKyrxbQVf7VsC9pMqIjjLjlZ9CP8NedAQnIcc6ZUWv
	 JlkIOO9QxOqVz6gvSpPlgFtWbbus4N7Cc73h2QF0hYX1YNhx5fq63lxZKex0y42PunlRe
	 KMc4nPZW2tlyHc1ThwFEVkj/Z+xbi4CKQLYgftQcFj6iHtbO8/8pTsWRAR8cJ88Ga7vvY
	 dB+Mfib5KUfDuKSYgHE+gQFMKVKK51fYeVWru40Q0UAZ/PeC97kHCWdGrmwuMLx+zKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232540;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h44QlF6ZFSLt54Cw1JVGiqOhGRt9w3+sNjcH7qwlL40=;
	b=x80zau6aA17naRi8ujqUxBgvH7UJX0yZcFf6DZudHotBKafbY3ugVVCs6m5fh7q+nsWM
	 ir0aYUlZos7y21beeDX5m9t5GoW9DbghzGLwsVYEwHLxzGkIuJixzK7C6m0GkrTcCctuY
	 aWPquk9b3NY2iBHfy/RcS2cySfARWLUs6dVRxUMPwuQzbKsMzIcywkCe1YJObA0RLW79w
	 xDg+PK4Ik4FdUB0bdGOTcX0vxF47c9i/kR0sfoZBLEh9moPFU7xyu5loHQ6V/MEi8tH90
	 uiGfb47qLw8JLEAQCjn0GiIxbiezCTbn3ImBaswbn4wMScezZZj/VNQDokMxPU4omag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 798F21F0089A;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232540;
	bh=h44QlF6ZFSLt54Cw1JVGiqOhGRt9w3+sNjcH7qwlL40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jt+XQtU7tEfq2OkrfOou9n2BLj/OfmjyeslkXLq+F5Br7NmDOJLt4qBMzELCce8dQ
	 Kx3DUvGFcYzh7yki0yncV4LqMNA0WtOHKjeqqJn94meqNusZtZKznVQeln0T7KRphv
	 kdRl01mjRiv2gKDu+wjaJeiiN6eF36u8FJwzWs8n1hzqrkUfw5ytRY6euIOxlGW8eR
	 9V2qsiiaasNCO9dqULFzXGUAqalGjEP5vB79Yy+cR5Qb5Lz03Bmo4scYAW/l/BtGR+
	 b/32hFKgg+rUsuLYUrH14JjzFcKJBZQlCbMcRrahVYOWlHEO0kVTavH32mfIw/jxCt
	 FZD+oUlFPkXkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06E584F55F;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Wed, 02 Dec 2026 11:28:58 -0600
Subject: [PATCH v21 04/13] scsi: ibmvfc: fix stale rc and IRQ mapping leak
 in ibmvfc_register_channel()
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
Message-Id: <20261202-ibmvfc-fpin-support-v21-4-f678de2c7bb4@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232537; l=1968;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=sTJyPHJfs/bQRnn+2XyQ7Vx6ZuZqFlLSLwCrzeGUCTM=;
 b=q0AmAoGB6EAH3RThnLRneR7evmnXmvJfdshrxdYw3yvf4HsdOcg+w1kbHdznYFt0vnSYiAQSh
 p/2DJ/O2+iEB6g8w+JxmvdyuAUefkQvi2H9ow2FdgVOFSI3SX3duLv+
X-Developer-Key: i=davemarq@linux.ibm.com; a=ed25519;
 pk=vy0/nfobrje6EqZxuyw6a3ZstytG8WK2vf5Y3xtGrEg=
X-Endpoint-Received: by B4 Relay for davemarq@linux.ibm.com/20260216 with
 auth_id=689
X-Original-From: Dave Marquardt <davemarq@linux.ibm.com>
Reply-To: davemarq@linux.ibm.com
Content-Transfer-Encoding: 7bit

From: Dave Marquardt <davemarq@linux.ibm.com>

The default: case of the protocol switch in ibmvfc_register_channel()
jumps to irq_failed without setting rc, leaving a stale value from
h_reg_sub_crq() (0 or H_CLOSED) that the caller sees as success even
though the sub-CRQ was just freed. The mapping created by
irq_create_mapping() is also never disposed, leaving scrq->irq non-zero.

Set rc = -EINVAL in the default: case. Introduce an irq_mapping_failed:
label that calls irq_dispose_mapping() and clears scrq->irq before
falling through to irq_failed, and jump to it from both the default:
case and the request_irq() failure path, eliminating the duplicate
inline dispose/clear in the latter.

Fixes: eb85f1d76aac ("scsi: ibmvfc: Add protocol field to ibmvfc_channels")
Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc-core.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc-core.c b/drivers/scsi/ibmvscsi/ibmvfc-core.c
index 65829c3d2eea..77c685f6f959 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc-core.c
+++ b/drivers/scsi/ibmvscsi/ibmvfc-core.c
@@ -6429,16 +6429,15 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 	default:
 		dev_err(dev, "Unknown channel protocol (%d)\n",
 			channels->protocol);
-		goto irq_failed;
+		rc = -EINVAL;
+		goto irq_mapping_failed;
 	}
 
 	rc = request_irq(scrq->irq, scrq->handler, 0, scrq->name, scrq);
 
 	if (rc) {
 		dev_err(dev, "Couldn't register sub-crq[%d] irq\n", index);
-		irq_dispose_mapping(scrq->irq);
-		scrq->irq = 0;
-		goto irq_failed;
+		goto irq_mapping_failed;
 	}
 
 	scrq->hwq_id = index;
@@ -6446,6 +6445,9 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 	LEAVE;
 	return 0;
 
+irq_mapping_failed:
+	irq_dispose_mapping(scrq->irq);
+	scrq->irq = 0;
 irq_failed:
 	do {
 		hcall_rc = plpar_hcall_norets(H_FREE_SUB_CRQ, vdev->unit_address, scrq->cookie);

-- 
2.56.1


