Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012604;
	b=xWG8ge6MAPJ2VLwex3eryYMunx4WQ3ZLTaGq9Emp0l/nUDdcajSmWrrSQDk1j2eP/n5Y
	 8loLV8y93oTuA6OQanXoJMJVKXGfqih3MzI9Q+AdcavF28nl8U+MA9XuJdMLn5jTA3Vao
	 leRcoHwhjY+3rI2Z7r6ssdkMmWq0SahEPsu/B6UjNku5KAlSqYU2ngJRJjgxitqWknG+I
	 pL2vDkKVQWPqGWyR2E5znClQibwq7SQBc5PYt8iH/JGYqzY9dc/h7P32P7g9gfkThwrGj
	 /rMs/s9DKFdtFQB6U0toqgh0vcf2hXAJ6Kfw+jw+aPREuSIArMXuzxldvnqe4jZ9rUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=xOV+Y98F2jIqpIhfYA+3g4kGdzow7ivQkeAVfaOa2b8=;
	b=OfoOMA7CvCLmm3DHpZTsieEHogIF/lHEvUszp+c20DsDqPy4nb3nwfzwYsc5khpZ6fl0
	 XZ1XZukB4KguKdIcO2GIg3fhjZIS6SYYJGdCyjnVQErcig7EBX6oeFsaEYsTtenOYTEkV
	 K8bK15pyw6tG4Rs/YjqcClRKZTaJJqfxPa6ACzp4bsIYxSr1W3Q4jUD3zpngae5mPkdZT
	 uy3XPjGeT0z2i6xkXSWGQ0v3SgwKhb5VAfzzn1FGVSDRMv3Vzwy0yUJxgOjKBxL8M06E0
	 bj2zvWpdnLWoNIIhRsNgPcWtJD2HfjYYba+n0BshlNphEfNev5Hq4oHcAKAD3xxvstA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzyVG3fx;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F83A606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 07:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F83A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzyVG3fx
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so728651eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012604; x=1798617404; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOV+Y98F2jIqpIhfYA+3g4kGdzow7ivQkeAVfaOa2b8=;
        b=mzyVG3fxzDR/jM+UavGqG96o1yqunEf2/jrQAXUX6e0iPoBg+B9dAy6DEEYg9lHs9d
         0wdqbcWc/goHfhtHFTsBrmUAJJBM+uEygOXjys1axjYV26biTf7BJ5yNLszk5rX7LBOr
         yHcTqgEPKcewXXaoVGVNKl9Nlc4KKSBsd6Oi5XhjZtF0O4dnVUrUbzEv3jzFSgJbZp2h
         2nSOGG92+V3pyCAquns1Cfxgeh6vzzOF795je9bizbrfKCwWMZD33FZ6JvcOFmSNGd1p
         lPZXlY38KvJSdR+cb/a3OUZuB3DgjqvZoa/+UdvtA4c499IXTY/BAYmr3A+prHbWS573
         VgfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012604; x=1798617404;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOV+Y98F2jIqpIhfYA+3g4kGdzow7ivQkeAVfaOa2b8=;
        b=gPYS9GnAMx6/5tNidCOhMbRw802DdYsuDh7/2wVB3Sh97wyYlAuiJfxyszF3e2Si+W
         DSvvQzM494tNAHAdjKuF8y2q7v3FdIe0XaKWL14w/cXm7KmBVXU2JUJtztTrnwdlZNMq
         fllStz0iqr6cPIe344wxhr/e/2TekvR977fE4kW1n24cRSil4znL+viP48SSnJ9wXzyp
         vimzltgjMBKyMjcBfAVACLQGnFiy3dP0izFCGpCYka7BB2V0s69m/uDla746D/8uMflo
         AFRtHS5xFNnHQNSf/+IneQSnUxjRrpBskOymrsYA4+d56UcZnJ0Ey4KVBBthjLYkevw8
         4kiA==
X-Gm-Message-State: AB4q+uG08r/Ahry+pgzQcpBldCW0OVEspIqZfURkLWLj75jA1Y3zDq2p
	bESqLLU/lk3s3wM4oVfotBbAmV8rN06h2UVkuUZg/hkqHr6IcHlYn91U
X-Gm-Gg: AZFdTZc6T5oUZywufpfbXJBXhiAkl7ytgqmY5Fb8tffNqSN4RPLBvkuA3cML2s9pkNL
	jfVjP3de0xGAGvuthsmHaNvAbK0AmoN0iVWBd2Kuu16jeH/PqGuf0oGkuwmpfgl/g2qKN5ykyxk
	NsrscDuYE9vA/vqiJMHPXifo86XXH2FAhTZy8U39/rkrqfq7mTgpl0DmiTFYwQmy1SVwk9Pp1Mj
	0WVJVbJ4izu23WoLAYGi9Be7+q1CuTrgAjg4jFywWw2mz84tzFJpxXYzYLUc7PD5le5kSZr2esO
	4KbNeD2n/4Je0MD8l8cFZF3GvIOv1KLSxTDqniVvbDYpyJMMe0FYcOra+/Ahps5XJtwpv+lbc6X
	uxSyiweYsuiKmLNIdxgBfh2n2PEWhXFVotrNHiAbJ+PESgWb4FL1Yvl4FF5u2RiIS9PyixtdQV5
	MoKK1pevu/RTUWop/4vZ7D/j3Ycij9QhGGaeDzJWJ81J9g7MaTmrxewVwoNjD55Q4CKDQsmtrRl
	D7sZFmXKlFVp3AxwJxkXVX3WQ4PypfdlYF098jQNSNDDbki8EIrLrjf0u4UniKP91NUnhwrPHyN
	p7rgoKcGOJCgadHougLdz2CKcJI1I+ZYqG6N5x3XI2z4bEEIC0NGc7iixspOPQ==
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr6792988eec.16.1798012603526;
        Tue, 22 Dec 2026 23:56:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm3809084eec.16.2026.12.22.23.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:56:43 -0800 (PST)
Subject: [PATCH] scsi: lpfc: Free vmid_priority_range in
 lpfc_vmid_vport_cleanup()
From: Alex Guo <alexguo1023@gmail.com>
To: Justin Tee <justin.tee@broadcom.com>, Paul Ely <paul.ely@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:56:38 +0000
Message-ID: <179801259878.3140591.18386061914640511154@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

lpfc_vmid_res_alloc() allocates vport->vmid_priority_range with
bitmap_zalloc() when VMID is enabled. lpfc_vmid_vport_cleanup(), the
teardown helper called from lpfc_cleanup(), frees qfpa_res,
vmid_priority.vmid_range and vmid, but not vmid_priority_range. The only
bitmap_free() of the field is on the lpfc_create_port() failure path,
which runs before the vport is registered.

As a result the bitmap is leaked for every vport that had VMID enabled
when it is deleted, or when the driver is unbound or unloaded. Repeated
NPIV vport create/delete cycles accumulate the leak.

Free the bitmap in lpfc_vmid_vport_cleanup() and clear the pointer like
the neighbouring fields.

Fixes: 5e633302ace1 ("scsi: lpfc: vmid: Add support for VMID in mailbox command")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    lpfc_create_port() -> lpfc_vmid_res_alloc() allocates vport->vmid_priority_range
    (lpfc_init.c:4659) when cfg_vmid_app_header/priority tagging is enabled. Teardown:
    destroy_port() -> lpfc_cleanup() -> lpfc_vmid_vport_cleanup() (lpfc_init.c:3065,
    lpfc_scsi.c:5476) frees the other three VMID buffers but not this one; the only other
    bitmap_free() is the create_port error path (lpfc_init.c:4861). Every vport delete,
    unbind or unload with VMID enabled loses the bitmap.
    
    Similar fixes:
    - dc8e483f684a scsi: lpfc: Fix memory leak in lpfc_create_port() (same VMID allocations, unwinding of the same buffers on another path)
 
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/lpfc/lpfc_scsi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/lpfc/lpfc_scsi.c b/drivers/scsi/lpfc/lpfc_scsi.c
index 3f39cc065029..d0f5d771b24c 100644
--- a/drivers/scsi/lpfc/lpfc_scsi.c
+++ b/drivers/scsi/lpfc/lpfc_scsi.c
@@ -5484,6 +5484,7 @@ void lpfc_vmid_vport_cleanup(struct lpfc_vport *vport)
 	kfree(vport->qfpa_res);
 	kfree(vport->vmid_priority.vmid_range);
 	kfree(vport->vmid);
+	bitmap_free(vport->vmid_priority_range);
 
 	if (!hash_empty(vport->hash_table))
 		hash_for_each(vport->hash_table, bucket, cur, hnode)
@@ -5492,6 +5493,7 @@ void lpfc_vmid_vport_cleanup(struct lpfc_vport *vport)
 	vport->qfpa_res = NULL;
 	vport->vmid_priority.vmid_range = NULL;
 	vport->vmid = NULL;
+	vport->vmid_priority_range = NULL;
 	vport->cur_vmid_cnt = 0;
 }
 
-- 
2.43.0

