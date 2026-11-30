Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034081;
	b=BgLVjutY7rBFbyqc8OdPc2hl/3363dAVzdsk4GPkCi7TtubBDvX/NIUmMk5cWK8quPzI
	 ZtHR3/Ex6mDNz46vnyawqDKjSqYMkffUWzCuIhKIR0HBMJ8ScJwgye2fDq62l8+pP5J7y
	 6xW5PHpI8ml4Y+NdVtTrckWdnt6Lp5VXYQKLAh1lnCxGyAWPlKi89Ww/Wx+cpHLelhk/D
	 1Du6Ub4goaN8ZhtusjrF/CNzys0rA2VOlBVfQn95IfgU+/08gFrhlQW6LU6QeXaRgnpwO
	 r73fxOBU5jctVgkaSweKGcRv1EupkoXyMzBDOEy8OxtY9SpwO+HtmUQBwPorOc2zstg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034081;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Ph/xQRoZcvkcvr3UBzwVHKHF1XKU6wsA8/iw5nnSAjs=;
	b=4jyBmomX2HhgDy5DxHDdk9xdDkt/l34dbpXjjVhRSHkAk36XsskIJ88yD5JbfY+4JA9P
	 WyLvIEL9YfTjph/NzR4dzOtwHkcyhaiVmSVFD0QgVKDx8bkA7Ldg0fAOW0kkjYb/3YjmH
	 1AW5tNrWUUxYbz4zCYZVHnfqO/puivhrKKYXNWljZg2VHw7CamQJBUkaFipMONmI8SZT3
	 P4ZGyA2RLFpun+yIW9xOMRL7hzmZOgUwzAlmrK8sJo9NOMU3oOTQRyeBTTx1QTS6eF3XZ
	 0bwtpTS01F2oHYWmnEQU2Dvu4124PLQeKEMYXeYjCs85T5uN6huLBkn1wN0kAGvLn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="WZ/wf/bu";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810FC606A31C;
	Mon, 30 Nov 2026 10:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WZ/wf/bu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ph
	/xQRoZcvkcvr3UBzwVHKHF1XKU6wsA8/iw5nnSAjs=; b=WZ/wf/bu4nMSF/hBxJ
	iMjqxbrtQHJpoPMaMeruYapevAUBMJCD9Gnit2HY1znwJYrxXIQ+oKJJRF3sgF7J
	LcmCw0Btyc0bV9w8LCKY0MsjjN6BXvxLZG3+vP06F4ygnyRom4X2TUDUr+Ht7eEA
	FHX9rVj/c1FzxrOdh3DE5pbH8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H_QDTg1riGDQMA--.2650S2;
	Mon, 30 Nov 2026 18:20:52 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: message: fusion: use fc_lsc_work in mptfc_link_status_change()
Date: Mon, 30 Nov 2026 18:20:51 +0800
Message-ID: <20261130102051.1380754-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3H_QDTg1riGDQMA--.2650S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF4rKrWrur4xZw1DZw43Wrg_yoW8Xr45pF
	s3Cw1Ykrs7XFW3AFyDKFyS9F13Wa4xKFWqvFy5W3WxuF1xJF4jy3Z0qF909FyDKF47Aa4Y
	vFs7tryxW3yYqF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j9Ma8UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gSyA2sNTgQR7QAA3L

mptfc_probe() initializes ioc->fc_lsc_work with mptfc_link_status_change()
and queues it on MPI_EVENT_LINK_STATUS_CHANGE events, but
mptfc_link_status_change() recovers ioc using
container_of(work, MPT_ADAPTER, fc_rescan_work) instead of fc_lsc_work.

When a link status change event fires, the shifted ioc pointer causes
out-of-bounds reads before the MPT_ADAPTER object (e.g., ioc->name in
mptfc_GetFcPortPage0()) and corrupts the ioc->facts.NumberOfPorts bound.

Use fc_lsc_work in container_of().

Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
(slab-out-of-bounds before the fix; 0 KASAN findings after).

Fixes: eb5329f40c13 ("[SCSI] mpt fusion: Link speed change display support")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/message/fusion/mptfc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/message/fusion/mptfc.c b/drivers/message/fusion/mptfc.c
index bca050997..4665e010a 100644
--- a/drivers/message/fusion/mptfc.c
+++ b/drivers/message/fusion/mptfc.c
@@ -1105,7 +1105,7 @@ static void
 mptfc_link_status_change(struct work_struct *work)
 {
 	MPT_ADAPTER             *ioc =
-		container_of(work, MPT_ADAPTER, fc_rescan_work);
+		container_of(work, MPT_ADAPTER, fc_lsc_work);
 	int ii;
 
 	for (ii=0; ii < ioc->facts.NumberOfPorts; ii++)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

