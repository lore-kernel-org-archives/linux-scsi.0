Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700452;
	b=q2QOqWewfopL/bD/LuMCJxJEqvERKerPjimoQdjBvV6/n1smuSiRRxuFpkyMPMLzxRY1
	 bHsq8DofsxM9utCS+4+qxcF6XFJepe0jLlPc8jB+6dZPn9OlG0Yjqcv7+QbDa/7TwskzT
	 tzkKz22GIZnqDX0G0SDKCDWMGRHJTZjXiqqqdDOZKaLeKcXBURU9jCf+tKPP/hw0ZX3YT
	 X1ZlYjPEqMISUl2V7vifCAR8VX+bdp379x/FLjee49nRL/Evy6B2Gb3JTCVtIcnMg2Ns2
	 6il4pm0IfR6IXi5OWQnz8c7L4prz3LoSj/8ArA4o/JsDIfq+JA3SEBBMhLLl2WLLhcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=p/63RVcfUnvzay6xJzFtz/M8qStXvMPr/kRuFmqG4Cg=;
	b=4TsvKZ2Own83GfJgtt3wGiRFKcwnVGCXspkltsyp39Uelzg4+4ReCcMkeOrE2u3rgc95
	 Qh1eWfvcCEtkq3uXWMNgadtoqsqnaE9DY1TF1K1ke3KFKPx/xxqdZ1DXxPzhO8WHkrKDA
	 4JEBK9jMZhiO1SYD1dSqK4ppZUFB57GPjLjhaOmq5juU+Ios+XOHxOaQmFIIpFJpq/wkO
	 r/1c8d0Dz8Si+xX59L8TsU7wYszayAqP3F7/LZ1dAO/72/nTIOPv5SJATw8Jf0IYBh2Os
	 7jqUc1Eb29eq4vUkjPhIq1490LE+q5f0S8Yb6QMdf8hdIYx1h4KIGy1ydbwfwr16P9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IekjCQIr;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA5C606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 07:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IekjCQIr
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f5a03b2257so47590815ad.2
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 23:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700451; x=1799305251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p/63RVcfUnvzay6xJzFtz/M8qStXvMPr/kRuFmqG4Cg=;
        b=IekjCQIrOje6jD3hK5OhbeFqJd389SGxXnGGQ9D8aI9Fx6RsDkOJLSJCgCQ1fwbpo7
         C1/XkfMmIN9gWvLBAxeujVv3V1PxIvv2l7LziayMKl9vULCUmmtynWAFe9mZICFISwUu
         t6HwNlagSJBIMhGK3aShNfWb9GblrpqF776X7sPSaKm7qdwdB6j5PQM+9ikSavRKREQg
         wR6XB5CYWA21gy/SAbP7Thfm46tc+xneFRxRKQ8hflG9Qo+tSFOEEEZrpzs/zHf0Qy8l
         0aBrXf8QKx1pu49/0L6NBQK9JzsKQGTjd5vSQenEyTel8RrEHTqfJWhQgnJ/K1mT3vYd
         qjdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700451; x=1799305251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/63RVcfUnvzay6xJzFtz/M8qStXvMPr/kRuFmqG4Cg=;
        b=m4ho1zgBb4/hw8v8RTtoT7QrTUH9WFHiYDl2lTb2eIAe12xlyXBICYC9s8n2lfk5Ik
         hrxfqglKiw0qSMk3u3jI3y9wJ9V9kapJBhiiWP3U7hgWTkRgLbfEz1GCJRbzEeuDJLbI
         A/gDoK2MyJFvAlXhhqwqw58eWjhYdctmCRKoXftVKSUs0kwG8JN4hLyJEVBGZwBGkFc5
         aZjae+FvfZoC9QV+Ww2mpwBkm40DhugCbI7Juug+Pnymlwgv2WzioqokrzpHqAJkFq5q
         Z89raHt+TbdcttG9A9vM3mFuTrWTYP7qdrjUgD1KkFtoyIFoFZeaxbiY3e+IRMsDQSqB
         JLuA==
X-Gm-Message-State: AB4q+uHw2Q0EkOnKjjzrOXlmv7Cmmfo5SloCdclRHUDaMabIuaEluCIn
	uwkYi8X9wyBE3o2yvvTA850d9vw5s+7Xf77WM84qvOKYkiyb77mlLGMp
X-Gm-Gg: AZFdTZdqq9aVf8seHzmRkY4zj69/Ytj0dtKpbn6FS68JmXTsK07HstaQTJwPH9qVmJV
	c6wu2OmDTrGcK80GTPBFmf38wO4T5uIwRu3XCn68Gf/o2xS5ZJPVmcBLdb1graq4Zc4lu5TVAfS
	UhsvdX51yFIa+mtZntgR7g6TGmbH5UsoYlsh+PT2/U3wLTV4uLaf8+xUxOR5INloCaVgYn9dCFW
	G5NtS0Gx2YFwjsi8/vzOchbk90pQio8E7qh2miOl+NdC0NzRBbQ1+iKYc+lC8sfcJEmOoMY/7Ex
	1X4VtfaUYfmqz7YA79zNsUf6/+MlKzsXsHvy8UpRn+bq2FB9aMVT6C3rW/edai+iFC4vPKerb59
	tAK8k/fVwmxjJPQVsBPu9KgPaPE474YYQWnJvTGKy9vAjRV4UchCDjYchbmuC5lTSvmESGqIXj8
	bt1D97iFZ1hk7UZxRL2cA5ZWJa8F3ekVkzyhksA5fUNQX3ZguzbgoKciayYzydaHSZfZF1bRUlV
	4rEiV/htO1uta+/6iK4BPuhUCRbG3s8HO1RjDuGsrb7b2Q767RewOdkGWQTBmb/PPC2mK1x4hM8
	N1orXCFmR1K1F8XaarU++1Hg6rxd053HjO9pGJwizJK/mcoxuIgYZXg=
X-Received: by 2002:a17:90b:35c8:b0:3bb:dd01:61cf with SMTP id 98e67ed59e1d1-3bbdd0162fdmr20216776a91.13.1798700451283;
        Wed, 30 Dec 2026 23:00:51 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45530724a91.11.2026.12.30.23.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:00:50 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Justin Tee <justin.tee@broadcom.com>,
	Paul Ely <paul.ely@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: lpfc: Hold work_port_lock for the VMID events
Date: Thu, 31 Dec 2026 15:00:46 +0800
Message-Id: <20261231070046.759205-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

All changes of work_port_events are made under work_port_lock, except
those of the two VMID events in lpfc_vmid_poll() and lpfc_work_done():

  CPU0 lpfc_work_done()             CPU1 lpfc_mbox_timeout()
                                    spin_lock_irqsave(&work_port_lock)
                                    work_port_events |= WORKER_MBOX_TMO
                                    spin_unlock_irqrestore(..)
  phba->pport->work_port_events &= ~WORKER_CHECK_INACTIVE_VMID
	-> the mailbox timeout is lost

Take the lock in both functions. In lpfc_work_done(), take the events
before they are handled to avoid potential issues regarding the critical
sections of work_port_lock.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: 0c4792c64f60 ("scsi: lpfc: vmid: Add QFPA and VMID timeout check in worker thread")
Fixes: 20397179aab2 ("scsi: lpfc: vmid: Timeout implementation for VMID")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/scsi/lpfc/lpfc_hbadisc.c | 19 +++++++++----------
 drivers/scsi/lpfc/lpfc_init.c    |  5 +++++
 2 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_hbadisc.c b/drivers/scsi/lpfc/lpfc_hbadisc.c
--- a/drivers/scsi/lpfc/lpfc_hbadisc.c
+++ b/drivers/scsi/lpfc/lpfc_hbadisc.c
@@ -976,18 +976,17 @@ lpfc_work_done(struct lpfc_hba *phba)
 
 	/* Handle VMID Events */
 	if (lpfc_is_vmid_enabled(phba) && !hba_pci_err) {
-		if (phba->pport->work_port_events &
-		    WORKER_CHECK_VMID_ISSUE_QFPA) {
+		spin_lock_irq(&phba->pport->work_port_lock);
+		work_port_events = phba->pport->work_port_events &
+				   (WORKER_CHECK_VMID_ISSUE_QFPA |
+				    WORKER_CHECK_INACTIVE_VMID);
+		phba->pport->work_port_events &= ~work_port_events;
+		spin_unlock_irq(&phba->pport->work_port_lock);
+
+		if (work_port_events & WORKER_CHECK_VMID_ISSUE_QFPA)
 			lpfc_check_vmid_qfpa_issue(phba);
-			phba->pport->work_port_events &=
-				~WORKER_CHECK_VMID_ISSUE_QFPA;
-		}
-		if (phba->pport->work_port_events &
-		    WORKER_CHECK_INACTIVE_VMID) {
+		if (work_port_events & WORKER_CHECK_INACTIVE_VMID)
 			lpfc_check_inactive_vmid(phba);
-			phba->pport->work_port_events &=
-			    ~WORKER_CHECK_INACTIVE_VMID;
-		}
 	}
 
 	/* Process SLI4 events */
diff --git a/drivers/scsi/lpfc/lpfc_init.c b/drivers/scsi/lpfc/lpfc_init.c
--- a/drivers/scsi/lpfc/lpfc_init.c
+++ b/drivers/scsi/lpfc/lpfc_init.c
@@ -5173,8 +5173,11 @@ lpfc_vmid_poll(struct timer_list *t)
 {
 	struct lpfc_hba *phba = timer_container_of(phba, t,
 						   inactive_vmid_poll);
+	unsigned long iflag;
 	u32 wake_up = 0;
 
+	spin_lock_irqsave(&phba->pport->work_port_lock, iflag);
+
 	/* check if there is a need to issue QFPA */
 	if (phba->pport->vmid_priority_tagging) {
 		wake_up = 1;
@@ -5188,6 +5191,8 @@ lpfc_vmid_poll(struct timer_list *t)
 		phba->pport->work_port_events |= WORKER_CHECK_INACTIVE_VMID;
 	}
 
+	spin_unlock_irqrestore(&phba->pport->work_port_lock, iflag);
+
 	if (wake_up)
 		lpfc_worker_wake_up(phba);
 
--
2.46.0
