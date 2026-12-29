Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547420;
	b=hHy8ESlSJtNHeqSV+greO3ykEljk9Qy6Txf985CfR5beIFCU30q21cOWAFPb63YJ/ElI
	 OQdVXSD3nnhHpjqQcc2JOjlR7mvrRWsJx4AOT7dunVSGNk8834CZnJolID5ZJv+4FESRf
	 io9z1lxlZk9YmWRmseluibp/i5e5jGfp4rbuutDgBfapCiqM3lk+dimHTZxOgtASff3TG
	 2J8F8utVeKtszaJdC7m/1VKwXIE001tTb7CI+CUbviqSa+uSFH6EBFhllQ41D9DzASZ1X
	 HYN3HNCuUamLYAHg1q5aW6sV5tS4eGlAS7htKgFWcvTrIQDVmnGvff15VVTDRZAGTKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547420;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=TmME9p+mykbgPdWok+BrJ0jBhNOBtfZ3vfHusaPheYU=;
	b=4IDU3UnxC9yf5iZnARh6BKQ4rHC8SjzINNl84FbkjN9G3wGsKQ+x8htFSK3DYZUVcm51
	 MFrjQ6wMlMzqu99tTDpDdI5wu7zUwri2Y4xynjp8OsioqXENdlUuFGWCCSALV5GmPhPb4
	 kfA4L8tX6AJWAhBLdq+OeJ8djOdLf3EiQrRN7pWPmm8yMHXXufPcpB8rWzRxV1xArFGM6
	 Rnve/1D8S7Rqh55y4bJxZNgREnV13Gu+wpaQztvBLXEMTAsdt9y6a8Y2NtytbuCanMcJb
	 aV4roCUKRuoOm6hvfm+Zs7ykRTo58AqIuFZmXnNZyTA1JyRvH5k3hXpbOe3A5GAmMTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=hl0HmQ56;
	arc=none smtp.remote-ip=103.209.128.192
Received: from mail-m128192.netease.com (mail-m128192.netease.com [103.209.128.192])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06DA606A335;
	Tue, 29 Dec 2026 12:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06DA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=hl0HmQ56
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 729e051c9;
	Tue, 29 Dec 2026 20:30:06 +0800 (GMT+08:00)
From: Dongdong Hao <doubled@leap-io-kernel.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: dlemoal@kernel.org,
	hare@kernel.org,
	julia.lawall@inria.fr,
	lkp@intel.com,
	doubled@leap-io-kernel.com,
	yjzhang@leap-io-kernel.com,
	kezijie@leap-io-kernel.com,
	baikefan@leap-io-kernel.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: leapraid: Add __must_hold() annotations
Date: Tue, 29 Dec 2026 20:30:06 +0800
Message-Id: <20261229123006.340282-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2c1c77f6c03aekunmcbf2ef6f32af
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDS0hCVhpNSUsaH0lLGUseSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=hl0HmQ56+VGmdXC3Obv+Gzd3Yrm2j+jAfK7hZu7Gkc0kjI0L7al+0aC+2n5LpxwoMvYO0bfvmLZ4YeoqGD4w1DdGkq31usMdhPJhJRZaQmHZDncQyGGLyiHI3M4bWW1lbVVx+UCi5IbehgBIWXEIM40eXoEREb0Ve6291sM64Uhh6pkzc9fpTBVh7xSQjTBjSfyE/61rFP/K9kBCrmJ1U7rz5bhlzKTHP+mdVPiHllc6WDXn74CWYpQSooaHIfhYlu16LlOm0DDrDyCUldskWrKVZqdV1KywidEd44XqhdpTAqC0Dr+oZ9zVGbcgRiJXebH7mIU8w2TkG3SGxMqsWA==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=TmME9p+mykbgPdWok+BrJ0jBhNOBtfZ3vfHusaPheYU=;
	h=date:mime-version:subject:message-id:from;

These functions already assert that the caller holds the required
lock. Add __must_hold() annotations to their declarations so that
Clang can also check callers at compile time.

Verified with Clang 23.1.9 and CONFIG_WARN_CONTEXT_ANALYSIS=y
that the driver builds without warnings and that removing the
required locking triggers the expected diagnostics.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261228075211.y6nyHgxo-lkp@intel.com/
Closes: https://lore.kernel.org/r/20261228115505.Ap0ylG3X-lkp@intel.com/
Reported-by: Julia Lawall <julia.lawall@inria.fr>
Link: https://lore.kernel.org/r/cfb0c1ee-bbb8-222b-d8b9-e691f8540e14@inria.fr/
Link: https://lore.kernel.org/r/ffed0ee8-d11c-c315-24d6-2d0087f12512@inria.fr/
Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
---
 drivers/scsi/leapraid/leapraid_func.h | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.h b/drivers/scsi/leapraid/leapraid_func.h
index a16390a71662..413588f33b5c 100644
--- a/drivers/scsi/leapraid/leapraid_func.h
+++ b/drivers/scsi/leapraid/leapraid_func.h
@@ -1351,7 +1351,8 @@ int leapraid_issue_locked_tm(struct leapraid_adapter *adapter, u16 handle,
 			     u16 taskid_task, u8 tr_method);
 int leapraid_issue_tm(struct leapraid_adapter *adapter, u16 handle,
 		      uint channel, uint id, uint lun, u8 type,
-		      u16 taskid_task, u8 tr_method);
+		      u16 taskid_task, u8 tr_method)
+	__must_hold(&adapter->driver_cmds.tm_cmd.mutex);
 bool leapraid_scsiio_done(struct leapraid_adapter *adapter, u16 taskid,
 			  u8 msix_index, u32 rep);
 int leapraid_get_volume_cap(struct leapraid_adapter *adapter,
@@ -1378,7 +1379,8 @@ struct leapraid_topo_node *leapraid_exp_find_by_sas_address(
 		struct leapraid_card_port *port);
 struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_addr_and_rphy(
 		struct leapraid_adapter *adapter,
-		u64 sas_address, struct sas_rphy *rphy);
+		u64 sas_address, struct sas_rphy *rphy)
+	__must_hold(&adapter->dev_topo.sas_dev_lock);
 struct leapraid_sas_dev *leapraid_get_sas_dev_by_addr(
 		struct leapraid_adapter *adapter, u64 sas_address,
 		struct leapraid_card_port *port);
@@ -1389,12 +1391,15 @@ struct leapraid_sas_dev *leapraid_get_sas_dev_from_tgt(
 		struct leapraid_starget_priv *tgt_priv);
 struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_from_tgt(
 		struct leapraid_adapter *adapter,
-		 struct leapraid_starget_priv *tgt_priv);
+		struct leapraid_starget_priv *tgt_priv)
+	__must_hold(&adapter->dev_topo.sas_dev_lock);
 struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_hdl(
-		struct leapraid_adapter *adapter, u16 handle);
+		struct leapraid_adapter *adapter, u16 handle)
+	__must_hold(&adapter->dev_topo.sas_dev_lock);
 struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_addr(
 		struct leapraid_adapter *adapter, u64 sas_address,
-		struct leapraid_card_port *port);
+		struct leapraid_card_port *port)
+	__must_hold(&adapter->dev_topo.sas_dev_lock);
 struct leapraid_sas_dev *leapraid_get_next_sas_dev_from_init_list(
 		struct leapraid_adapter *adapter);
 void leapraid_sas_dev_remove_by_sas_address(
-- 
2.25.1

