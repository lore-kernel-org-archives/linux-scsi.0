Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727042;
	b=Kk6yQ2K9pvlmOsWbDKryecwFns2r0UYuzW1kgqm7vgn3drsRz8VNs/GwsQOhT1I1zO98
	 ikedByd6eqw7ds/Fv7q7JwVJ9Ysb6LDEbCLbLv9DdX3tH7FqhEvN/yxP3Dl7OG3VI7UnK
	 ng0iIBLSfd4FVXZozOl0KiC8yGCDp4hNgZ8NzgaZnX5YtVDLRn6F0FCnS2KLOa92uiAyR
	 xq0pW7wvX6QUxGLJEC9K+KiQNCYxmlzfI0NB1lFdZh/mfVdkW6x1kDpp1Rs7c9tod5zR+
	 M7q7pBSOvfH8iC3s0qj5FUbOmgUIsWNv7SsZCyO+G4KK9GJD4mDD/52oCmcn4n3wA1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727042;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=F2Lr8Tci2tQikMOn97svBVJsaY4hKLpJGPbj/wIMsZA=;
	b=c5ECieWhB+fw7f8uU7s5Tmll9wZEpOye3nNo9885HjjQ55Q/uohaSKeA88Ac0HNXo6k6
	 FZrh3lU4alBRDuaFT1dKDm8XV07NoUPga0qxZX6T5nS8GT74ymyJk93GCyLqLDWQiODzx
	 gktoGqUgKfnK++7OglEXC79az9AgqZXuhLDjlVjXesz5zZwypZyvMUCmABbWJHOvI0B5/
	 Ja0eDoZEuZn2n+tqP5U12A4tZp+gQbkU1S3A4pWnpF9wToG67iXXhhH+yGrpEDSGJkCIz
	 lMACm4d8GW1BfbfPpR+0su2Uh8e8eOSMpm6SEKarCZ1rIZteaaFMvXF27u24xfpraMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gajxBF+I;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A782C606A32F;
	Tue,  8 Dec 2026 10:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A782C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gajxBF+I
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7027bc3a4;
	Tue, 8 Dec 2026 18:50:37 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linux-scsi@vger.kernel.org,
	sathya.prakash@broadcom.com,
	sreekanth.reddy@broadcom.com,
	suganath-prabu.subramani@broadcom.com,
	ranjan.kumar@broadcom.com
Cc: mkp@kernel.org,
	James.Bottomley@HansenPartnership.com,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scsi: mpt3sas: Fix potential SAS port leak on registration failure
Date: Tue,  8 Dec 2026 18:50:33 +0800
Message-ID: <20261208105033.2810359-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208105033.2810359-1-liguangshuo@mail.sdu.edu.cn>
References: <20261208105033.2810359-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25546dd8603a1kunmfd553d0815f6e8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGBlNVhgZShpIH09LT0xNH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gajxBF+IYMHaXVEq6GAPqUW7uGe0FKBLV/ji4z6ALmBMymCTMGK1KPmgOgjbYqMX7FLR8SFZwu+6YsUsaL3GHMmDAjXmvFCsf6u15k2FM+FdSDee1taRlelMxu+s2r/lZSGnwnxl18WjHF2oQaSRZzom1pBG8xGnqdcJScOwwLA=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=F2Lr8Tci2tQikMOn97svBVJsaY4hKLpJGPbj/wIMsZA=;
	h=date:mime-version:subject:message-id:from;

If sas_port_add() fails, out_fail frees only the driver wrapper.
Free the transport port and its parent reference when allocation
succeeded but registration failed.

This issue was found by our static analysis tool under development.

Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB SAS")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/scsi/mpt3sas/mpt3sas_transport.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_transport.c b/drivers/scsi/mpt3sas/mpt3sas_transport.c
index e74a526efa8d..2298ce76def2 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_transport.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_transport.c
@@ -783,7 +783,9 @@ mpt3sas_transport_port_add(struct MPT3SAS_ADAPTER *ioc, u16 handle,
 		goto out_fail;
 	}
 	port = sas_port_alloc_num(sas_node->parent_dev);
-	if (!port || (sas_port_add(port))) {
+	if (!port || sas_port_add(port)) {
+		if (port)
+			sas_port_free(port);
 		ioc_err(ioc, "failure at %s:%d/%s()!\n",
 			__FILE__, __LINE__, __func__);
 		goto out_fail;
