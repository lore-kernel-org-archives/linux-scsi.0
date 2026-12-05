Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478677;
	b=LoTMfHDSLN5+c+TK8zD1YfGn5FjRoae372gkEa3ki3wVW/0PIiRIbioS+UCkk4/P1VGC
	 XjRNDhnT9UXjMhtZTFaW1WD8/fYVCEUvuyu5pTBAoyxjeamTNZAcMnfq1Wfz6RdQYA6Q+
	 O2saePLGJFvXbc75jjyrIjk4flY1GrN5zYgK6REz77/26wxXu/Uz/H1w9O7HL7376L4kK
	 QDtjyGqHawGYnVZjQKB8QjOB7qMoU6RGZaU4mYypkjxAsejwRGAPry30RUaqpsdDzktUN
	 GNW6m9/7h3pTdoNbbp/6dfWKC9gTXh7DF/y7BwAorkQv8CDyNN0DzqNoNPpvGdJPhlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478677;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=pr4OJk+3F/60RRLEwA7tFGioy52HDZIkw4zDVh9A99w=;
	b=xhcJ7MURgQgPmaPbE/C+sh83d5wvgvT/PZOxsZkvugS8jM/Q+X3+Tlz6iQrGel9xD3Ds
	 LWWsNu7+FIOmjTXt39G00bfTbzuoRWL38Ev5WFCkbHL89wMRXZVqwsr34tMZTW0EMUb+i
	 pMp/8D8e+Uv8bAPfXuNcPNWRmIkTQnPc6HUROvFEz7Lt4wVp9mR64jMcFUtkViPi3Yalm
	 /WuyJGofZgKX/40vawRKqUGIFsGT3uCh4cnJSVda01A/8wBfkpdynJKOSXMofgC0yCWbE
	 ZNhhMdk9XmmG7Js4e5KhRfJOQ0oTJUPVau94tFVvE1Dcd6MwCLfiRb6TqrZBmeY2kWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="Em8Os5R/";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DD8606A322;
	Sat,  5 Dec 2026 13:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DD8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Em8Os5R/
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fd618d32;
	Sat, 5 Dec 2026 21:51:03 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: justin.tee@broadcom.com
Cc: paul.ely@broadcom.com,
	james.bottomley@hansenpartnership.com,
	mkp@kernel.org,
	jsmart2021@gmail.com,
	dick.kennedy@broadcom.com,
	hare@suse.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: lpfc: Fix potential target context leaks on setup failure
Date: Sat,  5 Dec 2026 21:51:00 +0800
Message-ID: <20261205135100.2442902-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa24678fa5e03a1kunm67cb3af08eaec
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTk1PVkhDQkNKTRhMHUhOTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Em8Os5R/vDXOkBvHCjuEHX7tJwESjPnoSEX0gf9uQBEwYQIMsyu69VJbfsG6xFp3weoE8HUxaQbw2/eF8Piw6ZDtZoWmxAxgOwx2SF0Zt3EbcFVXl4tnuOZaFf0T23Nh97CgspbolBinWakHjg0E3+V4bKdFeDBXhasN8/C17hc=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=pr4OJk+3F/60RRLEwA7tFGioy52HDZIkw4zDVh9A99w=;
	h=date:mime-version:subject:message-id:from;

Target context setup can fail after publishing earlier contexts. Its
caller returns without unwinding them. The cleanup helper also frees
each context payload without freeing its containing context buffer.

Run context cleanup on setup failure and release each context buffer.

This issue was found by our static analysis tool under development.

Fixes: 6c621a2229b0 ("scsi: lpfc: Separate NVMET RQ buffer posting from IO resources SGL/iocbq/context")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/scsi/lpfc/lpfc_nvmet.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/lpfc/lpfc_nvmet.c b/drivers/scsi/lpfc/lpfc_nvmet.c
index 72f3f6f9444d..5a747905c8cf 100644
--- a/drivers/scsi/lpfc/lpfc_nvmet.c
+++ b/drivers/scsi/lpfc/lpfc_nvmet.c
@@ -1460,6 +1460,7 @@ __lpfc_nvmet_clean_io_for_cpu(struct lpfc_hba *phba,
 
 		lpfc_sli_release_iocbq(phba, ctx_buf->iocbq);
 		kfree(ctx_buf->context);
+		kfree(ctx_buf);
 	}
 	spin_unlock_irqrestore(&infop->nvmet_ctx_list_lock, flags);
 }
@@ -1652,8 +1653,10 @@ lpfc_nvmet_create_targetport(struct lpfc_hba *phba)
 		return 0;
 
 	error = lpfc_nvmet_setup_io_context(phba);
-	if (error)
+	if (error) {
+		lpfc_nvmet_cleanup_io_context(phba);
 		return error;
+	}
 
 	memset(&pinfo, 0, sizeof(struct nvmet_fc_port_info));
 	pinfo.node_name = wwn_to_u64(vport->fc_nodename.u.wwn);

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
