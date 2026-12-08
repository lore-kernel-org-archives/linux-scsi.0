Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701503;
	b=FJcLfl4K1mAZFqlHb3glgqOTKW0l6RghCbMTarw1cWw9H2IWgZuhhtKR/7yRBH5juOF1
	 c9l6qvHhMTsJKNlsEMBltINM0oPt0GnH7/yQ3O1zPiDJs+docnfVEFxmp3TCxpsSJdsEB
	 8dpM4EHLEP7ytkMA2AfskEREnk3gqn4+9xkT0dhmm/O1xTIQxWo99wuBIiOu6av/4AD0T
	 ctmruZShAfUwgjjPLDGE+UNeZFK4fji5WccK3T0njafQWlOHkL7niDazfGkY83r/2SsOs
	 PvD0Ulxa7dHr6QqCPDTG+LMmpuKzrz2HzSO/NE9g4Ms9dCjo3Nlbcp4LwJLYB7q3xug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=s2I1Nt5O+2lcrG7WZSQRgVK7UE+zXpf+tAUzOrGajQk=;
	b=vybKdLlAWcBnnIvto9U5prc7QpqCAdB41GLJL9YSOQgjh1K51LH8aoE/cy7Boym37QPt
	 BTjOcXPd5ea04y1sfL7C9A5TIUlvOOWAXBn6rgLaqvMxgCx8Sj9o7BaqoVD0ift+p1xBp
	 MfHFAAYy6HOT1hEXTLczW8pjYn142X95IiR7LtIbLJT7qytH4euYoJDrztyTUrn85U988
	 dY+r4DnRwn8F7ymZHaV/lOJqL3HBmb+uB2JoXuD21VSbJc39Jmlb5NcOYT9TExI4dj5fQ
	 LxMyxHrLijMKATIGLq2JPmkvLKA5fMjXd+H1wAYqakZ75QpmLWjKhL5fKXghXXO5Izw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZ8F0p9q;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BB9606A32F
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 03:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37BB9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZ8F0p9q
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1a5506329so3747345ad.0
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 19:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796701502; x=1797306302; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s2I1Nt5O+2lcrG7WZSQRgVK7UE+zXpf+tAUzOrGajQk=;
        b=EZ8F0p9qsVOSQ8rYH5cZeOfEhbpMvz7dNjL9+ilQZOvxbLKU54V/kFNzkQuKASTId2
         BFKYWdiwhHfk1EsMFgHUc4YLDwiQ78/5up+v0zEX/ZGvJJf6DaK5iz2yoNb8FblG0yPT
         7brapE77dq8ck9o2G5hCx8rDdxc21/gXXeHiCVf6Q8jSZloV7xmtDmrbESTI21ZpgW4/
         /SwHsIZZDDJqM0pKS7cyXmgRZjgyGZ1Wa4EWnzmh4WZ841LQYhL7uKpCbQCtQ9mEqY3o
         jR9iEp/nn4DJk00u6Ejxuff+qlSNCTL89C6pFoqpj2OAWzEV4LXyoNwZH3uvU+RSZj4b
         iqZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701502; x=1797306302;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s2I1Nt5O+2lcrG7WZSQRgVK7UE+zXpf+tAUzOrGajQk=;
        b=lJ1ChfJyUPNEHk+zHYyHmoFuuK7u/ZAkhrrG+GG1+8Z8I9qH4a1D8uGK6rugHeNiV7
         1UrYgkXCGNgNikir8EOVmevnns2ThuchiGWSa9dNFl15fEe2WT9msEckhNie3vDSqdPO
         z5e4EteyLY4ja7Drt7JaHbnSOsWnKOgKChiXjbUsPMMQg8cjHvb2OA6WuMolPLKa0TxR
         dNPaYbXxx/+NRvUss5MblYdco63/E6mgy7M/RseGhx7XM+5Ex8v9oghxy12TMCEbY422
         JyQoLeDPrJ23uzMZnmGf0SQHx9dBTiXf0Asc0XzKBpL1f8Ti54cV2MhimrDr8/hdIePN
         R3Ew==
X-Gm-Message-State: AB4q+uFU+8kMlYfwieAO1VXzSiyTyFzn+cGaAKB51Wz6WdufVP8m8b2m
	RpXQMg+yQeEnp3l9E/bO6IQ201vQSNUHEAkpY0wqslLCnyvyFn4N7+elsW2X743QUfRgULIiI14
	4W3JSLntmZMIicntLaTJ2RysMyytE8qV61GlX8svkqnFux2b6a3uSeF/mbLFTX9LX4gpzpEoQVo
	xfJCF9DeUY3BoSWaghgU4HKX9L2O5Uy3tLKB3HIvnTlrviLb1FxLZT
X-Received: from plfn18.prod.google.com ([2002:a17:902:e552:b0:2f0:6ed0:f7e3])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:984:b0:2f0:3dc0:9bbb with SMTP id d9443c01a7336-2f3fe582167mr9794495ad.34.1796701502125;
 Mon, 07 Dec 2026 19:45:02 -0800 (PST)
Date: Tue,  8 Dec 2026 11:44:42 +0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208034459.2086771-1-powenkao@google.com>
Subject: [PATCH] scsi: ufs: core: Validate CQE_UCD_BA before completing CQE
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	vamshi gajjela <vamshigajjela@google.com>, Chanwoo Lee <cw9316.lee@samsung.com>, 
	Kiwoong Kim <kwmad.kim@samsung.com>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, "Bao D. Nguyen" <quic_nguyenb@quicinc.com>, 
	Can Guo <quic_cang@quicinc.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

In MCQ completion queue entries, command_desc_base_addr packs the UCD
base address in bits [63:7] as CQE_UCD_BA and the SQID in bits [4:0].

Both ufshcd_mcq_process_cqe() and ufshcd_mcq_compl_all_cqes_lock() test
the unmasked field to check whether a CQE is valid. This misses a
malformed CQE with a null UCD base address and a non-zero SQID. On
UFSHCI 4.0 or pre-v7.1 kernels, subtracting hba->ucdl_dma_addr from 0
underflows in ufshcd_mcq_get_tag(), causing an out-of-bounds LRB access
on v6.5-v6.18 or a WARN_ONCE() on v6.19+. On UFSHCI 4.1+ from v7.1
onward, it can spuriously complete cqe->task_tag.

Mask command_desc_base_addr with CQE_UCD_BA in both paths so only
entries with a non-zero UCD base address are completed.

Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ mode")
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufs-mcq.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 005a70462473..10b0b084dde3 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -326,7 +326,7 @@ static void ufshcd_mcq_process_cqe(struct ufs_hba *hba,
 {
 	struct cq_entry *cqe = ufshcd_mcq_cur_cqe(hwq);
 
-	if (cqe->command_desc_base_addr)
+	if (le64_to_cpu(cqe->command_desc_base_addr) & CQE_UCD_BA)
 		ufshcd_mcq_compl_cqe(hba, cqe);
 	else
 		dev_err(hba->dev, "Abnormal CQ entry!\n");
@@ -350,7 +350,7 @@ void ufshcd_mcq_compl_all_cqes_lock(struct ufs_hba *hba,
 	while (entries > 0) {
 		struct cq_entry *cqe = ufshcd_mcq_cur_cqe(hwq);
 
-		if (cqe->command_desc_base_addr)
+		if (le64_to_cpu(cqe->command_desc_base_addr) & CQE_UCD_BA)
 			ufshcd_mcq_compl_cqe(hba, cqe);
 		ufshcd_mcq_inc_cq_head_slot(hwq);
 		entries--;

base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
-- 
2.56.1.987.g2ec0ab4260-goog

