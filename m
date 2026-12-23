Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028257;
	b=0oKNbBarnB3KgET5KHEeSV5v7cuKkuGM9mPxe5uj3wr+nUL43Z30qjJUeJP8CPHiXbkl
	 biLc+/cYIve85LTRcIcfW3fn4ipiRLIcoAEg4DyipPggmTMCUbXEzQDHaGMzX8bQt9Q/y
	 LSdus/0oCHCF52UxhuqXsTbh/pZnWDg+Ttf8WEsy3VscBm4uoQRfnePQvBzcjxy1BYNNe
	 lQZBzBkdgt+XVvphaVhlM455iScMp5k6P3SUpKUYUOggyWb0Dbsph61NtiL3GF/nySiCd
	 q3Y/uu69wFT+u2gdSSllE89FfGTOn1+lwq5uEuiJuDRFmhjXrLzpbY7oEAYjYd1HABw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=7uP9HRRhMw2WnJk9y1mlTKPj90T8HhC7S1I5Pa9PeFE=;
	b=geo+rb11i+L2zMGJcxxjpUF6GZ/r8stuweBjhpYZK1BZKplbCmY3QvDGqmp2RuE2wDQL
	 vpQkGbwsNMDOBHiQRqa6QcrBlOz/gDvs89N5m0rsuuUdVK3x5yJ+nixkYieZF035C7/9b
	 cYuQ/oZzhdG+Ke2rLvYPsE92bU25Rd/23R9IaBdC52ZLBGqzWsAzUsv7sMAKw1//HksfJ
	 1fNqSqP+5FSm4Ji9G6Qc4uq+tfC9LxbDxPo01e7WSfPcTbXhIG3sTsOEQq2anign95epZ
	 DdWwKnlOKqR+efOjBrFjhYF9k9arPJO3ufUP4Q9RAZ8DPNXnJj6qlJxNNni1ZF6mYjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECiPbmq1;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C78606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECiPbmq1
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f717c96531so11783035ad.3
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 04:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028256; x=1798633056; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7uP9HRRhMw2WnJk9y1mlTKPj90T8HhC7S1I5Pa9PeFE=;
        b=ECiPbmq1ABeeJPwaag0wsZOiOzRntUuecWorN0X3ItJkg3b2Unc8MBfwac23Vi0FjQ
         +OQt4Q6oWzSjNcjv7gKFLDEX48jHRQxECkPdotG0gWu7+K+d8/heMdAley/gJcpLcjUd
         JhIq7MOaICu19u0y53SlqwURt7tB/O8k8K4CCn5tRs6ZqKuzrf+0nmmeRvM28bOf8c6n
         5/rF2cKoDvei+0+koEeMISS7PBbco+2Mx1muMIR3fSz1L+SpHTdnZOPYJtwh+CvZm4LX
         Ld3U4QwARf2+HFzR/ITvIgW63I5jX5mdh6aYIXbzAYu6ANDGXasffZirMSzL5eVvLGzI
         HPUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028256; x=1798633056;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7uP9HRRhMw2WnJk9y1mlTKPj90T8HhC7S1I5Pa9PeFE=;
        b=Z4fKpNTcP1WGrqa4w2KQdH6WImgwxu0Y2EWGC7yKaiBnDXW8y2WsMCn2E68pP/VID3
         3NGrF91u34TS0GpGNbqxskCplZdUMRV3xudMYW9IIMeUwbZiIXcJlDwKc7WBr4jKn81x
         Gg2n9TqW4SE6Enl3qO204tw+fmPYJRkWH9f1h9VEbJHBUtoy+uVNTuF9+SxpyHsuZrGE
         gcOX6hKLItg34gxA3iGbvuXzEz+mAmxLHPGu87fEAa5XNGJTr74TU/rVzbdKrycq9bmx
         75foa0BY8wMzmFjuTEFUJBeUcgfSNl1Kf5a42gcxVA80cmvJ09cYp/bqZBSDCjJwpyPg
         dUbA==
X-Gm-Message-State: AB4q+uGLDRhNKpfcvtgh7oBNIUUpfHD+Lq+SKTkTvgQT3FmWvpmJpe+n
	beVF7UKAF59GRfuzNn/y7povMLezsHuDgsqRyQfHNfjCuXxI8UDkAxDu
X-Gm-Gg: AZFdTZcCjm37lbW8Rusr7MpiBqN4xkUMxw1rdlnAQEZIx4TeoPgx3Y5qdewmV9/45Rw
	bjZA07cK1AZfRp+bp4zRYAOuLAIJjdYl0gxecbT6+wimd14mlz230AztT91y/r9LSYTXaYaQ/oy
	6J2ks28HRdENiVQu4H9QM0bLe/W+Mxal0M3Do0K7CtQmFPR+1JyAA0HqY0zsGc4Fet64O1l2JbB
	Mx6vdVoRxSebfjVYiqIV1NgybSUUgFboHXrZxVF/LWRACyqEcOb5pPwfgBpjwmNUGAaE+zWP3DA
	eRtc6ZmWSOcbNYWI7CIpZfOcNXJyxUkvIz0D7ZAqUkCxpdciczYp+k+r/lG94G9Pvo9fgZaTORL
	G7qNvBD3HKexS8XhOmUjL02LUXXMntYDnLr2CiK9Em8BUZnPCnKgdIrDxyjbunPCE2TrwWLIoG3
	/O1P4LFWRvHCBRZ1dBsrDbb4LbEKxI3eCZeaFGml2EkYMwSsiA4rP4P22ZRcNztlDPd5OITHFhq
	x6ThREQqH2ACZv84uPy9PUqe1rnpdIjY32ZfB4QuNBG2GuG6xJfNfd9KNBwQW6cLiHXlqv+78yy
	jXhu5iGJsjUNrt/2tuRvUxQw9CwDNHgGy+DK49BDpTLgKIz07Zx81q00asR/7Q==
X-Received: by 2002:a17:902:d484:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f772266cd0mr43929305ad.65.1798028256144;
        Wed, 23 Dec 2026 04:17:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dc98sm92582695ad.42.2026.12.23.04.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:17:35 -0800 (PST)
Subject: [PATCH v2] scsi: lpfc: Free vmid_priority_range when a vport is
 removed
From: Alex Guo <alexguo1023@gmail.com>
To: Paul Ely <paul.ely@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:17:32 +0000
Message-ID: <179802825210.3373102.13759231852035989493@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

lpfc_vmid_res_alloc() allocates vport->vmid_priority_range with
bitmap_zalloc() when VMID is enabled. lpfc_vmid_vport_cleanup() frees the
other VMID buffers, but not this one. The only bitmap_free() of the field
is on the lpfc_create_port() failure path.

As a result the bitmap is leaked for every vport that had VMID enabled
when it is deleted, or when the driver is unbound or unloaded.

lpfc_vmid_vport_cleanup() is too early to free it. It runs at the start
of lpfc_cleanup(), when a QFPA ELS command may still be outstanding, and
lpfc_cmpl_els_qfpa() writes to the bitmap without checking it. Free it
where the driver drops its last use of the vport instead: right before
scsi_host_put() in the two PCI remove functions and in
lpfc_vport_delete(), and in destroy_port() for the error paths that never
brought the port up.

Fixes: 5e633302ace1 ("scsi: lpfc: vmid: Add support for VMID in mailbox command")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Free the bitmap at the end of the vport removal instead of in
      lpfc_vmid_vport_cleanup(), where an ELS completion could still use it
      (Sashiko review).
    - v1: https://lore.kernel.org/r/179801259878.3140591.18386061914640511154@gmail.com
    
    QFPA is only issued for the physical port (LPFC_VMID_ISSUE_QFPA is set in
    lpfc_cmpl_els_flogi()). For that port the worker thread and the
    interrupts are stopped before the bitmap is freed.
    
    Similar fixes:
    - dc8e483f684a scsi: lpfc: Fix memory leak in lpfc_create_port() (same VMID allocations, on the create error path)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/lpfc/lpfc_init.c  | 5 +++++
 drivers/scsi/lpfc/lpfc_vport.c | 1 +
 2 files changed, 6 insertions(+)

diff --git a/drivers/scsi/lpfc/lpfc_init.c b/drivers/scsi/lpfc/lpfc_init.c
index 6df5f4e7c5d6..771cbf9b5fea 100644
--- a/drivers/scsi/lpfc/lpfc_init.c
+++ b/drivers/scsi/lpfc/lpfc_init.c
@@ -4887,6 +4887,7 @@ destroy_port(struct lpfc_vport *vport)
 	spin_unlock_irq(&phba->port_list_lock);
 
 	lpfc_cleanup(vport);
+	bitmap_free(vport->vmid_priority_range);
 	return;
 }
 
@@ -14111,6 +14112,7 @@ lpfc_pci_remove_one_s3(struct pci_dev *pdev)
 	/* Disable interrupt */
 	lpfc_sli_disable_intr(phba);
 
+	bitmap_free(vport->vmid_priority_range);
 	scsi_host_put(shost);
 
 	/*
@@ -14970,6 +14972,9 @@ lpfc_pci_remove_one_s4(struct pci_dev *pdev)
 	/* Unmap adapter Control and Doorbell registers */
 	lpfc_sli4_pci_mem_unset(phba);
 
+	/* The worker thread and the ELS completions are stopped by now */
+	bitmap_free(vport->vmid_priority_range);
+
 	/* Release PCI resources and disable device's PCI function */
 	scsi_host_put(shost);
 	lpfc_disable_pci_dev(phba);
diff --git a/drivers/scsi/lpfc/lpfc_vport.c b/drivers/scsi/lpfc/lpfc_vport.c
index f4eadc1028a9..0a36ae793ec5 100644
--- a/drivers/scsi/lpfc/lpfc_vport.c
+++ b/drivers/scsi/lpfc/lpfc_vport.c
@@ -777,6 +777,7 @@ lpfc_vport_delete(struct fc_vport *fc_vport)
 	spin_unlock_irq(&phba->port_list_lock);
 	lpfc_printf_vlog(vport, KERN_ERR, LOG_VPORT,
 			 "1828 Vport Deleted.\n");
+	bitmap_free(vport->vmid_priority_range);
 	scsi_host_put(shost);
 	return VPORT_OK;
 }
-- 
2.43.0

