Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452395;
	b=C/7kpySU4jc66PENSNRlw8XPLBuhten5XKKs7TtBs67E7az0mLCBRWOAd7YTafHp1OHF
	 +om3pC3+U87jYVxif1b5ar0n8M6+qdrs9TPHGiNsY44/nP75a3iIK9Dt+qYKeb3bXhcrW
	 kJrCofKPkQkPdgn75E1CVOkqpxv837C0Z4lqlpKz33awzL25OP4xEz4qzJqtzazclBc+3
	 mufOIAitDfvpWtVEPhll4woX5olI94PX69J6Vu+H1n0g9gVLyunVyyuGQrLzozhE13I5l
	 Zp37j1+6L6U1EVjitT7uctp/Kkn3wCKCWqRLPFsrbOv90Dn29aOfQ/oPOKcQWRojLYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
	b=i8zeoBNj5Lg4GEu1NlKUxfFQJY7dxux0x4HDo+lLt6vgvqDPE9UDk1iRQn5ssomJ2Twp
	 rUGKPNylaZ6ztaQj7U9U02OA1hWFHU38LRSWNvqCAm5CPDDrzBCgHJFuwBNuDu033cdWz
	 rzt5SnyFOSF3DVUltOJ30aSf5xGbi2r8cO1zRBNoR5QUyFrk+VKgr8BNRpHCAFRzoJnYn
	 SM05D1wWakeNjPEIiY9as7stM7sRdBjIvTSO23orHnU/JHicLewMCcnjGx6oSOE1V5b9o
	 vX9pAM63gR+JL7CE4p8ESH+Aqv6Npi/fyBha45Ur3eyF/uLwCKSoZsLXVPs8LKBu2uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOjFQ1DF;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E2D606A32F
	for <linux-scsi@vger.kernel.org>; Sat,  5 Dec 2026 06:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E2D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOjFQ1DF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so2339347eec.0
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 22:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452393; x=1797057193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
        b=nOjFQ1DFQxQA1j8COKpKBotRm8fHpRq0o1GK/h8/oqnSOpA9c3GS4Qf1/UFI/Tk3Ew
         c9YhH1gYlGcDcsN/ttgaBaX1D4yrlxk37DZloVzcpnBo2+ZGmdDqCM9rwEJX4QsFARCH
         3NQh8BJPJPPMwdsCYbEFIIDRvGxLoL+t7qwKcuM+jw6wMga+7+1nlw4OR2/DGvRsxp5+
         fe+8SIQtn/pMrLwWdgX9M4kJDEgzgMkQQ3E9fC44S6Mrd1sRozllD4vMi0WDxZOfJ0Ea
         Q0xMbuebEYeRYB8X/u8G6/HnDm3MboqXouO5zJGbIe0sEoGzPfmJbVuGfC048luxPMc/
         4VKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452393; x=1797057193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
        b=st6SOuJsyPQd70N/C+WFWVYou3mSFDwGxizfC27f6CKqeYeoX2aS9rM/Xdl4KFuOoq
         di6D8A4DP0WRnRXDDkfvkekZcl2dLDaW+hWM/FA3Wx11fPv/GRladvboC2oeXmX6qjWN
         hgB6SfNYobbJrHbENGzhNyJJ6sL8mBc8ed42aqV5lpOg8ORhPhdEUQPUjlpJJs+wUZc1
         Sh2eXYUmInsxH8PVuOf/S99wc2dxlH2nVMqdnP5ig6feRPWI6qmPmAKWXVTFWQO9803l
         P0p7xj67JaguwSZbyZbw7ah5h8ugVkhnY7qR26KW9ZCHCLXAPRmuV0cvG/nKmq7Yg93c
         9cJw==
X-Forwarded-Encrypted: i=1; AL+hErGuWNclTgpuhWN/SEYbaXK0IXmk+y0UsnUSeBlYXhnzMJApMgPC/SYS/UxFiKZNnnXuKgzD3Kemx8f4@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Phezhe7Fx2IHObdlJcK4XVBarlOtxf+ObaxMU/bfpwmmi/n0
	kSvLz2A3aLtIwAaGN/RynBeKgzhcw56F/SbAym/0vn22/dP/s/674ElB
X-Gm-Gg: AZFdTZeCdwhfoHrtRKxtjBpwpUkZbMHrt4OfSeZRM7ZoguzfoBNAlbC6PWBwdiiXK+b
	7Sncq1Sn7qR2bDTi3WSQlTaHcUJTirO3TJEnGAun/4PCTKZBboOw0Iq3Vj0Mfh1q29p/VFLKeMu
	4Rz3s1LMvD3iorKa/U150gmcIgyp0efx0Yv0MiblJ8MK57q1kni715suJ2PpFFowAmc4YIt28l8
	ZMmJgTDW87IiL59Mmj+bu3KYIUTG7KmqiaxDpydiMC6JTOgPBuzAWSSPR/3Wa2wtAHWqMd+b3x/
	63JANSoW7KciOoG4pQd3bjDk7I1OV1s3gNL6lU3s8kC0FTfpccAJs7acOoyPd0rODv46Fk1jf7W
	jeDR8+R2je/X+YJPx2xRRwRGetGAOYNVT2nWtE1LlNR1DAlqAhorlYlU4ptDsCCM/b48/w72iZI
	Vn/AJsgOpszzSYlsvrIfIjON34CG+V5egN/UFxiLo6K8Ad6WXADdH2MZFUgucBP1VJf6mYNOLUg
	23lNx83claL1bKrRlTMeqTiproYMhs6gukd5rXiAahyHbnD9LohJyZ9gmzBM9rsJKdGw3FJ3i/5
	fK8kZGvNorOplHUdpFDxRdPG+eEf4znjEv5eXQTtrHyvA2TaTlQTV276S4PVpWGNC3Y=
X-Received: by 2002:a05:7300:ed85:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-387520b0abbmr5398598eec.7.1796452393097;
        Fri, 04 Dec 2026 22:33:13 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm14612341eec.15.2026.12.04.22.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:33:12 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	GR-ETH-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	Brian King <brking@us.ibm.com>,
	Russell King <linux@armlinux.org.uk>,
	Satish Kharat <satishkh@cisco.com>,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Karan Tilak Kumar <kartilak@cisco.com>,
	GR-QLogic-Storage-Upstream@marvell.com
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	target-devel@vger.kernel.org
Subject: [PATCH 0/9] scsi: fix missing locking and dump length checks in several drivers
Date: Fri,  4 Dec 2026 22:32:20 -0800
Message-Id: <20261205063229.2518424-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

These 9 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f), except patch 3, which needs linux-next.

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (9):
  scsi: bnx2i: Hold the session back_lock around iscsi_itt_to_task()
  scsi: mpt3sas: do not keep an enclosure pointer across a host reset
  scsi: pmcraid: Take host_lock around scsi_report_bus_reset()
  scsi: ipr: Skip dump entries whose length is not a 4 byte multiple
  scsi: arm: Fix eh_abort race against the interrupt handler
  scsi: csiostor: hold hw lock when issuing port stats mailbox command
  scsi: fnic: Hold fnic_lock for the oxid calls in the FIP timer work
  scsi: qla2xxx: Hold qp_lock when completing command in abort timeout
  scsi: target: core: Fix PRgeneration race in REGISTER AND MOVE

 drivers/scsi/arm/fas216.c            | 11 ++++++--
 drivers/scsi/bnx2i/bnx2i_hwi.c       | 11 ++++----
 drivers/scsi/csiostor/csio_lnode.c   |  3 +++
 drivers/scsi/fnic/fip.c              |  7 +++++
 drivers/scsi/ipr.c                   |  3 ++-
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 38 +++++++++++++++++-----------
 drivers/scsi/pmcraid.c               | 13 +++++++++-
 drivers/scsi/qla2xxx/qla_init.c      |  6 +++--
 drivers/target/target_core_pr.c      |  9 +------
 9 files changed, 66 insertions(+), 35 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

