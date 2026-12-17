Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497290;
	b=Z3ff/Y8WMUpFOz+09B55xEEmvyAE6YnDm02+pykm0yMWvwFtSlG4OJqAgYJO2wXhjuZ3
	 3hvYHpXmIaBhcI8Bglohrul9YYM3V54owlpB7SLWuECXTn9oQtHXTB2DInyjjYwAk7tjS
	 UvVvZRyJVm0GttesPd1eLStmHe70cZUVNsHIt5usIs/OKhm6idL5m5dMx6hWabwppZGR+
	 /+tqeplOvAr1rBeP6pVoSp3EZ3PnYDUnls5otaWFl5cCG9wTbMqCNhGj4IeGanqwbMCEO
	 SGJtv5sVVKQQJpwl3yHAfg1oWK3Pzt9osJYZFClnpa0VTwLTRJ2AQO2rYipZlmgLTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UwCX+RnZBXgfpkpmpJa4IMzZokfTczVdcGzOz3Ng9Mo=;
	b=ne81fnFx2LZ4Bbdfmdkk4MfhAS4y9O5fWjukRVNy2MJQXx9bnHy7FUwqgZ/n2jjwi7kR
	 429ybX149NIvwCfr0HnSi/Z4tbytw/bD2KB7oWQJZV7aD4o0gkwI6XfEsQSdv1VEIeczD
	 SmX/ByfqnAhU+Jz+Ee0n5kYBvxmMcaX/JDRDJQDZOeGgy139qBRb95kCCGzBbiltx03iK
	 DveZc+/X7JEQz3lyktGIaIiPKsTBeuiCa89I1lCnDq7WxesiSINbqoESG2bskd/iVrVy6
	 J6HjQn9j9gPr3P0uUzAQWqWo0M6IwGPajsAvUughwmall5fS+ylqpQND0Oes0oGZs5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jZpWbU70;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64762606A689
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 08:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64762606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jZpWbU70
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso500379a91.2
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 00:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497289; x=1798102089; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwCX+RnZBXgfpkpmpJa4IMzZokfTczVdcGzOz3Ng9Mo=;
        b=jZpWbU70yiI+1S8JBq4r31KRyPqchkeEg+g5bltOAW2XShTE7GHX7mBDHhbs4oq8K8
         nys+ELBvq8KW4L6x9snno0s5Zl0EbOt6EkR1ATEd5NbgG27oPwftn5K+wAZWTA7qBrN9
         7zuQa+ELfVrp5/NkQYbxk6Wr2tlAnD1MaMLVYgFTS0sJMhuuiPtS6DmT5IvANRbCQvuf
         D8bKZJlXOgPK9xw9yxnXlfOv/Jr9HpEgpmr7jzwefF49lRi9RCGb65+Z7KpUr1zfeMfa
         9Az8Pz39O0/PcunbQ7Bu6MK1IBc0H8fOWSuFAzY45J1ygeI+zrisrcC3ShAQGdCBOgh0
         9Sfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497289; x=1798102089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwCX+RnZBXgfpkpmpJa4IMzZokfTczVdcGzOz3Ng9Mo=;
        b=iv+U2KitgV5pQnDO4IX4b7Ny/n46VwIHQC6O+hJ49YHcxR4AB9f/SNqTUlX/csGvEN
         +8qHWmSAqVTusX9oSrlW/Pt/dZgt4oXidDKYFgAK54PXbgH6frcxvovvpZCTrpFhgC+h
         YiE9QX0miXjYgWhAsWj2bITS67pyMoWSiTQrelbJPWBAY5572betNyoeulmSfnJVHc0B
         ZdAlKDrYLjcjEhgA6cWoP3UPZt0ZDfPZZZ778mGPfppp8lsU8K4OEKWVb/IIGIuu/Xn5
         2w65zxb5PA2rqXZN7xLhew8bPXIAG7jrR7weKry5uhSy/QORWHdAHNAL5FueZHIxPR5Z
         2xPQ==
X-Gm-Message-State: AB4q+uF0wRNYARhSpHmOyAQHfELo2GunL3vKMKaOZOTlg9Ya8Wce8A0m
	XU3IFpRWEmpfCSshQFQlM5LZ1BmJ+TWaZkrOlk03p8OekRB0R77MIwUSz5naVPnR9mKxLBLpySU
	iHVWyXkNUmOvCj/NmrhUAzOxdZtw2IyeIvLPmGcsbho2r8P5OeLuH7mf60aSo651wgOS4hLMPd3
	UnSOIzqfcG2d/c5aiBhwUSrB+3HgTi9H4tLfhMTLt7N8mw3w09LXiP
X-Received: from pfnc23.prod.google.com ([2002:aa7:81d7:0:b0:8e2:54c:98a8])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3841:b0:3b9:52d6:6306 with SMTP id 98e67ed59e1d1-3b9702df42dmr660190a91.51.1797497288244;
 Thu, 17 Dec 2026 00:48:08 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:03 +0800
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
Message-ID: <8a75fe777238c16daddd254601e35b721208f53f.1797408126.git.powenkao@google.com>
Subject: [PATCH 3/5] scsi: ufs: core: Fix ufshcd_hold() hibern8-exit livelock
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Venkat Gopalakrishnan <venkatg@codeaurora.org>, Subhash Jadavani <subhashj@codeaurora.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

In ufshcd_hold() case CLKS_ON, if hibern8 exit fails in
ufshcd_ungate_work() or a failed system resume clears is_suspended while
the link stays in hibern8, ungate_work is no longer queued and the
"goto start" retry spins forever.

Return immediately after flush_work(&hba->clk_gating.ungate_work). Since
active_reqs is already incremented under clk_gating.lock, the state
cannot leave CLKS_ON, and ufshcd_hold() is synchronous since commit
078f4f4b34d6 ("scsi: ufs: Ungate the clock synchronously"). On hibern8
exit failure, ufshcd_uic_pwr_ctrl() marks the link broken and schedules
EH when !hba->pm_op_in_progress.

Fixes: f2a785ac2312 ("scsi: ufshcd: Fix race between clk scaling and ungate work")
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Backport note: pre-v6.14 kernels use host->host_lock instead of
clk_gating.lock in the surrounding context line.

 drivers/ufs/core/ufshcd.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index f5c193292639..5b3f7004dac3 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -1983,7 +1983,6 @@ static void ufshcd_ungate_work(struct work_struct *work)
  */
 void ufshcd_hold(struct ufs_hba *hba)
 {
-	bool flush_result;
 	unsigned long flags;
 
 	if (!ufshcd_is_clkgating_allowed(hba) ||
@@ -2006,11 +2005,8 @@ void ufshcd_hold(struct ufs_hba *hba)
 		if (ufshcd_can_hibern8_during_gating(hba) &&
 		    ufshcd_is_link_hibern8(hba)) {
 			spin_unlock_irqrestore(&hba->clk_gating.lock, flags);
-			flush_result = flush_work(&hba->clk_gating.ungate_work);
-			if (hba->clk_gating.is_suspended && !flush_result)
-				return;
-			spin_lock_irqsave(&hba->clk_gating.lock, flags);
-			goto start;
+			flush_work(&hba->clk_gating.ungate_work);
+			return;
 		}
 		break;
 	case REQ_CLKS_OFF:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

