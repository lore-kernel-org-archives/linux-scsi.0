Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619697;
	b=z04zcdzIUy9kji4685E47j1hrnzS7aEvG5INUYsOCGVYfvmZlECIxuFw9oa5YGbUeTj6
	 aCJXKTJirZBdl3mRTDucytndDELHAoX941h88V27jQkzCqSyi+A9NkdJmhWYDi+TiO8nN
	 ASaMqpjwGrUKD3Y19Q18961E5RP5KdVN+LUfnDqovokcQZIXd5BRbLB/DT14tlq/iQuKt
	 WiPFCPTzqvEDbNngaSBo18px1PTq/PzVtkdCkpr90xJ4UiqYChL0N+TCAOB59AawOJGDs
	 G4t6Uu1QOhlrpKoXht/wVbypJNGgV8Z7ggkbpudPn8ESlE1hZg9pyqWDtIPzAvt1DUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619697;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=m7HMZbbsrQPWZRFHkF9Rk/Xtf5TDoHxeqCzh67PKCBQ=;
	b=b6cZHtCRKZrSLTPWARcGe6Z9+c8rDIvWOWbvsv2sqjLY4h2QSd99zzs6FSoKlE5D2mfJ
	 gIO+RQzdgKkNNpClzHd62wd6UoSBl2ViJ/h9xxX8DP0a/tP/Ab7LjaXiq4PqFXKLK/Ryi
	 0eGkUdTz8aPrio5Zb1Za4VQFrZxtOH8oRJ92cibosIrOUKdfufvbkF13uDTSke8MgQFTb
	 xy9etZvnhOXTBDyziFmR9DTKStVwQOFupQJbtBHI1GzcOsVuGCAdU1rkaod/mFWoOZmZ9
	 Dv4LBigPIfnlzYt4P9qwjaHzCYIRhpv+g8YYg2j2JUVc8INgzOtIlorURs70dXZsx7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=K2sU5apC;
	arc=none smtp.remote-ip=160.236.53.48
Received: from mail-m1602365348.xmail.ntesmail.com (mail-m1602365348.xmail.ntesmail.com [160.236.53.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A99606A689;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A99606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=K2sU5apC
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b8eb4e1;
	Wed, 30 Dec 2026 16:34:45 +0800 (GMT+08:00)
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
Subject: [PATCH 3/5] scsi: leapraid: Use LEAPRAID_SCSI_HOST_SHIFT
Date: Wed, 30 Dec 2026 16:34:41 +0800
Message-Id: <20261230083443.464248-4-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230083443.464248-1-doubled@leap-io-kernel.com>
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2c616642e03aekunm37e18f50a677e
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTElCVkJIHR5OT0wdTx9PTlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=K2sU5apCQWsjU3NAn60M0gl/lomLRlnJ8c6TbM12J8ZLqX5dyhtFciQpt0akc3YgZ8RsvbOPvzLPiZOrSc7xjTg+cfX4xbjtlQXC+6/+c0TqnyUJ71Y0gYS0/ArYFmQlO3tdPmUtjGmXTXQwpU4B3b18l5+hk9d0MdZvBPcMPxgD3zjPRWubZ/QirlAM731cSy9/ACvFaRY64kxGlHnElSMc/+6budOZIcHXeBnOB797tP0/z+97mZWkY+UIaQe101j1AQIXW3M2djMKw/zt5BYAGY2gNlkDdimJrrBbzVar5uvW+ieR9htJ739D9x17voS/NC4+GbaxeI1jQLsvXg==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=m7HMZbbsrQPWZRFHkF9Rk/Xtf5TDoHxeqCzh67PKCBQ=;
	h=date:mime-version:subject:message-id:from;

Replace the hardcoded shift value of 16 with the existing
LEAPRAID_SCSI_HOST_SHIFT macro to keep the host status encoding
consistent throughout the driver.

Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
---
 drivers/scsi/leapraid/leapraid_func.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 6bc95b367929..aa943bb2836e 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -591,7 +591,8 @@ void leapraid_clean_active_scsi_cmds(struct leapraid_adapter *adapter)
 		    adapter->reset_desc.adapter_reset_results != 0 ||
 		    atomic_read(&adapter->overheat_desc.thermal_alert) ||
 		    adapter->access_ctrl.host_removing)
-			scmd->result = DID_NO_CONNECT << 16;
+			scmd->result = DID_NO_CONNECT <<
+				LEAPRAID_SCSI_HOST_SHIFT;
 		else
 			scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
 		scsi_done(scmd);
-- 
2.25.1

