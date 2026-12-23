Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028492;
	b=NnVUGVs0tQedipk5drqqSkQU2QmW40KPS5b8MM1Q3lZDf9o6zKIAxx0sgKpj21SSiyol
	 Qdgybvl7QhX1CzdOoiUxyBZQALzPW6+UCcPD+z6VkCE+FubpJgPXELuqeeYzCpoIKL+Nf
	 RZ1oOcUw5oxjyHeZdReXWCXAazMsk7yxO88v0jFHvq8AV7QZuXSoyRGr5bY+H/ZG0r9R4
	 AaZbIpj7l9fZLALSzlToT+B8JMEIrYpAr5jc+cLbDnIDRqJsaJqj+/OiuM2mo8n+DCiT3
	 x3VpRMIDGdXhNB5CbVGNsS7ZNoFXpkhtyDsQZP6HAdaeec6+Ojg1CrPf6TNmxcX9p1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=b8UdROO18+5GJ8vq/PHvW8ZcG56Lr2JFEmnDWiZPcB4=;
	b=odb5VcOh/7TPE101SRW3KNK+E7slxc8mwt6SFagdUuk9obSoFJ6UtRmELkY6Gm+kzs4r
	 8U22Os0O1RYNhCHpj6X/hpud8uZm2DQLTe2iWGsWTElu4Q+73Els+FPKeFxprCLGcS0Uj
	 EGHg5d3L6OE1FXMfm13OvJPHW7DqKNvWmFxDMQ2pONm4JdL15zZGIzUdCAVegDxWLVNbf
	 vkL3eh/ooPV1EGBtNZXsNT7ogk0URuURWPRupUMjBwaSQP6GHsTkxCzCTh3uv6V76t6Wf
	 JR+9LxJ0xlFQVCb/ass95Y1JadDO3yCCSCot5j9lMwxepyAkQPQRe11tzSX3UzlJjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJHRMLYr;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B091F60A3802
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B091F60A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJHRMLYr
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so13564eec.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028491; x=1798633291; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b8UdROO18+5GJ8vq/PHvW8ZcG56Lr2JFEmnDWiZPcB4=;
        b=OJHRMLYrspldYHilAdhIzp1AjMeTA6CRA6DDfuC/zQ8z18Xmofr0lFHkO1wa95qOYj
         gjDyOPIbpyUA3SXMmiW9NThJ9BNR0vWFH9Y/e4u0gEKkUTLgnxuJcbP4KVo91kMHN/WQ
         c6M8hE9obJvZGrBpR5E6u+tMWIhkCmIrlLiXUhywRvLbB7tp+4NteY8NGwQPu5mrjhUe
         9Q0UMdG3oTy3EJ4KQBP78qU8kxcmhKNnkvPLL2P9d6WFMEWtudsj6+EJkKNuqeAqsOLJ
         n/x6s5Ea6P8/fMLjYsjpqDD3Lic3M5KEPTQAAAPzsDnT3Re+b+5TP3Zhpjyjvy25GAXC
         xg0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028491; x=1798633291;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b8UdROO18+5GJ8vq/PHvW8ZcG56Lr2JFEmnDWiZPcB4=;
        b=CUhFMKZzZ9+TS+zBRRG1mrzBh6xrICIbnI4tvOdqzL4MdW4F6coJVebOU/rAgK+6NN
         o7cH9FpMGvTyMevcMn347vM8iVUUczPl73eOWKfX480gZLIrpaL0TP1XMEPIu45FPIDg
         eULZmgK9uI1BTNOW8xU5HerWruN9IQHyA/zRo7hiX9nC5Q4rph7cMD4GJv7FmxvqQgNm
         L44mpzFv0E9lfA2J+pAQ8RTR7ikt8xiCzacx9vOnwZ+FPDPzCThS3Lal271nHtfW9sfe
         CoJySoj1qjT8KOJ0FOgOMMxpzwLPJfV6CK2YjvI3BpOELrVG47uWyfQD3LFrOWONwVwR
         0n1g==
X-Gm-Message-State: AB4q+uGS1FpIi+YS8//rvgZI9vrl9fUqgMcoXhJaifgN/akx6oxFLSwo
	PRqVYD7SreMxakTImSj0/oscoyjiF4TCY5ig0FoQzSkHEdokj9Q1PO/P
X-Gm-Gg: AZFdTZc6FpXf6O/sd9zIkP6beGyYmFcszZ1DcbH1BZ2gmtisRl2KnFQPVBzK7fJ+qah
	8nxHfAebforlSpbm6WoAEUnMjuCIzBo/nSKfUeKkQ1OwdXEThlnMG1r6bKDIBtaXh9jOG3aU6eZ
	V1LPYjauwEyaMKn0WBtcQCLEyiQTzWPsd86TD1DR3eClKkKxIHOTHwX6p8Oa7omWifieEnfdWnC
	kk7mFwDgvbrYS/9SMr5KHE6oedBtY7tX1ha1MtH51yK1HtJ6oQHg0/kWCi+/iPSjIzVJ+n6hZoF
	HiU8FkVfR8qoOL8r2UEBSB60jSsnrOoukz5IS74J6oWv8tkV3KlPQb4Vv5dyXSjJukuQcvXFek7
	P+9LdjgMOMJkpF4zeHgjlFJ7ezGh6518vum5RrVTu5WM2IJiCTpD+WC+vghAgt882xdN/nt3uXM
	4uHciQaPI9LtNTUII4AeavprWiE+UwHWiCBT8nwiVYlC/q1h7nBWrTCFgNPfFstR/5i6lmyu9O3
	pzm96dsJofN35qGnwy9Ro/zcAMfvap/gpU7BPRLEh+RSYaiKgXZzD0HMg21rK0Qjk+OppkPz8X1
	umHtpMMmQ0dd7FisYikupff0M/bP3GYVFXddRAJwUbDy1bEkODpvN212w9hkUg==
X-Received: by 2002:a05:7300:50a:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-38b27b0042amr7440982eec.30.1798028490477;
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm6483630eec.16.2026.12.23.04.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
Subject: [PATCH v2] scsi: be2iscsi: Fix memory leak on beiscsi_enable_port()
 IRQ failure
From: Alex Guo <alexguo1023@gmail.com>
To: Ketan Mukadam <ketan.mukadam@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:21:26 +0000
Message-ID: <179802848667.3383344.13299021238037915154@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

beiscsi_enable_port() calls beiscsi_init_port(), which allocates the
io/eh SGL handle arrays, ep_array, conn_table and the CID tables. These
are only released by beiscsi_cleanup_port(). If beiscsi_init_irqs() then
fails, the cleanup_port error path calls only hwi_cleanup_port() and
leaves them allocated.

BEISCSI_HBA_ONLINE is not set on this path, so a later
beiscsi_disable_port() returns early without calling
beiscsi_cleanup_port() either, and a retry of beiscsi_enable_port()
overwrites the pointers. The allocations are leaked.

Call beiscsi_cleanup_port() after hwi_cleanup_port() on the error path,
the same way beiscsi_disable_port() tears the port down.

Fixes: dd940972f367 ("scsi: be2iscsi: Reinit SGL handle, CID tables after TPE")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Correct the Fixes tag, no code change (Sashiko review). dd940972f367
      made beiscsi_enable_port() call beiscsi_init_port() without undoing it
      on this error path.
    - v1: https://lore.kernel.org/r/179801266651.3142210.6155767892438769334@gmail.com
    
    Similar fixes:
    - 4e2bdf7a2b84 be2iscsi : Fix memory leak in the unload path (same driver)
    - 0c88740dd207 be2iscsi: Fix memory leak in beiscsi_alloc_mem() (same driver)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/be2iscsi/be_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa8a5..c7c724df53db 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -5359,6 +5359,7 @@ static int beiscsi_enable_port(struct beiscsi_hba *phba)
 		irq_poll_disable(&pbe_eq->iopoll);
 	}
 	hwi_cleanup_port(phba);
+	beiscsi_cleanup_port(phba);
 
 disable_msix:
 	pci_free_irq_vectors(phba->pcidev);
-- 
2.43.0

