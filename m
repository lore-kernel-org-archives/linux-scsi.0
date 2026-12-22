Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942095;
	b=T9KE2m27IM1matTRrge81ss2rR5muuZiI5/A2lbrFlcV1it4Dqc2getc/jEuPXeqLW5a
	 Zor+bv+A99XxONM7/+T6MxBuobbNTivGFeVg6WaToW1pwZ4NvAiwJnjh68O7pO3VGJV/S
	 osgNQcqHoKmAYlH8Sb2z/b/bZmhNVremTr683+lModXqOgT3lfdrEOZBuy0iSb8/hH/Ed
	 j+Ifr7O+izTsmLRwjIRwFpmxqFEoWF9wJEBDaLbkcwSHAyWctQtMVMPuXiiMaIEiSZdrN
	 OHbJ/BYlsH+vJyZD/ic3RhsdEH2ylto6AbsXUN0/5zFXsjjDTPeezy+nSYNCZQIccWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Zq4KOgahnZ125L70ukLVoRozxEJ5AEZYXT7FMBn9QNo=;
	b=JTGCY4vd6rnUzZ4nCWP7mH/b6epn5K+/Qm8D9fmzuyRN/Imv+5Kw02ghrD5JmjJXi8oH
	 tv+t+2Rzndz8QUhecb8vg0C3/9jfmwnTGADo3DCW2ABN5ZjbsFNEIOv5ROlLNGCrywIFo
	 ct/E1rDvCH6XUxzbNvDJRUtlCW/zhl7S++yxwlC4fR+rqrCoTMjob9hFRgJfcBBjaG5Ie
	 GhyVI+fSk+wAj2PYIGhsffAmu7zOaEzgrhj9qHVcgrnlvPgc4LIPE7gS31f8Fmih8OExu
	 u23ppvTyutGgrcB/ln/RkoEwflXHaN5h8D8yojk4nrmR283MjMFKR6fsnZcys0lNbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MgavaJqR;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91B0606A334
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91B0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MgavaJqR
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e1b177df04so609266b3a.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 04:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942094; x=1798546894; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zq4KOgahnZ125L70ukLVoRozxEJ5AEZYXT7FMBn9QNo=;
        b=MgavaJqREQ2KOd7lLsgs00Ag6aqT9LOT8SkRePnvTfXykKbyRIqVmgp+HKpYhfrve9
         JAjHqluD7qygDyPUQQkRZk1IiQjNakBMxXJvlCvkffXH48bLXtyQWwYkJQK8weRQjWxd
         Ge5skfjrWDCDhrWSTM7srSr8sFIwkgq0MPZXPz4+EKl4zS9seHmLYJ1y3+c7EQmIGyPZ
         6QBHKz1z7U/KKH5dyTJ7ZOixvKXrYY2SJ9l25MnVyA8J/N+lODR64ye1dIUa4QUNtS5x
         CybB7YJKHmWdo9ykmK03Ks9Eu8NKfdMVRQkh/lDc1Mlh7Mwwfk80oCnDhxJFzqRmwD+1
         br4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942094; x=1798546894;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zq4KOgahnZ125L70ukLVoRozxEJ5AEZYXT7FMBn9QNo=;
        b=iu3dm1SfMah/7jMmCvg6eIlVPxVY3EJRoiAHTsaf7NwM6hOdAITb1BkTpMu1sorbCy
         VA4ycP3W9x9JtUnHtJ8p5jTg4J5syHJAZSLt5OELPJaLCge+51eZJCnBJgpzR+69/BQV
         SGzN0A4f0jlUbnlK8yqIdXzZ2SwQxvuJQvYNaQrsDMVlXUtSi2iyYHchjevpGVi6QdDl
         iUR2DyK+Qs3L7aWAEUWUrTnBQNxpoZ38FGLdMZiULApiBOQQhu1hM+ON0z5HNVt5cm8D
         ZfF5NzS7LFvLL4jf2XJy8t6+auwM0iAcDrMWkbvaiyd7XK6br3ME4TVRAfQZIbg5PI1/
         wCzw==
X-Gm-Message-State: AB4q+uGwL5gUZslRqkhNTcvXDrK1YOFYoLwGa8qKitTxg2Wbbyx7/IqR
	uxXaRPhsDT04oMY/g8Ia/RIQSqhSRmWDF8LH8BAQoiNsd938SydLu4j9tM300jBMdAR9K4fHE38
	Mq6p4H4kZuIZOCTWOcN8MFPQEIUXP+qPdL7bppkVUzQfKJJMANsB0wffchMVpl29+0/wm80uw77
	udkuET8N9ubcf5FYvLb+DyezT0unXuGVE7l/MaMQ1d/sop0nSfDHOV
X-Received: from pfeu14-n1.prod.google.com ([2002:a05:6a00:c0ce:10b0:8ef:412c:37ca])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3cce:b0:8a0:76ea:36e0 with SMTP id d2e1a72fcca58-8f274dfcdacmr1590290b3a.40.1797942093656;
 Tue, 22 Dec 2026 04:21:33 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:54 +0800
In-Reply-To: <20261222122110.689729-1-powenkao@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222122110.689729-3-powenkao@google.com>
Subject: [PATCH v2 2/9] scsi: ufs: core: Skip MCQ CQ polling in EH when HBA is disabled
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, 
	Stanley Jhu <stanleyjhu@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Stanley Chu <stanley.chu@mediatek.com>, 
	"Bao D. Nguyen" <quic_nguyenb@quicinc.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Before host reset, ufshcd_err_handler() and ufshcd_abort_all() call
ufshcd_complete_requests(hba, false), which polls CQTPy in MCQ mode via
ufshcd_mcq_compl_pending_transfer(). When HCE is already 0 (e.g., after
a UIC_LINK_OFF_STATE suspend or failed resume), hardware resets CQTPy to
0 while hwq->cq_head_slot stays non-zero until queues are re-enabled,
walking empty slots and logging "Abnormal CQ entry!". SDB mode has no CQ
ring and is unaffected.

Skip MCQ polling when force_compl is false and the controller is
disabled, respecting UFSHCI_QUIRK_BROKEN_HCE. The subsequent reset reaps
any remaining requests via ufshcd_complete_requests(hba, true).

Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ mode")
Suggested-by: Stanley Jhu <stanleyjhu@google.com>
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufshcd.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 0b3f3cf5a9ab..bc0cd8b674dd 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6159,6 +6159,11 @@ static void ufshcd_mcq_compl_pending_transfer(struct ufs_hba *hba,
 {
 	int i;
 
+	/* Skip CQTPy polling while disabled; hardware resets CQTPy to 0. */
+	if (!force_compl && !(hba->quirks & UFSHCI_QUIRK_BROKEN_HCE) &&
+	    !ufshcd_is_hba_active(hba))
+		return;
+
 	for (i = 0; i < hba->nr_hw_queues; i++) {
 		if (force_compl)
 			ufshcd_mcq_compl_all_cqes_lock(hba, &hba->uhq[i]);
-- 
2.98.0.rc2.307.g244b56dba8-goog

