Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072421;
	b=pHxfYft40vXJL6DH4ceWnmE9rMo4bTvSaT+XPdJ+EXNen8SDDDI+d3bsmqNy8G1ldZK1
	 b9AQV+3BW3U2+DftcxYtTIl2D5erj/Sds7qgj57t7mhj5UZJNduDMDPi86CypIbPPQ6DJ
	 3vGoYtWZfcbYRmmT1+GKeWfGlFQhg4MvAiP2wzv/XCqf5ANLtkgREBPdBWkGiSPKvCzR/
	 /eo2LvukuRllRiTnzpkjJ9Zv9USPWe3mcVaOUwgO7/5CFZ3kvBve81fhvDu3fPNlVFSfL
	 cTv4G2q/Uq2WTETwbRJP31YnTtGyAAbDygpyoYHWlNkvOvUcxU3BdG6FiRz0GwIzS+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072421;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h44QlF6ZFSLt54Cw1JVGiqOhGRt9w3+sNjcH7qwlL40=;
	b=b5/rXg3QDpdahPQM3kV3pY4KGkKV0xKRwFcvk/lYybustnrqicayDHDbKkB5Qpr7xYq4
	 Xmui8oQeixh+0nyJLkeUtcApqSQ5FmizOvbtOQUHZ3C7vPSqBbQcr9xfhQytTN80hDL4+
	 rMtjH9lpUdxUloUPVCO1Pm9+Q0Gk2IB6zJCK5tyyA6fmc2H5olFTepwa5KFehZVEYztYA
	 /LMdSyHW/Q5cGjRRZQRfRkLRFY2WHa8GkXnCJdFPE8xFJvk5ZnaqEXD6QJi8laq1MH3Ca
	 zCMXmVKd/7f112qt7zRiRuMaTRmkjbbebMHUfMA3Uh3jEBg+j25PLbhhYBPRpcg8LeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvulFIk+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BF9606A339;
	Mon, 30 Nov 2026 21:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvulFIk+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796072421;
	b=IMcXXOgff85lK751mjvLfZxxTa5wQLgrc4VNUlipvudENT9IGKp+8tCSkQTbbTBbk3Pm
	 WotuBduhYW0G5b77O7rvowei+n+ITD3YmgLi0j/9uXyLOzGpAWQM8B7y2mJYgSSDZsDIn
	 e37+zGz/yEwqmgThvwGIgGHY0Up0Nd4FAqPMCaDJZyKb7oCWSeKC+cG3MuhKxsCURfAyE
	 aQP6pU6vNFL5OpJIl3cARclqp0HACzrmJ2U8GVzRb1pcLswQ025sKTjEe+bJ4PIP4n3GE
	 VqbkA9mILUuQF899dCVt0ykXAGZkGbqGv1HjRtKyuzpwo0COGh4KAKBpAn/pKVoIF2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796072421;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h44QlF6ZFSLt54Cw1JVGiqOhGRt9w3+sNjcH7qwlL40=;
	b=P6n7kN0mqwFTpVgTrT/OgGK8EeJAvxiRWBd9NgAOPQjYyYtiyUc3oNTK3BYsohwyi9yA
	 HKtjgM+MvTecD9aIIr4C3jxoOwIv1/2ZMoRrDG838s5Pqd8/Ev6e5toyE7lYHn/rCP19g
	 NptVDcSzXrIbC4e00L4j+edwudWy0ctVG/WKXOQ3iHCfQu90joKWDCOsHmUSDiVhQRr2R
	 G9ryeT3r4prmRsSf+C8hWzqlGfLGJuV4Hl1HnkVUb0mS1ikg/jXyKmG5xxTRhe6tCnHgU
	 XiWiTVZfWuwaVTZ2DEMj2VlLb4BtQsMRROIjIqH3trQ7dklHLNQDYKFp/nS6V/Up0qA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 358C61F0089B;
	Mon, 30 Nov 2026 21:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072421;
	bh=h44QlF6ZFSLt54Cw1JVGiqOhGRt9w3+sNjcH7qwlL40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fvulFIk+OMS88hWFv/9eYWlzq1u+psth6GBToNSVIVJlx2axK4jlMv9qSbIRvgAvC
	 bGLscY7fI1HNHVTxsB5SnaXwdIWvlNjAuWVHoIzvlYN0SNTFaNZMRlE4BEI3vIsbur
	 shtb4OHDj2YvrtZF3dWK2LWyMMExncSFFDBlQPZIu+dq4EUlzbWbaRh5gFXUKzcApH
	 +qKvTsD8vOlyj695+8PiUU6IWCHPxfVApRmSrb1mKg7B4yD0SwMOY3mu6bITUEqGPX
	 klwpB8rmUn47J4fO9CormlkN+X+SV4R0w6so5GXY5rDU1maEUIArMC3bH3tf/pX2zx
	 bVK2i8xxXDXCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE2684E9FE;
	Mon, 30 Nov 2026 21:00:04 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Mon, 30 Nov 2026 15:00:05 -0600
Subject: [PATCH v20 04/13] scsi: ibmvfc: fix stale rc and IRQ mapping leak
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
Message-Id: <20261130-ibmvfc-fpin-support-v20-4-50beb6e4b62a@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796072403; l=1968;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=sTJyPHJfs/bQRnn+2XyQ7Vx6ZuZqFlLSLwCrzeGUCTM=;
 b=bCPzRALs/xIS73IieTqvdGsq2JzBbZAxqVBY+Q8Nla2LT3exEo0nN1MBJ8/zYD+39PNpn0zJO
 +LfdCT3ZR+DC8E8cA1C9BI4rOcMM8tS+C5oejPdhsfJ8d+qmRKLF4HI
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


