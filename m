Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.251.158.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619697;
	b=YhoDNLS8oCTdlhCSbu5C698kO9dvS5iGL+2iPl63FC/nISBfgSQgRybqZ+01KhXdkGzG
	 3FMa7tdeGDWgWkXHM28u4s/GydEf9ddQ/m6+twF+2hoBsaq3VR1BkY5UFI5zrGH2Zci5e
	 8b5Z8nQ3VZuekXlzu3Yek/6AkkZMsq7kSqOgugHR2uKlSDtbW9dwMZgo05pndOkMxF0cy
	 nljwGwqh2uPtUuCYbI/4dUBVA4yhRpqGY2HqY2+mNMCqoNGsnFh07gL4Po6gzEttWcUZx
	 iWsvkqzCEesJm9b3eNMsGt/91zJr1SBIw7X7U/WPMozELBraQX7VlSv2EJaR2wbSk1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619697;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=2ZFaAvvKtencqfZj62URTFZFddlkw9Gddto3H71tMiw=;
	b=jt0c0lDkUJhAtyluScyOljTjBkH82E0NWphZV+BiuJ6VMAfzxfj2dKwgsKycaHFpmAy+
	 c0Xo3uD9luhB6Xu/HvTG/scp0KvAAP1HQMXUDSp4TML9IfpbtTLvGCjU3sII1prY1EYSs
	 GSSdH//Z26miCdnw+UW6iMcmBROxI+qVKlVWthJCrxS9gTGNaK7zqCyR7v2VV+Hxh/YuD
	 KOZdtwjNiktrpDUEKZ3zyQKlMwgQRalyDIwgNUV01yaQ5rzjESVpWQTpbNv93bufbdLYG
	 72kbOp8vdnWAYjDbIanl+2AvEtfhpYz1yabrMswS0oeqXL3w+ObopwUez5OR7uRyMvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=MlXHedoC;
	arc=none smtp.remote-ip=47.251.158.215
Received: from mail-m158215.netease.com (mail-m158215.netease.com [47.251.158.215])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F55606A31F;
	Wed, 30 Dec 2026 08:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=MlXHedoC
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b8e9264;
	Wed, 30 Dec 2026 16:34:43 +0800 (GMT+08:00)
From: Dongdong Hao <doubled@leap-io-kernel.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: dlemoal@kernel.org,
	hare@kernel.org,
	doubled@leap-io-kernel.com,
	yjzhang@leap-io-kernel.com,
	kezijie@leap-io-kernel.com,
	baikefan@leap-io-kernel.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] scsi: leapraid: Minor fixes and cleanups
Date: Wed, 30 Dec 2026 16:34:38 +0800
Message-Id: <20261230083443.464248-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2c6165a8803aekunm37e18f50a6763
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTEIaVkpKThoZSxodHh5OTlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=MlXHedoCn766MvETCdW09jgyIPjwKVTeXR3yXp/goQ+uz/Qc5xSaQ4/fAL/LjUte0rOwk3NU1vIOwtz/tDr0CHMoAc2ErGiwLNcYPYcbHDM/HdT09kCGaPi7jIPed1JxndBD6vy9YuQm/kH2amHBE6iuMiFZn5Nn1T94hfc7UvBhBzlJg90B2nuUCsoh0kt9k7MY+Gw1i6x4ICRb/aw7Po2cf/7PTiZeMCcaHRcmFqpePfVttHoXhbwcXHSy6FWGYzppVOMe7mLbsjJ3oYEOOGy9YOAHT/7yggf22XarQPfVsbnHYrdGboftZ8xvBAhrjl5wg81chrooBc1BvDcy0Q==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=2ZFaAvvKtencqfZj62URTFZFddlkw9Gddto3H71tMiw=;
	h=date:mime-version:subject:message-id:from;

This series contains several minor fixes and cleanups for the
LeapRAID driver.

The first two patches reject negative poll queue counts and fix
MSI-X reply queue mapping for offline CPUs.

The remaining patches replace a hardcoded shift value with an
existing macro, correct structure member comments and reduce
SCSI I/O log verbosity.

Dongdong Hao (5):
  scsi: leapraid: Reject negative poll queue counts
  scsi: leapraid: Fix MSI-X CPU mapping
  scsi: leapraid: Use LEAPRAID_SCSI_HOST_SHIFT
  scsi: leapraid: Fix structure member comments
  scsi: leapraid: Reduce SCSI I/O log verbosity

 drivers/scsi/leapraid/leapraid.h      | 18 ++++++++++--------
 drivers/scsi/leapraid/leapraid_func.c | 27 +++++++++++++--------------
 drivers/scsi/leapraid/leapraid_func.h |  9 ++++++++-
 drivers/scsi/leapraid/leapraid_os.c   | 24 ++++++++++++------------
 4 files changed, 43 insertions(+), 35 deletions(-)

-- 
2.25.1

