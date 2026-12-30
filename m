Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626699;
	b=liGfTsOe3pWVEhIk6MqeLHBv7UO9YPxwNclEBWcoTupVVC7g5/liyenJzPoCftt/lL4+
	 Ct4POjR6dSwIBGehf/u8E4FuVqvvtrh6K4ul3iHwSb4VFSZSkSyk+hSHMX7y3NdVZSbaP
	 V12ku7SQzfXaBPcNp92JpXL2TLYm6OkBiyjDUQfbNas6jJwKBdN46o+vFhfc071rOgPi+
	 ZdDp3MibnfJ3mN9BEp+6dyArtUOgswP6jkBqjaEKZ9wI5wVB5WoZitb1csLxCVfpidwWq
	 oUaNAejfVtxC3mggM2IfCLJDJ5jcfw3noWGAhVe0qS1Zq8MApoinSsMeRzB/uR0yqvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=QNXVCillt0sNpAhDkeG3FR9w5yme5yy7BBJYemdIgIs=;
	b=dUFJ28W93d/M5Qqbt4gvCExMs8QV1JvrmAZA2hVo67tneCq/mD0ESSYRaZs7jqnyccQ+
	 R3mWZQ4+cII+e2cS4JeYQkbr9BqRfAHWacsn2hic0BW7Wu1DafBKeZvIiyK9+Mhkg0F7Z
	 pa0lnXbUT2iCHWeItSxleVUgj8H45RP0rIwGT1mmc4vNwd5v2dvKaJs8k9t9utQbf1wuX
	 bFOoIPE3AoGM3+MGkKpTQmNW9LMKp9p3CNJscoKoitjXaqOiYisvo+D/P+hWzGm4laIoA
	 QrfZ+46YykYzWOSC1uLx7g2GcBaLkoc6v8xysFmtBvo7agFRhRn1kDnijNNu+qUFucA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DvjFg5SN;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC2F606A335
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC2F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DvjFg5SN
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c598e30a5a8so1002708066b.2
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626697; x=1799231497; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QNXVCillt0sNpAhDkeG3FR9w5yme5yy7BBJYemdIgIs=;
        b=DvjFg5SNr7tmc0/MMDkoblUlf9jalkWJ1LK82vzB5aRX5k4aEsrlDRXaytoXf47oeQ
         jNjnjpyenTsnBRUDKrkAgROqEiSQeHs+hXtG/ov1kwNL4RDDFZMY8KChMwH5JQffENal
         7BTSa4j1OZTm0a2ZQVgpUs1qlorL9jXyOQqiMuAPdjXiungcCSkjRPKdtDpXUy/NA6sP
         YaOL/eFcSW0c7DoHbexSiUMe8Ie/Pv2KaoQXGjDzTTw4TQKrIMhdaQEzwrXUdVkqldbA
         YD4h4ydE19vMvoLG15SM0Fde4rTpUH79Vrsk0ctYR8gf9FFZV4lJdIl9FroH7TKWF2o2
         vImg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626697; x=1799231497;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QNXVCillt0sNpAhDkeG3FR9w5yme5yy7BBJYemdIgIs=;
        b=QIqWYfJvd6yI3dWSXuEwY5n0eef6/++BUee/radDqD0xn9SoFKxZoZ8IYg80/C7g0n
         +gh//ADs9/2OMFLWSBcNKfMY9gK1qCZD6eqG5TNQbc6LhlpDv87vJNO4iaY/96RbWwFG
         MuoAUI+F5DG4tCcT75v1in4dooH3z6vvwglqlXHswNBpGx9h1Fc7ROihtQ5mhA9cjzbD
         nfpJ2B0tWYDEQvBX3gzQPl0xtzuNZ+Ee2ni8gYJ5Zda496xgBbjpzhhGuYU8AKbEy+iT
         nMlkUPJvlho5G+pK19boK+RfPxJt9sXFszNlIS2BP/AjbVYMIT4ge5Vw7lLxQUjMwyHp
         H8ag==
X-Gm-Message-State: AB4q+uGgLNHJ1SUIsTgYUUwRVn8nCmjAjOvDwBBWJi9DKoMfwyXVar3A
	lKIHZmH+IKIudZoxHh6Aewc1ganx0Qd8Y1XHTv9ll546+zdSAOYfJwlgE83wmu4aUmA=
X-Gm-Gg: AZFdTZdduQpkzWkHo/CgrPyqGYPgeSSA6BLWZjurU2pHqHOcAYAe9xa2WVrUA3c2FOq
	yQduIOji/rnwcWY9RVXtkHPII34ab/3zHjNPbTEMXZc+ezQb4EDorpjHShs30J4Z7EYpZA3ty6y
	ydORJpI5byTf7VkgaaIX9D/15JGuL3UspMng4UrcdImFowcBsORF5ZMpguKU/JENB9wwHBVpAEU
	XMaryL5XpSDrR/1qwH7vDjXq7osHR14xIvGrx7LL+3olqqw5+FYtgMwQTKvrfNVPTh5s6i4J/bI
	0lBNBJaMl1P8nSnEME+4WWC8Mzo5IHBz+EDn/FM31ErzmkB7zf3J87Ay0HT6tj4ujLAuHkjc0BG
	wP1r9QYZX6ySc/ZSaaAxld0RY1V2o4UVcG2S+xnKqkqOWBAl1E9ArU4TuuJG1mKXU262nL8nfk8
	BMIgvGwzXTxnlDZyselcAg+cqMnoAdAN9tutVKAbNhIMYkGcHp95WjcqgaeVfZybHjSVyKszBZr
	XheMEBsnqrDnw1eaVXTiobi0fmde28LhVEWA+J2nUEkguarNr8zK82qTNYk5LEAzRezHbwRWmPG
	NAVGNy9TtgL2bDBYrsjnpnIwwfR4Xb24yEyy+rdx5iiSlBKoPM1UcUc+2/UjqSU2/6cCGk4cR+U
	eDwpSTaktuysAEBiVv3akUnBSL8nKTEbKVn6JrFJa+CqlUy9GeU4O/4W1Eg86
X-Received: by 2002:a17:906:1005:20b0:c5a:7601:4369 with SMTP id a640c23a62f3a-c5a760144ccmr192775566b.20.1798626696839;
        Wed, 30 Dec 2026 02:31:36 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:36 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/4] scsi: ufs: core: fix four clock, MCQ abort, and EH
 bugs
Date: Wed, 30 Dec 2026 10:26:30 +0000
Message-Id: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFbcNGsC/22NwQ6CMBBEf4X07Jq2FrCe/A/DAcoWagw1u0A0h
 H+3YLx5fJmZN4tgpIAsLtkiCOfAIQ4J9CETrq+HDiG0iYWWulBan6AxMHkGFwnBhxcyWOONxLJ
 V0pci7Z6Ee5Bmt+rLPDV3dOMm2hp94DHSez+d1db7+Ys//lmBBHO2Lre5srXC6yMMNcVjpE5U6
 7p+ANOZ5ufFAAAA
X-Change-ID: 20261223-b4-ufs-core-fixes-94f40e7d10f7
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

This series fixes four independent bugs in the UFS core, error handling,
and MCQ abort paths found by code review:

- Hold clocks across ufshcd_eh_device_reset_handler() to prevent
  unclocked MMIO when clearing pending commands on clock-gating hosts.
- Handle ufshcd_mcq_sq_stop() and ufshcd_mcq_sq_start() timeouts in
  ufshcd_mcq_sqe_search() and ufshcd_mcq_sq_cleanup() by restarting the
  queue to clear SQ_STOP and propagating the error to
  ufshcd_mcq_abort().
- Include the submitted UPIU initiator ID in REG_SQCTI so MCQ cleanup
  matches raw BSG and Advanced RPMB requests with a non-zero IID.
- Enable host clocks before enabling hba->irq in
  ufshcd_err_handling_prepare() so a shared interrupt cannot read
  controller MMIO while host clocks are gated.

Prerequisites:
- None (based on next-20261221). The Tensor G5 (Laguna) UFS series is
  stacked on this series to avoid merge conflicts in
  ufshcd_mcq_sqe_search() and to reuse lrbp->iid for
  UFSHCD_QUIRK_SET_IID_TO_ONE.

Testing:
- Compile-tested with W=1, sparse-checked with C=2, verified with
  checkpatch.pl --strict, and boot-tested as the base of the Tensor G5
  UFS series on Pixel 10 (Frankel) and Pixel 10 Pro (Blazer).

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- Drop v1 patch 1 ("hold host_lock for active_uic_cmd write") (Bart).
- Propagate ufshcd_mcq_sq_start() timeouts in ufshcd_mcq_sqe_search()
  (Bart).
- Add patch 4 enabling clocks before hba->irq in
  ufshcd_err_handling_prepare() (Sashiko).
- Link to v1: https://patch.msgid.link/20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org

---
André Draszik (4):
      scsi: ufs: core: hold clocks in device reset handler
      scsi: ufs: mcq: handle ufshcd_mcq_sq_stop() failure
      scsi: ufs: mcq: include submitted UPIU IID in REG_SQCTI
      scsi: ufs: core: enable clocks before IRQ in EH prepare

 drivers/ufs/core/ufs-mcq.c | 39 ++++++++++++++++++++++++---------------
 drivers/ufs/core/ufshcd.c  | 13 +++++++++++--
 include/ufs/ufshcd.h       |  2 ++
 3 files changed, 37 insertions(+), 17 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

