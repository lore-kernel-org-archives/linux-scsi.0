Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497288;
	b=eAlUtZADz29yyvWEXOMBaFhjmJ1Sd6cHtAJGea4aG1k3Q9ab3Lo/znhyCL/EHz3VCutl
	 qa/K3K05wqH6Dh5IfIrab3As5MfWVQ5BbZOgVq+n0azQUQvAPRah6+qvay5IErWmoEjJs
	 OPeO1QlwdpmVpBbPngAjLpPJY+RhZEVJ4tCCqOLV0OapO/zxGTZ6ER3T6z6iI9z75Ljcg
	 pesdlYwGELKYBF4dTTfEvXBIdguKt/Hhq/JZfoxWGzc9fyO1IR6ZUcOMaIik33CSIDMZF
	 A1BYoqbOBJZ9sm0hLL+ZSVV/HntqkOBjG/5suARXWWh76hAxu4yWA05CROkA7Cn2bHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BrpoI+WHDJr+Jx1e5AFoWYnN018tPsMczw2U7v+eoK0=;
	b=qBgIY0TmQcA9oBIISVIy02vu6L78s8CCsdEFTuntVI2lMwn3PkiBYSQZ5Wo2K39Q9xoR
	 ErW4fUQLFNsW2qm0sYP4Vf/Iv+9UEGwkIBtA7/DvUqtpFrakwSANB1eY1B9/9bBC78CQC
	 YSPr+R6h+v6szAgq3JzbG1ymE063eT0hIFItcCvQJiPvZJpwHsYJfcZCjwIF4VSvJROJ0
	 UGff419uarRcku7iuI1C0uy+hXMNWrMTmqsKvwLjcZ8arENpvOGf+HpoSJ9FE7kR2r6pX
	 532RnX2tkicC9dj0yJYni3VxNSLOhjYwkahgUsMDNpQ632p74VeTyUKP70vblf4u4Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VtVIcNuG;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15842606A684
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 08:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15842606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VtVIcNuG
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so426243a12.1
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 00:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497279; x=1798102079; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrpoI+WHDJr+Jx1e5AFoWYnN018tPsMczw2U7v+eoK0=;
        b=VtVIcNuGCoRKVYS0nAU5EJT7+0BNru1TFdrXjWpfVN/LA3mch/tLbAV3MtWmV0daPR
         2TROfnIt+0xaRpEO4/xPlZll5TxvjXGXTvMCR5Gd/XaXDhchXVpDFkrYdsxj30JGiKI2
         zBU4novg4YBGHG5g4mcGECHdNyDZ5TvmwhjH8350asnNPcRKHTL1oViqnfpBM+qVrrUo
         SyHhO32zt20BotKqaduMGmpP93UsQ5k5hSZlSF7bgPbl5w7QsFjQUGFyeo5OCaEn2z38
         oxEcizwDRhCFGryCwrA1Gctr70noGL61ckWSlrjeXIFl4fwbcR26x0kau3POXd7ILUfk
         uEYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497279; x=1798102079;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrpoI+WHDJr+Jx1e5AFoWYnN018tPsMczw2U7v+eoK0=;
        b=HDhk3mfGAxFf4MOvS9VNrlW+tyu5WQiWQ881pOMSjv79sYqV72nMMNPTezEMfzUXOD
         tV908kzTIZrmjWGHrcy5Jhk/hPINBWLgkvVM+iFVzarFas79xnbnlQX2D7Y3L3KRUqz8
         n/t1+tjUAAAiFM+YsjTqhjE19shGf5vuCr3EYtMXz+aa9Swb+IGh2bclK7bA+ABYXhyJ
         GxJbRWIxjSbWNaNyc+qfej9UjwznxubAT6wjT157HB3wYZxt+f8z6vtEmnlnp+6fr+iw
         LvG8tGQLIzToVgdPFKRDmqNCH4A8Z8pRv2fs007M4MSNM8B+6Y2a4OE5ygGWCJulL2fJ
         Hadw==
X-Gm-Message-State: AB4q+uHWdcnOkP2nHw9E1sX2MXYp+ioM71KKqJpJJ4Ntwq0UYjL4fn6u
	8ljieDa29VIp88pfOvyP+w5n2SgNNAuT+XsLmdNE5878TzrJq20IOCG97IszdD5dbVb6sRBfOIE
	OUpDLZI8zYhY1M1oFB8WR4K/m8NynxpMDq6sBAmsC2xgqIPu0kJEFq9pgZsKw3cPVa+9v/bN6FX
	j7+FBDllsBl4JVrft+zVRNSjvBT0Sg1dBQZxqTo0PSqAnsERD/4whJ
X-Received: from pgij18.prod.google.com ([2002:a05:6a02:8412:b0:ce2:e25a:dc2c])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:e081:b0:3f8:99b4:bef7 with SMTP id adf61e73a8af0-429e58fe1a3mr1409419637.7.1797497279129;
 Thu, 17 Dec 2026 00:47:59 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:02 +0800
In-Reply-To: <cover.1797408126.git.powenkao@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <1a9a5c3e1601decaab5c8d9e30fa823f98fae8ae.1797408126.git.powenkao@google.com>
Subject: [PATCH 2/5] scsi: ufs: core: Skip MCQ CQ polling in EH when HBA is disabled
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, "Bao D. Nguyen" <quic_nguyenb@quicinc.com>, 
	open list <linux-kernel@vger.kernel.org>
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
index ea5454b2eaf6..f5c193292639 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

