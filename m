Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798634206;
	b=ik9hGsvbmSfYLechgugOkXCMhMdX9HSdfpZV3MbQA3JNX1vGqjj+vQrEQkeJJWa/nAD+
	 EZG4j5doJDf43VPou24k3S3gWY1OKvOEMsA7uUC9zuxTfZnAPN/LiVfhWvRjtb3de0Plz
	 qFPNAnjdHWBC6uz+h5RiyTTPZtnx9JBK5PepiZ2lI11LV0OrTUjpyQ9yDYLMhBv3NMgQx
	 aIiL6ygLyyUwzDPqdrJ9QYtkIW57ARatNAjcrEDeS8+TFqWBUGzu2A145Dvq3Oi0cOH8Q
	 y0i2hWThyVAF/NU8wn1edQY9lNgX4LkBG0Hc3ybT+ZVPUQg7Ld2xUlmZmPdW+YaLNHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634206;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eBpDK6AHHKRO8haRbwS8nZismeInviEeeqzzhji2ffo=;
	b=Q3mozD8V3744RvxaPjZS+N6gOaFojcH+Z+NSkfnMkbPQn4y7f2VnrA8FLAkTYjcGER6A
	 w9lby46PURVcUVRwl5z5+9maH6WgOd8lWRmkn2Hih3hBIT0j3lkWPLmYSmNnzvRaxwaVH
	 xObDe8QfWUUgQrngWJxBDdqdsD9BWM5z9VMHWGLuZrRdTS9yXYkxFAVY+TGr9os8zPkV1
	 VFHwQH+rc+Z+QoPAXOTESnjC31jgAjYQYXSCDNRDm2UghkyLk5hVlh5SCqjSWIE4fOcO9
	 JT+97lcfM/RkRltNKRHEKUGsbpBznO2+oL20ys5g1VFD5BYBfKA8qhCJOcoTr3ZjflQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRcOfQpK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A6E606A31F;
	Wed, 30 Dec 2026 12:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRcOfQpK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798634206;
	b=l1MZgbWTQw628PCqEVbLQSmDUy+s4cHeVsO5KnTgtMtXXZ4wgcLFdtRAXf529XAPSqhX
	 SYlyXt6Z3DUg4RO4pbkwkMC6e9l0WhFqjJvu9VPvlBxjKkkhSFwdi76etDLSfzXkmkmf8
	 rwVHXsTWgDOZkhlKojDe/NsaWOVjGFMIkKNWYheD/UkZ/3Kno3qQsXoduQD1sq3YgCo/M
	 aKnQXFKaNCaj94CNN4byXLKQbvdD3kjmJrKpA897ZOMQ34ptYUfZRNbVvHBdSAI/oyhMn
	 pT+YxOkNW2rzyVFk4TyCA8exoxLDwziY1PxCLR3W3kH/RD+loSDdREMc2DY52rCjW/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634206;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eBpDK6AHHKRO8haRbwS8nZismeInviEeeqzzhji2ffo=;
	b=qH5o31nDuj3exAoHeYY86Y4qTOHa22jIs8FUoYMwxEkC42P0QVVJ8BiP6n5xsQuyOG05
	 /c44DC9Cju7NBpXH93GAwpNR79IjzVJ7/LCYQeG0JrYuIntsewvipDBOESd4dt9xFQAwp
	 gkkqzIpKTHOAMS5x/ZbIt93SYyk7/xzAcUgDcvH3eeGajrNsS7Tua5kIhGRcrcbKVGuUm
	 /22B8xMb2cF0OtmNd4lJqhV0z1HJzwRJWtQlQ+zZivy1/PCPWzdGbfj6sO9ODycb630pV
	 fDQAY2em77v7iSzFvBDPXpyGLbf9qxGgcfgY35QfUfgjfTOlAOBxpsg94QKBWWszy8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25C181F000DA;
	Wed, 30 Dec 2026 12:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634206;
	bh=eBpDK6AHHKRO8haRbwS8nZismeInviEeeqzzhji2ffo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cRcOfQpKBqQ0K0JsBMYRVuS1OwnFN5kyJ+Ol/t/ngnviVD5AgCBSByM8VXE/C/OgQ
	 XeTupxEnKdhSc7WMJauXudGm//37iPTWA0A9xAvqclhDu+u6N7KU9J2RiOMIhjbX1a
	 NpjmtoZX8YMJXvF0raTT06ZmblHHs2jC7CmhTRVp2n2vTwpcqhYkFZzmzTP7ZrOFW5
	 vk25CUwvwUTJnNpdSei0Cu93wvy12wFaHiRM6uYAWfazfaW4GzTcqoQS4IeZt53PhQ
	 rUpA52vT/v1eP3pfnr4iXKUh+zI3yH1bLCFHyKIZhbgc6hY/ZN/v/cv3X3GYN4d27K
	 ewliGM7YwQ+rQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79D9158B2F;
	Wed, 30 Dec 2026 12:36:44 +0000 (UTC)
From: Sirius Crimson via B4 Relay <devnull+crimson1984.foxmail.com@kernel.org>
Subject: [PATCH 0/3] scsi: ufs: serialize MCQ recovery and propagate
 scaling errors
Date: Wed, 30 Dec 2026 20:36:36 +0800
Message-Id: <20261230-ufs-mcq-qcom-fixes-v1-0-dd133bd72a8e@foxmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANT6NGsC/x3LQQ5AMBBA0as0szaJllCuIhbUYBZFOyEScXeN5
 cvPf0AoMgm06oFIFwvvW4LOFLh12BZCnpLB5KbSpsjxnAW9Cxjc7nHmmwTN5Eqtx8bWtYU0HpH
 +kL6uf98PT6+wSWQAAAA=
X-Change-ID: 20261230-ufs-mcq-qcom-fixes-2dc411b98778
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Sirius Crimson <crimson1984@foxmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798634198; l=1857;
 i=crimson1984@foxmail.com; s=20261230; h=from:subject:message-id;
 bh=TMiBs+af0buCuS1bHdwOPC4Fu6NYwmvjEkvzbrnWuAU=;
 b=5oAH1IRDXq1ckyeWtesn8e9TAfZI6uXhSWwkvDOHrxHkIB5qCWzowZfNm7EvL7fIe4/wK8nRL
 LisWE5D0FvyBqI5kWoTWEZuSR1lQK89MDwAmbvsLX7Syx7SK2kOizKk
X-Developer-Key: i=crimson1984@foxmail.com; a=ed25519;
 pk=Vh5nVWrfRy/LcI5rN1cHSVP6EOgYk0snlrCyp5JKRIo=
X-Endpoint-Received: by B4 Relay for crimson1984@foxmail.com/20261230 with
 auth_id=2052
X-Original-From: Sirius Crimson <crimson1984@foxmail.com>
Reply-To: crimson1984@foxmail.com

This three-patch series addresses MCQ abort/completion races and
ignored error paths encountered during UFS 4.0 (SM8650) validation on
the Xiaomi MIX Flip:

1. scsi: ufs: core: serialize MCQ abort and completion handling
   Tracks per-command MCQ ownership with lrbp->mcq_pending under
   irq-safe hwq->sq_lock/cq_lock, keeps the early
   UFSHCD_QUIRK_MCQ_BROKEN_RTC guard in ufshcd_mcq_sqe_search(), and
   propagates LU-reset clear failures.
2. scsi: ufs: propagate HCE, ICE, and Hibern8 enable errors
   Propagates HCE notify, ufs_qcom_ice_enable(), and Hibern8 check
   errors across ufshcd and ufs-qcom.
3. scsi: ufs: propagate OPP and clock scaling errors
   Propagates OPP lookup, freq_to_gear_speed(), rate-change,
   POST_CHANGE, and Hibern8 exit errors, forcing error recovery when
   scaling or POST_CHANGE leaves an active link inconsistent.

Each patch builds cleanly on its own with W=1 KCFLAGS=-Werror.

Codex was used to assist with drafting and formatting this series; all
changes were reviewed and verified by the author.

Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>
---
Sirius Crimson (3):
      scsi: ufs: core: serialize MCQ abort and completion handling
      scsi: ufs: propagate HCE, ICE, and Hibern8 enable errors
      scsi: ufs: propagate OPP and clock scaling errors

 drivers/ufs/core/ufs-mcq.c     |  79 ++++++++++++++------------
 drivers/ufs/core/ufshcd-priv.h |   5 +-
 drivers/ufs/core/ufshcd.c      | 125 ++++++++++++++++++++++++++---------------
 drivers/ufs/host/ufs-qcom.c    |  52 ++++++++++-------
 include/ufs/ufshcd.h           |   4 +-
 5 files changed, 159 insertions(+), 106 deletions(-)
---
base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
change-id: 20261230-ufs-mcq-qcom-fixes-2dc411b98778

Best regards,
-- 
Sirius Crimson <crimson1984@foxmail.com>


