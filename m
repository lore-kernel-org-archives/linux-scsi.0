Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942104;
	b=X26gdFcuU37HLBZGiKK4qO0BiBuWZffCuHePAYN43aCSyF3IYXlhq6uEUfGTlSDlKx6q
	 DzT+kzkaI9+IwMwhVupAjh0dkOpxvQyYxw9Th83EGO92Jpd4rJmINPlSoalBmzbPYF75U
	 ycctapT3QhWPjoLCQMgXrzZqgNDoWpyZ40EwGA//87FooMetCJKdQbq94mnDIk5ibC1R1
	 XiHXrGomzXRePfAClq3vo2JNjzFQf6kh87lV/elHdhTjdrEag6g16Cm3t+dAdb0jiueTK
	 IApir5ZCtGIYrPHXegkfNRWjE3w+d3xav1AHOT165SnMoGRpx0zxl3tHXb5xkVps/sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rNh6alIJ2rHY90ytLyaSHgEG3JA6nuJJpoEtiOEYlZw=;
	b=FS2bfpnz789IxOOaaC3qrdhtQSj1eqRlrZ1zJTVixcj5DYwWa4wgOw3cQLaSXv2lKPL7
	 vOLFs5dwBY7l01g2SUXKhG8a7CoM1LQpL4cYJ+i4At3g+iDTMPSgBja2xWxjVn+B4qkol
	 HVCswxuWYda07zSPTTik+yV/vJQ6RamSoRec41iF/uslDimxikWTWnp3SW4yaIx9D2rJD
	 t1xJgq2EPMQzp7JkleaesMebKxbtL5x5Nbjd+tje7XMwCdL0BvwV/p8mmVgFlymi9yfl+
	 mkd5GiyW9j+SElLj8hzCrLxKHgnjQoAKKGSvcMNaai8kJeEmlLMdQVfj/4MRx4eTcCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o7vXp6SK;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C29606A334
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C29606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o7vXp6SK
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso532274a91.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 04:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942104; x=1798546904; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNh6alIJ2rHY90ytLyaSHgEG3JA6nuJJpoEtiOEYlZw=;
        b=o7vXp6SKlhBDcmoqHvYIkxRdu9AKbpkOa/3Nhu7QjM8X7imcjUlevAvNP04FJJj4t0
         zjmAQVF7HKp+FHOFAYVXj1ddTmW1eXSrYqReMnpCJzKhH2xU01pNEiIP8JOSQ5gnzxDd
         yOQt39gS48HMlufN8F9GYo+yu+RKT7Uufr3uD7Ym6CbejU905UKNsG+2gUfOfxUXi9Nc
         b0yQW1YSR2y85uhVW5nEmUjDbRApMHM5wEjaqMJWLK6xs7bTu+S5j2onoql3KHbjZjad
         w9DqrwDneL3/Rgt7RwpjwnSZJcdxPE3KzIDtBC6rBGMGiScMPkl7AnZazrWPyoAkaZ0B
         2HTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942104; x=1798546904;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rNh6alIJ2rHY90ytLyaSHgEG3JA6nuJJpoEtiOEYlZw=;
        b=L5fekmpmmXpyg8mCE7nk8DGGesIV1gjkoERo9eAOZPqfW5OFwiOgy7jhrboONANaBp
         358Onm5i7K6WX2nB7mqa8H1SXDmRL9oRLwLGlqS9tMSgvaXFmlMUpsMjvDXEjNFqQh9Y
         x+aDmqlQx58dJuRsVpmjeI0jMZDSfaknPGVtiyrcBHtaJ3ihOjbe+zBa4UzVpTEFC/D/
         dQgxbbVsBahp2wC48ZEJkkuq5fdjymJvgU3KHoQj3eNxwl1WNUAkr4Wmz/ZND3zhd36X
         MQXRtG+14uZw2AMnKPQDSJUqUlo7pMwLMrqam4dC8nV3MUuxPe5Y1NMdO/1XKbpsjeyl
         q/2Q==
X-Gm-Message-State: AB4q+uHTOGEUMJUMW5PcDfygbI+CMWA3qUPD3mSvE6LmtvXkTSriw344
	YAIosjvhPZCZkexs/+4N19j03tstEnJByETgWMbsazurQtEmPDWbv5KLRjbwnGf/8A8hqXng1Jr
	9bYjWmIDpH19Sulbtlq8YXV3VNppr3reW9xHNt5KhzsHn4L6YynK+oXpgm3/208UhtsbX+Knta3
	9BiH+4xY3MWbXYYHgYx4VGqeL/JVhWKNNayrSMmSmR9m2wiFsvq8SU
X-Received: from pffl15-n1.prod.google.com ([2002:a05:6a00:c34f:10b0:8e3:2a20:cc77])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:dfc4:b0:3b9:73ef:d3e2 with SMTP id 98e67ed59e1d1-3bbbaed2c21mr1601538a91.5.1797942103546;
 Tue, 22 Dec 2026 04:21:43 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:55 +0800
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
Message-ID: <20261222122110.689729-4-powenkao@google.com>
Subject: [PATCH v2 3/9] scsi: ufs: core: Fix ufshcd_hold() hibern8-exit livelock
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Subhash Jadavani <subhashj@codeaurora.org>, 
	Venkat Gopalakrishnan <venkatg@codeaurora.org>, open list <linux-kernel@vger.kernel.org>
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
 drivers/ufs/core/ufshcd.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index bc0cd8b674dd..829462a3e35d 100644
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
2.98.0.rc2.307.g244b56dba8-goog

