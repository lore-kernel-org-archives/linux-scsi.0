Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942074;
	b=JsBzK0BY751CYPEYDcTQpjLQE1PZA2rhoeb4CxDtPrCJn1VTFb1oEu5sGYZlZOTFhcM4
	 JEz7w+qVGAKbjPbDowtcbR+rC2Bh4ln3K3i052syqctjNraqFI9asiE0RF5NMNLyDNrl8
	 8wA/HwsF9gsIRmWki93v0M7i+bJfr5qDZ7QlBpS0I+kg0+NRBUu+JqHhfD3WbZLwfynrA
	 d6udN42vvV0bUGaLjL1obZBiYDV7M/CuQ7lfKFrrViBddfPDXrs9FOU11qNC12G5p0zkY
	 2t8eeTC0huhuBOs8fMeQWdxTZxVSvpZKbfB1hKcC5Jre/fffwMnjl8bqkO9oxWbYioQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=mHKCeZ4qjYfGGu9ltHtGTCJfjxf7mVp7kxtf+kxt5oI=;
	b=u9XrG9AMtWcMN6lYi1maf873kmyZPrPHCCMaIkBWOiPHZRLTMM+Gyb5fo8P6sMCLlx7z
	 ZdimitJ80RrVQjcDAph/XuEsBcTUZmfBfj7V27depkLiK1VMcve2CK1kcQk65/6tM65iq
	 U//MBDFv+roM9OaU36ktNfJ2lEaKuuNAN5RSsrCBeTXXMEdJhkai+WAgM4ty5UUweRVij
	 RbcKDld7VAayJTOgKUP80fiK/3fLC+PXe2Iqp0lgBqm7NOcWWvbGOiJ/vR0Y/969rFZja
	 6moiU4SAgVDZNwx/qkl7F9X5RVkj1/l6SLRC3q+yTI8NYKf5EbKN6gIcGGD64FdpAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PeKhdDcv;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCE7606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PeKhdDcv
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso660388b3a.3
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 04:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942073; x=1798546873; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mHKCeZ4qjYfGGu9ltHtGTCJfjxf7mVp7kxtf+kxt5oI=;
        b=PeKhdDcvJLQROnrqmlQovS4Za8NaCMTGgxwDwU4PHc0zNXSXI35FtDTkmLK4h2qCqk
         alS7FkTgGa5A29+kFjksDQX4lsGpMvf5M4g6DKYLPf1GBzfp3S9FQtpOkuCC/0UYNCSG
         ocEX4mFTfVtUeqF8H2bHKeIeZayrzAjNKN9wyTUCYKS6/o935KMJFC5iZm6dSw1pjKYf
         QqmxtZFtWlNxBL8JfMiUNNS6+E011q9fQn5d/tudrKO9fYF6ZKWrGdtVBeG3ZnG8GloB
         v3AlEw830cxm3FQEKS8d0eTxkUsLew/ymEO2VRJ590tx1bMudcfuQajztonvg6QyxgoJ
         gbxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942073; x=1798546873;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHKCeZ4qjYfGGu9ltHtGTCJfjxf7mVp7kxtf+kxt5oI=;
        b=HmR+pZ+9FC192jUlbzolCdIlYyBsqO+X1Uy+vpF7Tt01Vi2k1bXKhZYg6jNw/xFA3R
         oE2jexZWVc1qjTW/v1+etnwnH2H3J/m6tDl/uQOB1UFgUqOM29QzN/8tIjL3SrNg2Yv+
         J1DZ6ZM0iHdoOv63o7WvkKdwJJWEDBuwCvB7CklxdKm+N4GhUm6wpjeY+dtf2KZpfm3f
         4Uy0y+Ws2kEOJZgGVqcnp8W6+c/QJRZHMKiobDhWb4jKoPQGkFV7s0tmkHTVl0EMP8l4
         iEUL+i/MDUwi9giE0q1xzQtiPnLn/BLMBziKUCfSwBUivk6CioXkn2eXKjZ6Vo5ph4Pp
         uYaw==
X-Gm-Message-State: AB4q+uFOlnb3H7v1phvHRgglUaekQ1BYOACsQ4NUvJRIOdQx0dRUL1gN
	0tVsREYylcdf4XLWo1WTQeqmTojMOGZvf7om0OsYK6l+dVKjJIEafDo655E/sPFg7ZcnWN9WxZ8
	jo7nNvWvFLv1CyD1/3wGP3N7i2PhlxBMBrRQGgi1SOXfehSqHOPIY85p0kwrgvta5Pg+YcTB03w
	Qh4tzG7ldzK00NQsk2AIIFSXdFWG8onnCXRNRpiB9Jg/qO3QEtLUmt
X-Received: from pfux21.prod.google.com ([2002:a05:6a00:bd5:b0:895:484e:a34e])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr1581787b3a.7.1797942072574;
 Tue, 22 Dec 2026 04:21:12 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:52 +0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222122110.689729-1-powenkao@google.com>
Subject: [PATCH v2 0/9] scsi: ufs: core: Fix UFS PM and clock-gating recovery
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

This series fixes UFS error-handling, clock-gating, teardown, and
runtime PM recovery bugs around disabled host controllers and failed
W-LUN resumes. Per v1 review feedback, it is split into nine focused
patches (one fix per patch), ordered by dependency, with -stable floors
from v5.10+ to v7.3+:

- Patches 1-2 fix stale flush-recheck cleanup during PM error recovery
  and skip MCQ CQ polling when the controller is disabled (HCE == 0).
- Patches 3-5 fix a ufshcd_hold() hibern8-exit livelock, drop an
  obsolete clk_gating.is_suspended toggle in ufshcd_ungate_work(), and
  keep clk_gating.active_reqs balanced across suspend, resume, and PM
  error recovery via idempotent helpers.
- Patch 6 stops eh_work and rpm_dev_flush_recheck_work synchronously
  during ufshcd_remove(), clears stale scheduled-EH states, and returns
  FAILED from ufshcd_eh_host_reset_handler() during shutdown and
  teardown.
- Patches 7-9 fix regressions since commit eef1d74bf88f ("PM: runtime:
  Only set runtime_error on suspend callback failures") by disabling
  W-LUN runtime PM during EH, activating suspended hba->dev, W-LUN, and
  consumer queues in ufshcd_recover_pm_error() (marking the host
  UFSHCD_STATE_ERROR on failure), and scheduling fatal EH with
  fast-fail -EIO retries on __ufshcd_wl_resume() failure.

Dependencies and prerequisites:
- Patches 1, 2, 3, 4, and 6 are standalone fixes (on v7.3+, Patch 1
  covers failed resumes with runtime_error == 0 once Patch 8 lands).
- Patch 5 depends at runtime on Patches 3 and 4, and needs Patch 1 to
  build.
- Patch 8 depends at runtime on Patch 7, and needs Patches 1 and 5 to
  build.
- Patch 9 depends at runtime on Patches 6, 7, and 8 (and contextually
  on Patch 5).
- Based on 7.5/scsi-staging (branched from v7.4-rc1; see base-commit
  below), which already includes commit 6da1bc55c060 ("scsi: ufs: core:
  Keep clock-gating hold on failed W-LUN runtime resume").
- Hard runtime prerequisite for Patch 9: commit 657d7c48b84f ("block:
  Keep RPM_ACTIVE in blk_pre_runtime_resume() when already active"),
  merged in v7.4-rc4 and not yet an ancestor of base-commit. Without it,
  repeated fast-failed W-LUN resumes double-clear q->pm_only.

Design notes:
- Patches 3 and 5 intentionally replace the older ufshcd_hold() case
  CLKS_ON retry and early clk_gating.is_suspended = true assignment so
  failed hibern8 exits and failed resumes do not livelock or leak
  active_reqs.
- Patch 6 intentionally avoids taking host_sem directly in
  ufshcd_remove() to prevent device_lock/host_sem lock-order inversion
  on PCIe hot-remove.

Together with a follow-up 2-patch series centralizing PM link recovery
in ufshcd_err_handler(), this continues Stanley Jhu's earlier UFS PM
recovery work [1][2] using a different approach.

Link: https://lore.kernel.org/r/20261112051542.1539779-1-stanleyjhu@google.com # [1]
Link: https://lore.kernel.org/r/20261113111202.3551341-1-stanleyjhu@google.com # [2]

Testing:
Tested with the block runtime-resume prerequisite applied using a
modified QEMU UFS model with fault injection (MCQ and SDB, with KASAN,
UBSAN, lockdep, and atomic-sleep checks) covering runtime and system PM
levels, clock-gating cycles, fatal-resume EH, and PCI unbind races. Also
backported to v6.18 on two UFS vendors' MCQ hardware using auto-hibern8
(UFSHCD_CAP_CLK_GATING disabled, so Patches 3-5 were exercised in QEMU
only, and Patch 6's ufshcd_remove() path was exercised via QEMU PCI
unbind). Hardware runs covered injected fatal EH from runtime-suspended
W-LUN with overlapping wakeup I/O, injected fatal EH during fio MCQ
runs (up to 57 requests outstanding at reset), system suspend/resume
(pm_test=devices and deep), and clean reboots.

---
Changes in v2:
- Split v1 Patch 4 into Patches 4 and 5 (one fix per patch) and
  documented Patch 5's runtime dependencies on Patch 3 (the
  ufshcd_hold() livelock case from commit 93b6c5db0602 ("scsi: ufs: Fix
  possible infinite loop in ufshcd_hold")) and Patch 4.
- Split v1 Patch 5 into Patches 6-9 (teardown, W-LUN runtime PM
  disable, PM recovery activation, and EH scheduling / fast-fail
  retries).
- Patch 1: moved b_rpm_dev_flush_capable cleanup inside the
  pm_runtime_set_active() success branch to avoid a lockless status
  race.
- Patch 5: added a comment and WARN_ON_ONCE() documenting that callers
  of ufshcd_clk_gating_suspend() must already hold ufshcd_hold().
- Patch 6: dropped host_sem acquisition in ufshcd_remove() to avoid
  PCIe hot-remove lock-order inversion, gated ufshcd_schedule_eh_work()
  on !shutting_down under host_lock, cancelled eh_work and
  rpm_dev_flush_recheck_work synchronously in ufshcd_remove(), cleared
  stale scheduled-EH states, added WRITE_ONCE()/READ_ONCE() around
  hba->shutting_down, and returned FAILED from
  ufshcd_eh_host_reset_handler() during shutdown and teardown.
- Patch 8: stopped at the first hba->dev or W-LUN activation failure,
  before clearing is_sys_suspended or resuming consumer queues, and
  returned the error to ufshcd_err_handler() to transition to
  UFSHCD_STATE_ERROR.
- Patch 9: extended __ufshcd_wl_resume() fast-fail -EIO to cover
  UFSHCD_STATE_ERROR as well as UFSHCD_STATE_EH_SCHEDULED_FATAL.
- Added an explicit dependency map.
- Link to v1: https://lore.kernel.org/r/cover.1797408126.git.powenkao@google.com

Brian Kao (9):
  scsi: ufs: core: Cancel flush recheck in PM error recovery
  scsi: ufs: core: Skip MCQ CQ polling in EH when HBA is disabled
  scsi: ufs: core: Fix ufshcd_hold() hibern8-exit livelock
  scsi: ufs: core: Drop is_suspended toggle in ufshcd_ungate_work()
  scsi: ufs: core: Fix clock gating suspend hold accounting
  scsi: ufs: core: Stop EH work during ufshcd_remove()
  scsi: ufs: core: Disable W-LUN runtime PM during error handling
  scsi: ufs: core: Activate suspended devices in PM error recovery
  scsi: ufs: core: Schedule EH and fail retries on resume error

 drivers/ufs/core/ufshcd-priv.h |   2 +-
 drivers/ufs/core/ufshcd.c      | 201 ++++++++++++++++++++++++---------
 2 files changed, 151 insertions(+), 52 deletions(-)


base-commit: e9eeb9739955a406775a13bea042ef1c34a7815c
-- 
2.98.0.rc2.307.g244b56dba8-goog
