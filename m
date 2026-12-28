Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491153;
	b=vBxz+If1h+gtg/fK/dT4LPtnv2FvdcZvP9ZLNjU3dDMczKIgs7EORU9bPESTq3IwDZXS
	 Y5UNUJwphTCXUsZTbckriMt9kq3h1Y2VuXYDS/6HrKangRp3lzu7bbc1WhjKCJVrWIYEC
	 +/b4CrJgIxxSF5zuVCZ2SlondoBL0BKftgVjAVXBKn9b9pzPVMkhqjnrZPJGBZrMCS+sp
	 NENEonX65b/3AEaYWpSr0ocymtd65tds0exyJ3A2H/LqvXU5Oi4mpWNYy8PvRjIxAOmfR
	 T3euky/mjYqeFADenobiuX2B4BqcUlXbeBnvQuk7dLjTv0QY4CrMHICQtXsv5j8RjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491153;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=abX1L0XHsxzbPLUyyQPyYE/OvWpcJ6HGsCyOGKir4GQ=;
	b=Itd+fNWrhwTs1OjunYTgF/XjNSBY9/wOnQPK6t3QQGkVqlOBdQ5Y6twPuV7QCAwk5Q9O
	 uvrlrL0bzoGPhHdnxi9uXjOj+S6IMrU8/tGvE2AaPS0qvhc73VtR8FeGCapsVQKSp+EHe
	 2cvBg9GBd3zpRyz7yTdqBp1s5B2W8ppu2pLZSI6SH8eiluF4wLqlhdnw9Rjx3r5w47yhA
	 cWO7GK/zEVuW7jmCZVzNPESdIy9HSFqAAGeS1v+i5QYzqHRfBMNNSCijaHfuIfutCn7FG
	 alFJZTs0eN2BCVHIJzVWW11FNwM1V5ydQPZeZVDn/6zhajZFyus7Thj52cerBVlj2mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UV+7sk5a;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C261606A31F;
	Mon, 28 Dec 2026 20:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C261606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UV+7sk5a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=abX1L
	0XHsxzbPLUyyQPyYE/OvWpcJ6HGsCyOGKir4GQ=; b=UV+7sk5aviZbGLTDRMXtJ
	w4RS6RjkDupBk6FxfD+69FWrKnfXfTniY7e2gDalYjGC3W939Ljiu1rVZw3t/cwq
	2RqnTYoKoUlzQ/88WdnE/OcYGO+aWSaXRrFIrijsILpGcDNxA6JFxwhkbzGBqift
	xKDJfj7IBQOaVbN79GKu0o=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQAn9jkGzDJrxT5EAA--.32760S2;
	Tue, 29 Dec 2026 04:52:22 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Satish Kharat <satishkh@cisco.com>,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Karan Tilak Kumar <kartilak@cisco.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Arun Easi <aeasi@cisco.com>,
	Gian Carlo Boffa <gcboffa@cisco.com>,
	Arulprabhu Ponnusamy <arulponn@cisco.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: fnic: Avoid waiting for the FDMI timer under fnic_lock
Date: Tue, 29 Dec 2026 04:52:18 +0800
Message-ID: <20261228205218.69602-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQAn9jkGzDJrxT5EAA--.32760S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZryDCw15Gr4UZw1fuF4kWFg_yoWrKFyDpa
	9aqwsxAryDJ3y0yrn3Zw1kGFyxZF93Jry8Ar48CayfCFZ3JFy5tF18WFyvvFW3AFWjyF9x
	Zrs5tw1avw1UtaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBEb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
	52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtV
	WrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAK
	I48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwV
	W7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWx
	JVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMI
	IF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jfsqXUUUUU
	=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

FDMI response handling and link-down processing in fdls_disc.c call
timer_delete_sync(&iport->fabric.fdmi_timer) while holding
fnic->fnic_lock, whereas fdls_fdmi_timer_callback() acquires
fnic->fnic_lock on entry. If the timer expires on another CPU while
fnic_lock is held, both CPUs spin forever.

Use non-blocking timer_delete() at the four fnic_lock-protected call
sites (clearing fdmi_pending first where applicable), and check
timer_pending(t) alongside fdmi_pending under fnic_lock in
fdls_fdmi_timer_callback() so an expired PLOGI callback that waited on
fnic_lock does not abort a newly armed registration timer. Initialize
fdmi_timer once in fnic_fdls_disc_init() instead of re-calling
timer_setup() on each link-up, and call timer_delete_sync()
unconditionally in fnic_remove() after flushing fnic_event_queue.

Fixes: 09c1e6ab4ab2 ("scsi: fnic: Add and integrate support for FDMI")
Fixes: 74f46a0524f8 ("scsi: fnic: Turn off FDMI ACTIVE flags on link down")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/scsi/fnic/fdls_disc.c | 15 +++++++--------
 drivers/scsi/fnic/fnic_main.c |  3 +--
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/fnic/fdls_disc.c b/drivers/scsi/fnic/fdls_disc.c
index b04bb9a5d..c11518469 100644
--- a/drivers/scsi/fnic/fdls_disc.c
+++ b/drivers/scsi/fnic/fdls_disc.c
@@ -2450,8 +2450,8 @@ void fdls_fdmi_timer_callback(struct timer_list *t)
 	FNIC_FCS_DBG(KERN_INFO, fnic,
 		"iport->fabric.fdmi_pending: 0x%x\n", iport->fabric.fdmi_pending);
 
-	if (!iport->fabric.fdmi_pending) {
-		/* timer expired after fdmi responses received. */
+	if (!iport->fabric.fdmi_pending || timer_pending(t)) {
+		/* timer expired after fdmi responses received or rearmed. */
 		spin_unlock_irqrestore(&fnic->fnic_lock, flags);
 		return;
 	}
@@ -2657,8 +2657,6 @@ static void fnic_fdls_start_plogi(struct fnic_iport_s *iport)
 	if ((fnic_fdmi_support == 1) && (!(iport->flags & FNIC_FDMI_ACTIVE))) {
 		/* we can do FDMI at the same time */
 		iport->fabric.fdmi_retry = 0;
-		timer_setup(&iport->fabric.fdmi_timer, fdls_fdmi_timer_callback,
-					0);
 		fdls_send_fdmi_plogi(iport);
 		iport->flags |= FNIC_FDMI_ACTIVE;
 	}
@@ -3865,8 +3863,8 @@ static void fdls_process_fdmi_plogi_rsp(struct fnic_iport_s *iport,
 	fdls_free_oxid(iport, oxid, &iport->active_oxid_fdmi_plogi);
 
 	if (ntoh24(fchdr->fh_s_id) == FC_FID_MGMT_SERV) {
-		timer_delete_sync(&iport->fabric.fdmi_timer);
 		iport->fabric.fdmi_pending = 0;
+		timer_delete(&iport->fabric.fdmi_timer);
 		switch (plogi_rsp->els.fl_cmd) {
 		case ELS_LS_ACC:
 			FNIC_FCS_DBG(KERN_INFO, fnic,
@@ -3934,7 +3932,7 @@ static void fdls_process_fdmi_reg_ack(struct fnic_iport_s *iport,
 		 iport->fcid);
 
 	if (!iport->fabric.fdmi_pending) {
-		timer_delete_sync(&iport->fabric.fdmi_timer);
+		timer_delete(&iport->fabric.fdmi_timer);
 		FNIC_FCS_DBG(KERN_INFO, fnic,
 					 "iport fcid: 0x%x: Canceling FDMI timer\n",
 					 iport->fcid);
@@ -4029,7 +4027,7 @@ static void fdls_process_fdmi_abts_rsp(struct fnic_iport_s *iport,
 	 * Otherwise, let the timer pop and take the appropriate action.
 	 */
 	if (!(iport->fabric.fdmi_pending & FDLS_FDMI_ABORT_PENDING)) {
-		timer_delete_sync(&iport->fabric.fdmi_timer);
+		timer_delete(&iport->fabric.fdmi_timer);
 		if (!iport->fabric.fdmi_pending)
 			fdls_fdmi_retry_plogi(iport);
 	}
@@ -5260,6 +5258,7 @@ void fnic_fdls_recv_frame(struct fnic_iport_s *iport, void *rx_frame,
 
 void fnic_fdls_disc_init(struct fnic_iport_s *iport)
 {
+	timer_setup(&iport->fabric.fdmi_timer, fdls_fdmi_timer_callback, 0);
 	fdls_reset_oxid_pool(iport);
 	fdls_set_state((&iport->fabric), FDLS_STATE_INIT);
 }
@@ -5291,8 +5290,8 @@ void fnic_fdls_link_down(struct fnic_iport_s *iport)
 
 	if (fnic_fdmi_support == 1) {
 		if (iport->fabric.fdmi_pending > 0) {
-			timer_delete_sync(&iport->fabric.fdmi_timer);
 			iport->fabric.fdmi_pending = 0;
+			timer_delete(&iport->fabric.fdmi_timer);
 		}
 		iport->flags &= ~FNIC_FDMI_ACTIVE;
 	}
diff --git a/drivers/scsi/fnic/fnic_main.c b/drivers/scsi/fnic/fnic_main.c
index a19c0b0d8..f0430f131 100644
--- a/drivers/scsi/fnic/fnic_main.c
+++ b/drivers/scsi/fnic/fnic_main.c
@@ -1322,8 +1322,7 @@ static void fnic_remove(struct pci_dev *pdev)
 		fnic_fcoe_reset_vlans(fnic);
 	}
 
-	if ((fnic_fdmi_support == 1) && (fnic->iport.fabric.fdmi_pending > 0))
-		timer_delete_sync(&fnic->iport.fabric.fdmi_timer);
+	timer_delete_sync(&fnic->iport.fabric.fdmi_timer);
 
 	fnic_nvmef_debugfs_remove(fnic);
 	fnic_stats_debugfs_remove(fnic);
-- 
2.25.1

