Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497266;
	b=qL/4CNN3KLzy2s3FR5keBkPafH7N4xGBQVavBCqY7HSa6eOnyVieTwrmi3N4w5m5sTOJ
	 QPCDyqZZHBGhaUVf8b/wSmNgVRNldbYCvr/aerOt/ViFsiSIwBTQRQzwNV+Erau9gGVxU
	 vzOiHU50cp8SMqNB44WFldaDY7RiWaXJiL272pJEhfYE8pIDvG0SRns8GJRmjP5Lco6BL
	 9TxUdpWXVjh9CIjxBj+7PJuJXsIQagom4OxBOG2d1E1o0fvk+EdDHeVo7Gyag+hzHkgHT
	 wVVuc/c+HzUUfR4S6b6VgV51vLUfcAu+ZNcgEg8OsJ9O0DRcPVb69WW2MvCU7vYDwMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=gpaD3109tv31lT7Ah0UTJPompWHcpYbSl7OBccn56Zo=;
	b=BheOEUEq+rmEYL3Bc8zMfZJP8rFocJrwI3L8rO+tZdIZHbXsW5f0aHPBlH/Mv24nYbOa
	 ufWtyfE1S9prxKV6hnsEqmbMqlm3WlTgrS9tfi397oyK3tfCbTGmYxzwuhGUReOnOpbb2
	 LRkhGxooJkZusXv+EDjh0NpNVazd0dC5KCAULDb+wNTBKutguKg1L999I3s45+1/yYnGc
	 LyInX2G6UMxP+SAhOAVRUSlmoR/IeytxSLwZ0WVCG+x1TpILDWaOL5/7tZKo75yThHKGU
	 2viN6dQC+8Mu17V4NytA6bVF9zsAUTgqvYHoqazvSfTdy4INVC1sbpNZk77A+Oe5KKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="cgPqccn/";
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261EC606A68E
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 08:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261EC606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cgPqccn/
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so762953a12.2
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 00:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497261; x=1798102061; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gpaD3109tv31lT7Ah0UTJPompWHcpYbSl7OBccn56Zo=;
        b=cgPqccn/DcSuCSguD9HtcXsk6wuBXhn6p7pcPZFWWEZKUR7eOtREDfpIp0Nd8xLHZn
         SPcj9erkItRT4gfxOM4chq2QjPoUx6VeTVxa9y2jKUerE3pgcZnacSx8ZlKz4iezXqKG
         iDBkU7D8vNF69ctvDu3HIs1QiRM4MNsnticvlh1je2d9N/pMwOxRIDIuOz+V9cHUZ7eD
         17T2xLobUlY1Kr+zKlE7PmxydttDiCUhBBRlpmULqBgk0AM83SRU1uNpsPe1DpGceHgg
         9yiyP50ekNe2je4WgsaztGLR9fH/On+62nvSi9rtulTUEqrexr3XJHpbhEhos6T/H1bN
         Eq9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497261; x=1798102061;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpaD3109tv31lT7Ah0UTJPompWHcpYbSl7OBccn56Zo=;
        b=Bvgbd+G5kiyHZ8Q0lg/IkycaaW93zRgyDNkMCGW9qG1+XQbSh2mPnoio0IdCZgAm9l
         JLaR+OZb8gnbXU2Tt+/mR8spwRJSB9ox/0SIXMdRplVCPlwtxBKs/G8vqiscGIWC+tR7
         Py+HcKBhP/vU+izxCi4JIWHz2gFW6BCAtgEfjWnC73zcIXAcPC7NGbrvx/ZPcpG7rCpF
         0w2HeyTIqpHv0YD3zG3kQONXX32Hh3qjKEkkUJQ41UNbtwTVQNRAIJBoxNqn1A/u8MDx
         yChy30QUEzyPKdTY5StAzczBcYijEIEjaOCRtrB66aLn5ODxgAg218lXa89v7ouzw+uA
         LuVQ==
X-Gm-Message-State: AB4q+uG7V5MXifGMiRVHto7Hm7KvBLYaVBw4kl0AmVM8qHbzs/tatwEl
	J7YRNGj3RjArwIW6XCTFiajsm5dVkrUJZWOCEhAbKdxIyyKWqed+b8ADxP1Uy+gq8seasMJ4wgC
	uPX0nuVfWCoMSziL2a56ZyP0wNNxuFTHeOhMWRbHllNP383VW2I5A+qYueTExt5y8heEzV36FSf
	ZlRY14cNeU5jai/21qbstxbjgPCQos6yGIuDPIHrpT0TlGAyO5Rig7
X-Received: from pga11.prod.google.com ([2002:a05:6a02:4f8b:b0:ce3:cc03:ac94])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:210b:b0:3e2:95fb:8cff with SMTP id adf61e73a8af0-429e96a10d9mr1456756637.55.1797497261062;
 Thu, 17 Dec 2026 00:47:41 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:00 +0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <cover.1797408126.git.powenkao@google.com>
Subject: [PATCH 0/5] scsi: ufs: core: Fix UFS PM and clock-gating recovery
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

This series contains five independent fixes, applied in order from
oldest to newest stable floor (v5.10+ to v7.3+), for UFS error-handling,
clock-gating, and runtime PM recovery bugs around disabled host
controllers and failed W-LUN resumes:

- Patch 1: Clear b_rpm_dev_flush_capable and cancel
  rpm_dev_flush_recheck_work asynchronously in ufshcd_recover_pm_error()
  when the W-LUN is not suspended.
- Patch 2: Skip MCQ CQ polling in ufshcd_mcq_compl_pending_transfer()
  when HCE == 0 and force_compl is false to avoid "Abnormal CQ entry!"
  logs against a reset CQTPy == 0.
- Patch 3: Return immediately after
  flush_work(&hba->clk_gating.ungate_work) in ufshcd_hold() case
  CLKS_ON to fix a hibern8-exit livelock.
- Patch 4: Drop obsolete unlocked clk_gating.is_suspended toggling from
  ufshcd_ungate_work() and add idempotent ufshcd_clk_gating_suspend()
  and ufshcd_clk_gating_resume() helpers so active_reqs stays balanced
  across failed suspends, failed resumes, and EH PM recovery.
- Patch 5: Fix EH PM recovery after commit eef1d74bf88f ("PM: runtime:
  Only set runtime_error on suspend callback failures") by scheduling EH
  and failing retries fast on W-LUN resume failure (skipped while
  shutting_down, now also set in ufshcd_remove()), disabling W-LUN
  runtime PM during EH, and activating suspended hba->dev, W-LUN, and
  consumer LUN queues.

Targets 7.5/scsi-queue, based on 7.5/scsi-staging (which includes
commit 6da1bc55c060 ("scsi: ufs: core: Keep clock-gating hold on
failed W-LUN runtime resume")). Patch 5 also relies at runtime on
commit 657d7c48b84f ("block: Keep RPM_ACTIVE in
blk_pre_runtime_resume() when already active"), merged in v7.4-rc4
(not yet in the v7.4-rc1 base of 7.5/scsi-staging).

Together with a follow-up 2-patch series centralizing PM link recovery
in ufshcd_err_handler(), this continues Stanley Jhu's earlier UFS PM
recovery work [1][2] using a different approach.

Tested using a locally modified QEMU UFS model with fault injection
across runtime and system PM levels and clock-gating cycles (MCQ and
SDB), and backported to v6.18 on two UFS vendors' MCQ hardware using
auto-hibern8 (UFSHCD_CAP_CLK_GATING disabled, so patches 3 and 4 were
exercised in QEMU only). Hardware runs covered injected fatal EH from
runtime-suspended W-LUN with overlapping wakeup I/O (including fast-fail
-EIO resume retries), injected fatal EH under active fio MCQ I/O (up to
14 requests in flight), system suspend/resume (pm_test=devices and
deep), and clean reboots.

Link: https://lore.kernel.org/r/20261112051542.1539779-1-stanleyjhu@google.com # [1]
Link: https://lore.kernel.org/r/20261113111202.3551341-1-stanleyjhu@google.com # [2]

Brian Kao (5):
  scsi: ufs: core: Cancel flush recheck in PM error recovery
  scsi: ufs: core: Skip MCQ CQ polling in EH when HBA is disabled
  scsi: ufs: core: Fix ufshcd_hold() hibern8-exit livelock
  scsi: ufs: core: Fix clock gating suspend hold accounting
  scsi: ufs: core: Fix PM recovery after failed runtime resume

 drivers/ufs/core/ufshcd.c | 156 +++++++++++++++++++++++++++-----------
 1 file changed, 111 insertions(+), 45 deletions(-)


base-commit: e9eeb9739955a406775a13bea042ef1c34a7815c
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

