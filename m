Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265056;
	b=nZoiZDwG8wnti81cftyCC6gN1yc4FLe1HNQf7IffGnCFih/x2ZSN+g924v8ZF/NlyPt9
	 T7LFsa8w7HhoPgh96XwEhAPR8C2X28fZTwCZnsmkXD1zsbSo0cQkTr/VGkrbEEY8MGKFK
	 4rWWgJ/af1dp02/bis0ZriYbfEU79KdLg0x5kM4V8guubhAIrvZKNKDGR6yDgRfd04szS
	 g7jtqX6/zEPfWhu+Isyr2o0RQ2vGLUBtlm8kWepLL53lEfnGNI8EPXgCbXseogmRC5A/j
	 6x0lH4j4V6cy0W8ZuIe20E8kqXQXKY57J3QhQ8TtyTWjtDaaY0J5lF3DmA4c6li71Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265056;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=x+0B3shTZ3EteKzIOQ+SbYx/p6GKLBUDC1qV9znLAoA=;
	b=mAWRn+I9Ct7JeEIIlGJMJgdSSke7++OTAPC7a9SoLeZ/LNi0ER5oDwDhy1RCFWuev+h5
	 sFFcNMxY3T7/l+TVsdAptBu9S/jUFTxJIsLd6OEki/38Y4hPBVYxFSHlOllEHGQ7aTAYI
	 OwbyyYUVn3mXuxqlPqYPYB+2cbVFjBGwsDSHZ5pRdjZ8mmH0y4waRFgJPTSKC9AeRLo+l
	 nrarXKAleOD+DWmRakMOEKNs4tcJ13mzR/NRkiA4lYu0JitvynvYJjgo4evmJ8Nlu+Q+u
	 l1JwABHbONd2ELon5VwvvvLY37rOBZQWtPeQhvNbp4H8ppl8ij4lTjGVTvn6mtvGBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ffdChrs9;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E50606A32D
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 02:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E50606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ffdChrs9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=x+
	0B3shTZ3EteKzIOQ+SbYx/p6GKLBUDC1qV9znLAoA=; b=ffdChrs9dScDd/ci+O
	7dobKWwtfeSNjqTpRCnbnFak/aJZwLQxqZBXxLGZkw4NlBPFagYh5mDbvvhKCjRE
	0sIyNEy/i1HkxIiIlTWoUuy18eaxOA4O9DG3e3h43J9fur/Dvq3P05TJN01I31Yq
	QNCu7p9s15+RvFOe9vs8uUCa8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCXno451BBrRL81Jg--.13278S2;
	Thu, 03 Dec 2026 10:30:19 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	kewei@marvell.com,
	jgarzik@redhat.com,
	ayan@marvell.com,
	jasonchu@marvell.com
Cc: linux-scsi@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 0/3] scsi: mvsas: fix probe and remove cleanup
Date: Thu,  3 Dec 2026 10:29:44 +0800
Message-Id: <20261203022947.575455-1-fuwh1120@163.com>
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
X-CM-TRANSID:QCgvCgCXno451BBrRL81Jg--.13278S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtF1Dtr15Ww4xtF4UCFW5trb_yoWDXwc_ua
	y8KF9rA3WDJFWktFyIq3Z0vFZxt3yUZF18AFsYqFWFqFWavrWDWFs5Cr4FvrnrXa10kr98
	Ar4jy3yrCF9IvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUj4EE5UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RwjwmsQ1DydBQAA3b

This series splits the mvsas probe and removal fixes into three patches.

Patch 1 drains the tasklet after freeing the IRQ.
Patch 2 releases the shared SCSI host reference once per PCI device.
Patch 3 frees the SAS host allocations on probe failure and removal.

Fan Wu previously posted an equivalent fix for the issue in patch 1 [1].

[1] https://lore.kernel.org/all/20260811025212.136883-1-fanwu01@zju.edu.cn/

Compile testing passed on x86_64 after each patch with
CONFIG_SCSI_MVSAS_TASKLET enabled and disabled. Codex
assisted with drafting the commit messages, and compile
testing.

Wanhui Fu (3):
  scsi: mvsas: drain the tasklet after freeing the IRQ
  scsi: mvsas: release the shared SCSI host reference once
  scsi: mvsas: free SAS host resources on probe failure and removal

 drivers/scsi/mvsas/mv_init.c | 88 +++++++++++++++++++-----------------
 1 file changed, 46 insertions(+), 42 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.25.1

