Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557163;
	b=1NVGidQ84jpkt5ObOGUl//bHKkbgfQ4s6wycKEI3PZKVl3JTVVQu9Nf84x426TWuHa/p
	 Q7Lt3nKIEDhhqBA1QSlDjdqh2QUEMcKL05letljz9dZvbEuI6SvVGHJ16xjABfhwhOVEx
	 vZZT6Eqvk6ml7cKofT7+6fIxRQd20Lvlv8p6M1Irvcr9SArsnN82AQU/EuSpTpPQnf8t0
	 pDW0bTK7kQ2yOm/hMbvM8wshi47fSv5o1pnh+AbbiC9Soa0zPnmuH9BgAE4jv/60QqV9H
	 eQqk8fTa+7ldTMAWGF25chXOMDDUOcsLzKix9ay/qjLHFRxxoH/I63pgH9TXr9XhpDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557163;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=tWU94TfTP+J4MILSmb/VP9w2y8g1pspqEvpHO3l8b7I=;
	b=iJ2nB77TCZDRq+diXT/XbFt/I/pQJP1ZNDrMZOBp8yQ7feeYMCaMRlk9SCLUJyoqaJnD
	 XpePCZtFYHHQCETVBFm0ktfqjvIE5YeokseklOns48DiPv3HQWXDmP32nt6shF+O2SpMt
	 CdYMX2R5AZVD5Hb0xtsgKFnr6Vml9iMLuUDOLf5vXWIxoWxGrBHtS7Fct4IG5QXTLNvtH
	 03ckUmZHT8/td/RO290e1IEcY2GLnqgOtnY+BKef3w+u4c56anhZn/PgjpeXXTDk1m1nW
	 abxRVXDj63rspExqlcjDpF3m0jxmsN5cwNrXVWqqxXCr/1XKR34/X9CnfxVQjTWjtsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=k5bJTUs+;
	arc=none smtp.remote-ip=160.236.52.76
Received: from mail-m1602365276.xmail.ntesmail.com (mail-m1602365276.xmail.ntesmail.com [160.236.52.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DEF606A31F;
	Tue, 29 Dec 2026 15:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DEF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=k5bJTUs+
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72a0c316b;
	Tue, 29 Dec 2026 23:12:27 +0800 (GMT+08:00)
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
Subject: [PATCH v2] scsi: leapraid: Add __must_hold() annotations
Date: Tue, 29 Dec 2026 23:12:27 +0800
Message-Id: <20261229151227.381038-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2c25c212c03aekunm17ed8b5915f1b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRgfVk5MGExLH09CQxhLT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=k5bJTUs+m2PJAp48+T30EryY8sPYEhZCZEqfocsq1egO37CDUniCqhW9Py5OaePNjmRHrfHMBTEa9WVr4Kil7DZ9vs/JN8GK115rCWCgODhGbPS820HlxBDUztm+6HtaZ2CNebKWzR2Dowt9/HKlnDRSvwvmyM+otlpBWVVpk1LnqBwcKMXWDEN7Q9t+G4u4kvA3bvuYgp0K1R1iCXUfA24KT4x67x+pNk8yM9r55xb4v6U3mfTedgY7Tdca7bauy5/DREyQpBUbCNxQzC9duD8cR/BznoKbpEc3OYbRvv+nPo2ws4dLusAE3aNtQaqtamZCildwLuFV/34DNdefDA==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=tWU94TfTP+J4MILSmb/VP9w2y8g1pspqEvpHO3l8b7I=;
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
Changes in v2:
 - Enable lock context analysis in the LeapRAID Makefile.
 - Add __must_hold() annotations to the function definitions.

v1: https://lore.kernel.org/r/20261229123006.340282-1-doubled@leap-io-kernel.com/

 drivers/scsi/leapraid/Makefile        |  2 ++
 drivers/scsi/leapraid/leapraid_func.c |  4 ++++
 drivers/scsi/leapraid/leapraid_func.h | 15 ++++++++++-----
 drivers/scsi/leapraid/leapraid_os.c   |  1 +
 4 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/leapraid/Makefile b/drivers/scsi/leapraid/Makefile
index bdafc036cd00..605eb8417ed4 100644
--- a/drivers/scsi/leapraid/Makefile
+++ b/drivers/scsi/leapraid/Makefile
@@ -3,6 +3,8 @@
 # Makefile for the LEAPRAID drivers.
 #
 
+CONTEXT_ANALYSIS := y
+
 obj-$(CONFIG_SCSI_LEAPRAID) += leapraid.o
 leapraid-objs += leapraid_func.o \
 		leapraid_os.o \
diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 66b43c1c72e1..7e38acd9724e 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -972,6 +972,7 @@ void leapraid_build_ieee_sg(struct leapraid_adapter *adapter, void *sge,
 struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_from_tgt(
 		struct leapraid_adapter *adapter,
 		struct leapraid_starget_priv *tgt_priv)
+	__must_hold(&adapter->dev_topo.sas_dev_lock)
 {
 	assert_spin_locked(&adapter->dev_topo.sas_dev_lock);
 	if (tgt_priv->sas_dev)
@@ -1053,6 +1054,7 @@ struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_addr_and_rphy(
 		struct leapraid_adapter *adapter,
 		u64 sas_address,
 		struct sas_rphy *rphy)
+	__must_hold(&adapter->dev_topo.sas_dev_lock)
 {
 	struct leapraid_sas_dev *sas_dev;
 
@@ -1078,6 +1080,7 @@ struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_addr_and_rphy(
 struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_addr(
 		struct leapraid_adapter *adapter,
 		u64 sas_address, struct leapraid_card_port *port)
+	__must_hold(&adapter->dev_topo.sas_dev_lock)
 {
 	struct leapraid_sas_dev *sas_dev;
 
@@ -1126,6 +1129,7 @@ struct leapraid_sas_dev *leapraid_get_sas_dev_by_addr(
 
 struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_hdl(
 		struct leapraid_adapter *adapter, u16 hdl)
+	__must_hold(&adapter->dev_topo.sas_dev_lock)
 {
 	struct leapraid_sas_dev *sas_dev;
 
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
diff --git a/drivers/scsi/leapraid/leapraid_os.c b/drivers/scsi/leapraid/leapraid_os.c
index 749e50366dbc..cb7ed6231a38 100644
--- a/drivers/scsi/leapraid/leapraid_os.c
+++ b/drivers/scsi/leapraid/leapraid_os.c
@@ -172,6 +172,7 @@ static void leapraid_build_tm_req(struct leapraid_scsi_tm_req *scsi_tm_req,
 int leapraid_issue_tm(struct leapraid_adapter *adapter, u16 hdl, uint channel,
 		      uint id, uint lun, u8 type,
 		      u16 target_taskid, u8 tr_method)
+	__must_hold(&adapter->driver_cmds.tm_cmd.mutex)
 {
 	struct leapraid_scsi_tm_req *scsi_tm_req;
 	struct leapraid_scsiio_req *scsiio_req;
-- 
2.25.1

