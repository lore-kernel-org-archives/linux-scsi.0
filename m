Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491023;
	b=AU7sfi9jLcPckRvQpyUsVuMj0eq74tO2aJKr1xP/gevJMnHXvrq8Rn/BYZLVcU6vPLU/
	 2QiCtwd57rOw/yUwW9tETHRuyRHHTm8smvaE8NOys9YYISuOn191yyzcqGG4EZE6KporF
	 xCqf4yI30ZFFi6HrZJ0YQ1c1mxb13qv34EmbHjHZKRn7vrFGDHScV9I9XPUoSv9sjB7Hu
	 tY9CoJfvEGa07rfYe3OskIbCXbUo/VA47aZiJeqUhd/933d8wsSWjrrtuKEc6SBuC8KeE
	 bmdEROGF/4C1rkOWag1/z2X9TsluBkP9za91rkVzvPlFSEUC6cmscvHFHUqdo5oSQlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491023;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DdR+ynoTUCADhPWH90sXD37+h4GI6Awkkq4Bv3c26gs=;
	b=E+mrHkOTjJnlygPGqqzFBEDU1G4OLz5oWvkgWNMFkI5DYcwjwJBP30nMZAPHFSSmI0WU
	 e4IxU0rZW5p8h+ttjk6Fvbf5CI+QYJGu496qTch+pG9MWXxJAjHRF/PwEfxg9uhBqbjEH
	 +8fX5u592A8d5ewVDjlcrEt42slepgnU9C+LmQImaOKCnCkSEgpDarWiY9sM30kavAcL7
	 Qb3ko+SMgXQkLBwldAbQvtj1WCxn/FNRrKBf4bYnZ7L1BqShK1ZxlId1Ic7HKny45eTWS
	 CjZZIqgqhVnPiFBoE3uGa9tcIECXlNgTcKT8lrlndEU/6G1DiSuBvhCv8sVZX0ZBvvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=BeoN8Xew;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 738AA606A31F;
	Mon, 28 Dec 2026 20:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=BeoN8Xew
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=DdR+y
	noTUCADhPWH90sXD37+h4GI6Awkkq4Bv3c26gs=; b=BeoN8XewQV+a+KPCBmncZ
	lDBBIdsWLueZzuG76hItAH9er2hk+Vz4JGvZt0B/Y2wTVDVvbcCBz7AhYpIMiZE7
	PHq+a+3S+2gkP+MFcoDAMUfdS51858mDTmQe/J50L/CZSJUHAKO7umTKgMslCHDU
	i8rgzwrRVbqbMfzLbMUiQY=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQDHILaGyzJr78gqAA--.20199S2;
	Tue, 29 Dec 2026 04:50:14 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Nihar Panda <niharp@linux.ibm.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	linux-s390@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: zfcp: Take erp_lock before port_list_lock on incoming events
Date: Tue, 29 Dec 2026 04:50:07 +0800
Message-ID: <20261228205007.69372-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yQQGZQDHILaGyzJr78gqAA--.20199S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Ww4xCw1fKr47XFykCrW5GFg_yoW7uF1UpF
	s3tFyay3yjvay09r43AFWDCr4Fgw4F93y0yayjkw1S9FyUJF1avr9rJasa9F90yr1DW3sr
	AFZ0q3WDAFnrJrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6r
	W5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6F
	1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUVqg4UUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

The RSCN, WWPN and port-closed handlers can request port recovery
while holding port_list_lock for reading. The recovery helpers take
erp_lock for writing, reversing the order used by adapter recovery.

For example, commit 242ec1455151 ("scsi: zfcp: fix scsi_eh host reset
with port_forced ERP for non-NPIV FCP devices") added a path where
the SCSI error handler holds erp_lock and tries to read the port
list. On s390 this process-context reader can queue behind a writer
such as zfcp_sysfs_port_remove_store(). The writer waits for the
incoming event handler, which in turn waits for erp_lock.

For an RSCN, take erp_lock before walking the list and use the
internal port reopen helper. For individual ports, hold a device
reference across the recovery request and release port_list_lock
before taking erp_lock.

Fixes: ecf0c7721b10 ("[SCSI] zfcp: Replace global config_lock with local list locks")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/s390/scsi/zfcp_erp.c | 17 +++++++++++++++++
 drivers/s390/scsi/zfcp_ext.h |  2 ++
 drivers/s390/scsi/zfcp_fc.c  | 28 ++++++++--------------------
 drivers/s390/scsi/zfcp_fsf.c | 10 ++++++++--
 4 files changed, 35 insertions(+), 22 deletions(-)

diff --git a/drivers/s390/scsi/zfcp_erp.c b/drivers/s390/scsi/zfcp_erp.c
index adfe15f5cb42..9b646d51646b 100644
--- a/drivers/s390/scsi/zfcp_erp.c
+++ b/drivers/s390/scsi/zfcp_erp.c
@@ -654,6 +654,23 @@ void zfcp_erp_port_forced_reopen_all(struct zfcp_adapter *adapter,
 	write_unlock_irqrestore(&adapter->erp_lock, flags);
 }
 
+void zfcp_erp_port_reopen_disconnected(struct zfcp_adapter *adapter,
+				       int clear, char *dbftag)
+{
+	unsigned long flags;
+	struct zfcp_port *port;
+
+	write_lock_irqsave(&adapter->erp_lock, flags);
+	read_lock(&adapter->port_list_lock);
+	list_for_each_entry(port, &adapter->port_list, list) {
+		if (port->d_id)
+			continue;
+		_zfcp_erp_port_reopen(port, clear, dbftag);
+	}
+	read_unlock(&adapter->port_list_lock);
+	write_unlock_irqrestore(&adapter->erp_lock, flags);
+}
+
 static void _zfcp_erp_port_reopen_all(struct zfcp_adapter *adapter,
 				      int clear, char *dbftag)
 {
diff --git a/drivers/s390/scsi/zfcp_ext.h b/drivers/s390/scsi/zfcp_ext.h
index cafdeaf29195..627caab2c003 100644
--- a/drivers/s390/scsi/zfcp_ext.h
+++ b/drivers/s390/scsi/zfcp_ext.h
@@ -78,6 +78,8 @@ extern void zfcp_erp_port_shutdown(struct zfcp_port *, int, char *);
 extern void zfcp_erp_port_forced_reopen(struct zfcp_port *, int, char *);
 extern void zfcp_erp_port_forced_reopen_all(struct zfcp_adapter *adapter,
 					    int clear, char *dbftag);
+void zfcp_erp_port_reopen_disconnected(struct zfcp_adapter *adapter,
+				       int clear, char *dbftag);
 extern void zfcp_erp_set_lun_status(struct scsi_device *, u32);
 extern void zfcp_erp_clear_lun_status(struct scsi_device *, u32);
 extern void zfcp_erp_lun_reopen(struct scsi_device *, int, char *);
diff --git a/drivers/s390/scsi/zfcp_fc.c b/drivers/s390/scsi/zfcp_fc.c
index 05d081297879..12ec54fa9ebd 100644
--- a/drivers/s390/scsi/zfcp_fc.c
+++ b/drivers/s390/scsi/zfcp_fc.c
@@ -272,18 +272,9 @@ static void zfcp_fc_incoming_rscn(struct zfcp_fsf_req *fsf_req)
 
 	if (no_entries > 1) {
 		/* handle failed ports */
-		unsigned long flags;
-		struct zfcp_port *port;
-
-		read_lock_irqsave(&adapter->port_list_lock, flags);
-		list_for_each_entry(port, &adapter->port_list, list) {
-			if (port->d_id)
-				continue;
-			zfcp_erp_port_reopen(port,
-					     ZFCP_STATUS_COMMON_ERP_FAILED,
-					     "fcrscn1");
-		}
-		read_unlock_irqrestore(&adapter->port_list_lock, flags);
+		zfcp_erp_port_reopen_disconnected(adapter,
+						  ZFCP_STATUS_COMMON_ERP_FAILED,
+						  "fcrscn1");
 	}
 
 	for (i = 1; i < no_entries; i++) {
@@ -300,17 +291,14 @@ static void zfcp_fc_incoming_rscn(struct zfcp_fsf_req *fsf_req)
 
 static void zfcp_fc_incoming_wwpn(struct zfcp_fsf_req *req, u64 wwpn)
 {
-	unsigned long flags;
 	struct zfcp_adapter *adapter = req->adapter;
 	struct zfcp_port *port;
 
-	read_lock_irqsave(&adapter->port_list_lock, flags);
-	list_for_each_entry(port, &adapter->port_list, list)
-		if (port->wwpn == wwpn) {
-			zfcp_erp_port_forced_reopen(port, 0, "fciwwp1");
-			break;
-		}
-	read_unlock_irqrestore(&adapter->port_list_lock, flags);
+	port = zfcp_get_port_by_wwpn(adapter, wwpn);
+	if (port) {
+		zfcp_erp_port_forced_reopen(port, 0, "fciwwp1");
+		put_device(&port->dev); /* undo zfcp_get_port_by_wwpn() */
+	}
 }
 
 static void zfcp_fc_incoming_plogi(struct zfcp_fsf_req *req)
diff --git a/drivers/s390/scsi/zfcp_fsf.c b/drivers/s390/scsi/zfcp_fsf.c
index 1ea6ab720fc0..2b52224edd79 100644
--- a/drivers/s390/scsi/zfcp_fsf.c
+++ b/drivers/s390/scsi/zfcp_fsf.c
@@ -107,16 +107,22 @@ static void zfcp_fsf_status_read_port_closed(struct zfcp_fsf_req *req)
 	unsigned long flags;
 	struct fsf_status_read_buffer *sr_buf = req->data;
 	struct zfcp_adapter *adapter = req->adapter;
-	struct zfcp_port *port;
+	struct zfcp_port *port, *found = NULL;
 	int d_id = ntoh24(sr_buf->d_id);
 
 	read_lock_irqsave(&adapter->port_list_lock, flags);
 	list_for_each_entry(port, &adapter->port_list, list)
 		if (port->d_id == d_id) {
-			zfcp_erp_port_reopen(port, 0, "fssrpc1");
+			if (get_device(&port->dev))
+				found = port;
 			break;
 		}
 	read_unlock_irqrestore(&adapter->port_list_lock, flags);
+
+	if (found) {
+		zfcp_erp_port_reopen(found, 0, "fssrpc1");
+		put_device(&found->dev);
+	}
 }
 
 void zfcp_fsf_fc_host_link_down(struct zfcp_adapter *adapter)

