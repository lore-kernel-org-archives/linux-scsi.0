Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942115;
	b=doFd4iu2GfKb1BDj0S4k9fDh0bWcWjqhdGpgsZhH1Ul+McVbNAPgpbwRGH+46CfDc4hN
	 NeX+kNwKDkKekfT3ok5h37mHSJHoS9BX75tWIfdHGuTg4CBb2ixM8m95wVyNPWd5Gh07U
	 WhNdDfMW8t5COclhiQzIMOUu3wev8vsvOHFj0ofKxd2hE4ytOjhmY16sn+Ltpq0yBY7sk
	 9kN66h4Gktr2PUwCPSJ3i6xdKLJ5DzoFy5vkKifw9YS/Hc4a1Loroa7H2jxyosnHNQeaG
	 WIIEAZEg0oMNDDKvZmESxCTOi5664vZu3SLcQr9qEAVFH/s37InknKBA5pChGhvzZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RDz3ajOivAPhOLXDJIieIkonYA6JQqSoHn2O2+orAG8=;
	b=H/iwVVuGachoiw/dyNSFcVwwssKLA9BjCRaDgoRudKk3FxGnoF7UQ8A6i0S3dnu2YIE1
	 46pmsdrZWH3LY9qOP+cIK0SXpN5+Uk2QX+L5OVF6Ar8eRUArBj0Y0wxggDP6p59OYFm3q
	 8XTVQk7lLOCBSdqf3ee6CYmRo0I3FCO0EqHRsnTW7nwA8h4pZTvL3fe+c9NZHPD9GmrwE
	 GSrfuUInDz034+RH9EOMyDM3RxMCCqcgE6OA6++jZJJVpXWulbBgG3/Ld0QLB+1wREYnk
	 9wERbLuF7cEB47L3gr+lOJ5vR7iz5NwSsynbCvXkspWHziNXaYgSNYwYXYVsI6GMsuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LS5pvQWT;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C713606A334
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C713606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LS5pvQWT
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso782617b3a.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 04:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942115; x=1798546915; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDz3ajOivAPhOLXDJIieIkonYA6JQqSoHn2O2+orAG8=;
        b=LS5pvQWTE1cYTHyL+eTGELT5FCNQXmW1PqDYQ+euPfxvK2bs7vHEUmjHqONmHsBABj
         FXBD7GKICy0TTWz2PmLeb8GGYG2lIcSmprYZBGljKLB/8YZBU7+KnAnWLob9T8hWVF3w
         Ik8v84MlScLFZ50es6Ie3Tbmn+lToGeZlciMXEWq8vbyvyYMCCXvZtKl80v4fiKPXmQU
         J/FIEW2kWGvXbm0KKTRInEjEwh0TW5PKRTC67eTz9xmp5XyBhu97ZuVvicHx1sV/d/L2
         h0TmelIYwYyx9GO+Z+sLZzF0DSUbP0RZ3j/Ozswv62+seqAOliHY4EWLGa4FzYJ6VzKB
         n9Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942115; x=1798546915;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDz3ajOivAPhOLXDJIieIkonYA6JQqSoHn2O2+orAG8=;
        b=cQBWRE7+bscyBuWOBofE6OZRh/6sr1DRJ9zNSLS9BIqCDvgpNoPsUzdRyVpBAHVIRI
         dkL05kuPQsxpTM0FRMMe+jthOod172/j1i3nNSfYXvHhw+Me/ncM90w1Wk//BUnNzFPf
         /tMjdgo9TfrdEPblT438k5NaJORhw+ATiSNxEEqWcJpj+Ja8A+X/SMRBsRV51p+hqKKX
         BY8ncJ4PeHvWfLF55Z/coBG386Y1ZfNnwaWK0b/ptiv3iraoATvc4aaIWH3gcxD0RL3b
         WB4GxcKe3zNk4hcExMMbAUhhssLqIciqMb9MbrGnd79p2ffiH+QnFSUllCrhREWs21kl
         CZyw==
X-Gm-Message-State: AB4q+uG8fIbTE2UYnd5uzb6t6jSr+uNOD/kriBqEiqIIxzBRlZhUJt1k
	aU8V7G9yCp4N6HopcskHi7UPCdV21nGPUzDuJ89GQ2wTdtZqJGNsSn+SFT7LFD4Q141r83yiMk4
	4JhAMsaxdg+DH+2Q4z9B5FaCkqG9F0zuDi5/Z7hru8PWIjssl+zLkiI/0RYMfbULxf7wHw0116X
	FdPWibVg5yCPbRwyPhd4KdwSC+DDgacOft9VfhUWgcOzHhjO1fY6as
X-Received: from pfoi22.prod.google.com ([2002:aa7:87d6:0:b0:8b5:fe4e:af1c])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:430b:b0:8b5:a10a:a3d8 with SMTP id d2e1a72fcca58-8f274dc17b9mr1727829b3a.53.1797942114597;
 Tue, 22 Dec 2026 04:21:54 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:56 +0800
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
Message-ID: <20261222122110.689729-5-powenkao@google.com>
Subject: [PATCH v2 4/9] scsi: ufs: core: Drop is_suspended toggle in ufshcd_ungate_work()
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Sahitya Tummala <quic_stummala@quicinc.com>, 
	Dolev Raviv <draviv@codeaurora.org>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

ufshcd_ungate_work() toggles hba->clk_gating.is_suspended true and false
without holding clk_gating.lock around hibern8 exit. Since commit
078f4f4b34d6 ("scsi: ufs: Ungate the clock synchronously"),
ufshcd_hold() increments active_reqs under clk_gating.lock and keeps it
non-zero across flush_work(), so the toggle is obsolete and clears a
PM-owned is_suspended flag when error handling ungates clocks.

Drop the obsolete is_suspended toggle from ufshcd_ungate_work() and
collapse the nested if condition.

The v6.5+ stable tag relies on commit 078f4f4b34d6 ("scsi: ufs: Ungate
the clock synchronously") keeping active_reqs >= 1 across flush_work().

Fixes: 1ab27c9cf8b6 ("ufs: Add support for clock gating")
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufshcd.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 829462a3e35d..605bff02526f 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -1961,18 +1961,14 @@ static void ufshcd_ungate_work(struct work_struct *work)
 	ufshcd_enable_irq(hba);
 
 	/* Exit from hibern8 */
-	if (ufshcd_can_hibern8_during_gating(hba)) {
-		/* Prevent gating in this path */
-		hba->clk_gating.is_suspended = true;
-		if (ufshcd_is_link_hibern8(hba)) {
-			ret = ufshcd_uic_hibern8_exit(hba);
-			if (ret)
-				dev_err(hba->dev, "%s: hibern8 exit failed %d\n",
-					__func__, ret);
-			else
-				ufshcd_set_link_active(hba);
-		}
-		hba->clk_gating.is_suspended = false;
+	if (ufshcd_can_hibern8_during_gating(hba) &&
+	    ufshcd_is_link_hibern8(hba)) {
+		ret = ufshcd_uic_hibern8_exit(hba);
+		if (ret)
+			dev_err(hba->dev, "%s: hibern8 exit failed %d\n",
+				__func__, ret);
+		else
+			ufshcd_set_link_active(hba);
 	}
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

