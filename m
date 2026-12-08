Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727041;
	b=VLai18wZj71ymCaL/QOdsDxsGR1RMIK2zBvSmLFEvg4PtyRIQxA1UBRCCvzpwlS01DoZ
	 3W+0zMrRZgAwxiEZijN91oEaTbWrPL3mUuNoAehP+btNPzJ/EiRNR0sApSteZ0rA2nF3J
	 UCrwlKXniVbh7gdZNJ8QI9c2g0MSRaBWXavG22kR662pv5p4CxuKe5cn8A9G78NfLON/7
	 04qxHlcKHjq4GgIX3nZpo/5GuYHmHAIqtpvJy+0vEW7LNMUykNI3acei2sDs1thETnn7b
	 ctmDlXgSbMXMxrNFPFpoKYbHql58ztRop2T6em7XQ/+6jbUokPe2wBTqEuFnxgN1Scw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727041;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=jUaZb7CIWvN6bunDJ6Ao+hiaCZB6BoWsNw2bPgqWyKw=;
	b=vHVmCVEZ1z1/kVaGRE8ak+YEEp4i3v5CPFZt+8HWgWRqXMid577x3IPUV6wOCXmar9IE
	 OpJoH1wcYfV+SgtlZ350fYeRho/4l27jPV7ijMTOEVBVN49egFUEM+qLw+4TO/o9NXqu3
	 SW4wiUaK/h2LQtDHSTGdQslfTIWbYFHgDWQeJhLDi/5e1BTS8xqZwkrGUvmMNcTXmLlp2
	 b8Wo7g5xQosxfOFHXNb20yczMUhqviBdpRZGuuPKKr5VN6gY6oWVfxWs+HL69ft0Ij0hX
	 umQ/v3YS22g0/pb+jLOcJ3EOY4WNwCL8UFsU8CRiZ6KsZEnCrw2ZZuvweH9xEEZhBZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="GTS5/b+I";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48480606A31D;
	Tue,  8 Dec 2026 10:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48480606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GTS5/b+I
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7027bb8e4;
	Tue, 8 Dec 2026 18:50:34 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linux-scsi@vger.kernel.org,
	sathya.prakash@broadcom.com,
	sreekanth.reddy@broadcom.com,
	suganath-prabu.subramani@broadcom.com,
	ranjan.kumar@broadcom.com
Cc: mkp@kernel.org,
	James.Bottomley@HansenPartnership.com,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scsi: Release unregistered SAS ports in the Fusion drivers
Date: Tue,  8 Dec 2026 18:50:31 +0800
Message-ID: <20261208105033.2810359-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25546d33c03a1kunmfd553d0815f6df
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGEIaVhlOSEtCH0NDSB0YSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GTS5/b+IXe+0W12Dlf9GsGPNxucL8fKtoAh3ACEAMHZnlOvDxJkK3LGWCJ2j63Z9OyVtDntsCddfLerlIUGHAgcje/+owWqaMEhTjBYc+DLIT+AZM6FnSE0UWthP1lG+Ye1wNnuXhcDoHoQ7Y7tP7tXuGsSFYrPO35Yb/lsMOV0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=jUaZb7CIWvN6bunDJ6Ao+hiaCZB6BoWsNw2bPgqWyKw=;
	h=date:mime-version:subject:message-id:from;

Both drivers allocate a SAS transport port before registering it. Drop
the allocation reference if registration fails.

Guangshuo Li (2):
  scsi: mptsas: Fix potential SAS port leak on registration failure
  scsi: mpt3sas: Fix potential SAS port leak on registration failure

 drivers/message/fusion/mptsas.c          | 1 +
 drivers/scsi/mpt3sas/mpt3sas_transport.c | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
