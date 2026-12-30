Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798634207;
	b=SoHYBvNyyo+J+OKZoqzPPhm2vN6IP3gXyfcgaZz2nrL1tKATFusqDCPiy0beR4g6I9VJ
	 flLgJUQWWHTvWpmshj6vKFAWBT/76w1pk447BQb76pBdE7NgkJ44AlDfajvj/0cObERVU
	 skwVCkq9LsilvfjNZHgZN5VFPxNQAQdLlxha4MHpoK3yiFhKmccuKpZqzbYdgFFSTi4pg
	 uO5z6BZi8JoiTbTInX6NXvogQ+Tmegn1kdmjrnUK8mvfSh34wbMA5hzkL2eL29eSo0jvr
	 RBW+hA5g+jjm998+P7ISPyC7Ry8QZQNXLRXjLLjOYiFrOcd5PJIyWtdakWXo1VWz7Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634207;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bNtPQVlcSJLIHmdtiyx5C8ppygehnbw9Oq0zeO6YBf0=;
	b=QYvyXA6WyicgWabL3fSdwjfB/yDM87fgfTMJrS9Hj9c81PCTRbs4tjtoNEnZkZNgp1Hn
	 hairWmWyI947Njg02J4Ai8whcsQ2Y0w9qkou1d2mtpT4zYk+/GElFdmFrwdchJFrF4kQI
	 xLbfhbveR8HO7E/I9L0UKwpzVZ/y0PYpA2bLdeJ8DFjufI//uEglnL/1qp6ZRpjkxbR4Y
	 VwFwpPVTYVa6ZvsFCH77OrQZje8w+zUcjIX8GgiOKx60kSiZRFaCpHEPlW1/dNR1+CK4z
	 PVU7qDlZhQfr77a42CZhRIW5KMvjt1VDsGsPfk70S3ViZNL/OXQrJQ+aKveqT959+8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqIrkhPX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30844606A68B;
	Wed, 30 Dec 2026 12:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqIrkhPX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798634206;
	b=0VisjQ0w5zS1+SBEOR+ZYfGAnXuPv/jZ24EILKMfK8gnSWKUHka60PYxph2rrza+3Zw0
	 R7k5RAbU/OxS1Op2UfYcwM0nhTQnVacxZy8SmHQdc/y/ZxDFovpiWAydKP2E1Cz01zmf3
	 Doe7Z9A1rUFe9FQ+DNIi1qsvXhurai9uNyq0cAunDA0iOcQ4VybThlRlqtxMIujSnG57f
	 odxV3rsuD1X/uzHwJugsukcdi0QkcXaDoOXopqH7btBLIcOxA3jCPuXI9EUz4TBnY3QMw
	 ImrXVqYQiDsCvBfuj5tP30BhMFCiYxx2Yk5r8xiDj5bYVDDRdpYld9sfiLt3ENxQaIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634206;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bNtPQVlcSJLIHmdtiyx5C8ppygehnbw9Oq0zeO6YBf0=;
	b=PsRK2tJrnsmuA66k0FaVlMqt4cuoTbrnUpFMzgH2MLq20zpULrI1fkS86lTcPwrTA2PZ
	 41jqNj65A95JYwAhBEUW09ysiaMBVeYEqezfwxR6uzOaJnW3PDms/jAhPrdrMKUp33WyP
	 bdVDI7wkqGsQJCWFD7xWDTPu3hwJZDwbSoxA5GOh24z+o/oP3/q846PYbGAdFZmyax4/a
	 JO7xF2A/ZuE7uzpwnIpHOj/M30FoQtVWTW8tmp8IQSTRLrs7h9li5OhJ7zIc4Oq75wEZo
	 ohBBpHGS/cWs35hIy6A1akIPZzFXTl7jEmYn7QrFuIhBpQRMvK78Q9AeVcsCjx/alJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 493BE1F000DB;
	Wed, 30 Dec 2026 12:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634206;
	bh=bNtPQVlcSJLIHmdtiyx5C8ppygehnbw9Oq0zeO6YBf0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IqIrkhPXEi+qcUQ7cObSPgLKOrF2/H0yUYz4peUFrOMmJsUYLvhauG+JYyDWWJnG7
	 6F/t1NqWtA6qK3FiqvHfotO0D7YJVKnbGGzGiFoAl6+ohTe9/OCIKrgKtH72jSZmtx
	 ARf4+gcLiCzlo3NJtCEAydq0l/DgUTG315BkLIS/MdIJL/vUZHOggM62NQ9Dnp+45v
	 GdskGRjDy140KXYjxgUkzyPWxYvzHIBeyJ1GdgmJdpukjOEtDpCFYUhoIl+iyYdH4S
	 78+cdovoNmkukWAC2sjd/WdwYwHCBvPB676tClhMsKZHUI/WEkXCOOhECALVdglKUe
	 azWmXyytal8UA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7B6D58B2D;
	Wed, 30 Dec 2026 12:36:44 +0000 (UTC)
From: Sirius Crimson via B4 Relay <devnull+crimson1984.foxmail.com@kernel.org>
Date: Wed, 30 Dec 2026 20:36:37 +0800
Subject: [PATCH 1/3] scsi: ufs: core: serialize MCQ abort and completion
 handling
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-ufs-mcq-qcom-fixes-v1-1-dd133bd72a8e@foxmail.com>
References: <20261230-ufs-mcq-qcom-fixes-v1-0-dd133bd72a8e@foxmail.com>
In-Reply-To: <20261230-ufs-mcq-qcom-fixes-v1-0-dd133bd72a8e@foxmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Sirius Crimson <crimson1984@foxmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798634198; l=15575;
 i=crimson1984@foxmail.com; s=20261230; h=from:subject:message-id;
 bh=6NaxJW6IKRKFzJPjLfJcAHdoJJiBGYJvThGXX34LzVQ=;
 b=S1NR8aqBbL9AWnZSFAT/72xygquFV2gjFNKE7mXS/lDu/H3hbLyRgeoP2O6I72Oge2ajndgJn
 gMAEj5MUmaVCSNbe6+i0z8jkOvACT5hszu1K774oYtOA/dpaM/fCrDf
X-Developer-Key: i=crimson1984@foxmail.com; a=ed25519;
 pk=Vh5nVWrfRy/LcI5rN1cHSVP6EOgYk0snlrCyp5JKRIo=
X-Endpoint-Received: by B4 Relay for crimson1984@foxmail.com/20261230 with
 auth_id=2052
X-Original-From: Sirius Crimson <crimson1984@foxmail.com>
Reply-To: crimson1984@foxmail.com
Content-Transfer-Encoding: 7bit

From: Sirius Crimson <crimson1984@foxmail.com>

In MCQ mode, neither blk_mq_rq_state() nor SCMD_STATE_COMPLETE reliably
distinguishes a timed-out request that is still owned by the MCQ
completion path from one that has already finished scsi_done():

- ufshcd_mcq_sq_cleanup() previously polled OCS only for device
  management commands, even though CUS can become visible before the
  matching CQE for SCSI commands as well.
- ufshcd_mcq_force_compl_one() checked only SCMD_STATE_COMPLETE, which
  scsi_timeout() can set before any CQE arrives.
- ufshcd_mcq_sqe_search() stopped the controller SQ without holding
  hwq->sq_lock against concurrent submissions and ignored stop/start
  errors.
- ufshcd_clear_lu_cmds() ignored ufshcd_clear_cmd() failures during LU
  reset.

Track active MCQ ownership explicitly and serialize recovery against
submission and completion:

- Add bool mcq_pending to struct ufshcd_lrb, set it under hwq->sq_lock
  in ufshcd_send_command(), clear it before scsi_done() in
  ufshcd_compl_one_cqe(), and initialize it in ufshcd_init_cmd_priv().
- Add ufshcd_mcq_poll_pending() to reap the CQ and read mcq_pending
  under hwq->cq_lock, and use it in ufshcd_mcq_sq_cleanup(),
  ufshcd_mcq_abort(), and ufshcd_cmd_inflight().
- Guard ufshcd_mcq_sqe_search() with hwq->sq_lock using
  spin_lock_irqsave() (matching ufshcd_send_command(), which can run in
  softirq context), return a signed status (1 found, 0 absent, negative
  on error), and return -EOPNOTSUPP early when
  UFSHCD_QUIRK_MCQ_BROKEN_RTC is set so broken-RTC controllers fail
  abort cleanly without touching sq_mutex or stopping the SQ.
- Propagate ufshcd_clear_cmd() failures from ufshcd_clear_lu_cmds() via
  struct ufshcd_lu_reset.
- Move lrbp->req_abort_skip initialization into __ufshcd_setup_cmd() so
  all commands start with a clean flag.

Tested on Xiaomi MIX Flip (SM8650, UFS 4.0 with 9 MCQ queues).

Codex was used to assist with drafting the patch and commit message;
the changes were reviewed and verified by the author.

Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>
---
 drivers/ufs/core/ufs-mcq.c     | 79 ++++++++++++++++++++++--------------------
 drivers/ufs/core/ufshcd-priv.h |  3 +-
 drivers/ufs/core/ufshcd.c      | 76 +++++++++++++++++++++++-----------------
 include/ufs/ufshcd.h           |  2 ++
 4 files changed, 90 insertions(+), 70 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 005a7046247303e7790be330b126493b2a736734..16ccbe3248b9b4623183a3a4b9210040e48dfc01 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -555,20 +555,16 @@ static int ufshcd_mcq_sq_start(struct ufs_hba *hba, struct ufs_hw_queue *hwq)
 }
 
 /*
- * Reap the CQ directly so that progress does not depend on interrupt
- * delivery. ufshcd_compl_one_cqe() updates the OCS under cq_lock before
- * calling scsi_done(). Holding cq_lock while reading the OCS makes sure that
- * the completion has finished once the updated OCS is observed, even if the
- * CQE was reaped by the interrupt handler.
+ * Reap the CQ even if interrupt delivery is delayed. Synchronize with the
+ * IRQ handler so that it has finished scsi_done() before the tag is reused.
  */
-static enum utp_ocs ufshcd_mcq_poll_ocs(struct ufs_hba *hba,
-					struct ufs_hw_queue *hwq,
-					struct ufshcd_lrb *lrbp)
+bool ufshcd_mcq_poll_pending(struct ufs_hba *hba, struct ufs_hw_queue *hwq,
+			     struct ufshcd_lrb *lrbp)
 {
 	ufshcd_mcq_poll_cqe_lock(hba, hwq);
 
 	guard(spinlock_irqsave)(&hwq->cq_lock);
-	return lrbp->utr_descriptor_ptr->header.ocs;
+	return lrbp->mcq_pending;
 }
 
 /**
@@ -630,20 +626,15 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 			 __func__, id,
 			 FIELD_GET(SQ_ICU_ERR_CODE_MASK, readl(reg)));
 
-	/*
-	 * For device management commands, there is no order guaranteed between
-	 * OCS update and CUS update, which is why we need to wait here. SCSI
-	 * commands are excluded because the OCS in their UTRD is not updated
-	 * from the CQE.
-	 */
-	if (!err && blk_mq_is_reserved_rq(rq)) {
-		enum utp_ocs ocs;
+	/* CUS may become visible before the corresponding CQE. */
+	if (!err) {
+		bool pending;
 
-		err = read_poll_timeout(ufshcd_mcq_poll_ocs, ocs,
-					ocs != OCS_INVALID_COMMAND_STATUS, 20,
-					MCQ_POLL_US, false, hba, hwq, lrbp);
+		err = read_poll_timeout(ufshcd_mcq_poll_pending, pending,
+					!pending, 20, MCQ_POLL_US, false,
+					hba, hwq, lrbp);
 		if (err)
-			dev_err(hba->dev, "%s: OCS not updated. hwq=%d, tag=%d err=%d\n",
+			dev_err(hba->dev, "%s: missing completion. hwq=%d, tag=%d err=%d\n",
 				__func__, id, task_tag, err);
 	}
 
@@ -674,35 +665,37 @@ static void ufshcd_mcq_nullify_sqe(struct utp_transfer_req_desc *utrd)
  * @hwq: Hardware Queue to be searched.
  * @task_tag: The command's task tag.
  *
- * Return: true if the SQE containing the command is present in the SQ
- * (not fetched by the controller); returns false if the SQE is not in the SQ.
+ * Return: 1 if the command was found, 0 if absent, or a negative error
+ * if the queue could not be searched or restarted.
  */
-static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
-				  struct ufs_hw_queue *hwq, int task_tag)
+static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
+				 struct ufs_hw_queue *hwq, int task_tag)
 {
 	struct scsi_cmnd *cmd = ufshcd_tag_to_cmd(hba, task_tag);
 	struct ufshcd_lrb *lrbp;
 	struct utp_transfer_req_desc *utrd;
 	__le64  cmd_desc_base_addr;
-	bool ret = false;
+	unsigned long flags;
+	int ret, err;
 	u64 addr, match;
 	u32 sq_head_slot;
 
 	if (hba->quirks & UFSHCD_QUIRK_MCQ_BROKEN_RTC)
-		return true;
+		return -EOPNOTSUPP;
 
 	if (!cmd)
-		return false;
+		return -EINVAL;
 
 	lrbp = scsi_cmd_priv(cmd);
 
 	mutex_lock(&hwq->sq_mutex);
+	ret = ufshcd_mcq_sq_stop(hba, hwq);
+	if (ret)
+		goto unlock;
 
-	ufshcd_mcq_sq_stop(hba, hwq);
+	/* SQ stop only stops the controller, not concurrent submissions. */
+	spin_lock_irqsave(&hwq->sq_lock, flags);
 	sq_head_slot = ufshcd_mcq_get_sq_head_slot(hwq);
-	if (sq_head_slot == hwq->sq_tail_slot)
-		goto out;
-
 	cmd_desc_base_addr = lrbp->utr_descriptor_ptr->command_desc_base_addr;
 	addr = le64_to_cpu(cmd_desc_base_addr) & CQE_UCD_BA;
 
@@ -711,17 +704,20 @@ static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 		match = le64_to_cpu(utrd->command_desc_base_addr) & CQE_UCD_BA;
 		if (addr == match) {
 			ufshcd_mcq_nullify_sqe(utrd);
-			ret = true;
-			goto out;
+			ret = 1;
+			break;
 		}
 
 		sq_head_slot++;
 		if (sq_head_slot == hwq->max_entries)
 			sq_head_slot = 0;
 	}
+	spin_unlock_irqrestore(&hwq->sq_lock, flags);
 
-out:
-	ufshcd_mcq_sq_start(hba, hwq);
+	err = ufshcd_mcq_sq_start(hba, hwq);
+	if (err)
+		ret = err;
+unlock:
 	mutex_unlock(&hwq->sq_mutex);
 	return ret;
 }
@@ -755,7 +751,16 @@ int ufshcd_mcq_abort(struct scsi_cmnd *cmd)
 		return FAILED;
 	}
 
-	if (ufshcd_mcq_sqe_search(hba, hwq, tag)) {
+	if (!ufshcd_mcq_poll_pending(hba, hwq, lrbp))
+		return SUCCESS;
+
+	err = ufshcd_mcq_sqe_search(hba, hwq, tag);
+	if (err < 0) {
+		dev_err(hba->dev, "%s: SQ search failed. hwq=%d, tag=%d, err=%d\n",
+			__func__, hwq->id, tag, err);
+		return FAILED;
+	}
+	if (err) {
 		/*
 		 * Failure. The command should not be "stuck" in SQ for
 		 * a long time which resulted in command being aborted.
diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 99f654b79035fcf4a518ac2fa52eedb03d0e175a..c1f7c5222ea558e5abad122dd73e62106fa8d7dd 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -75,7 +75,8 @@ struct ufs_hw_queue *ufshcd_mcq_req_to_hwq(struct ufs_hba *hba,
 					   struct request *req);
 void ufshcd_mcq_compl_all_cqes_lock(struct ufs_hba *hba,
 				    struct ufs_hw_queue *hwq);
-bool ufshcd_cmd_inflight(struct scsi_cmnd *cmd);
+bool ufshcd_mcq_poll_pending(struct ufs_hba *hba, struct ufs_hw_queue *hwq,
+			     struct ufshcd_lrb *lrbp);
 int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag);
 int ufshcd_mcq_abort(struct scsi_cmnd *cmd);
 u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i);
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index dfe7a25ab88e2e39ab75ddc7c9d520eadce97330..08cbba9aac97a223b6e378de23994f689979be82 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2446,11 +2446,12 @@ static inline void ufshcd_send_command(struct ufs_hba *hba,
 		struct utp_transfer_req_desc *src = lrbp->utr_descriptor_ptr;
 		struct utp_transfer_req_desc *dest;
 
-		spin_lock(&hwq->sq_lock);
+		spin_lock_irqsave(&hwq->sq_lock, flags);
 		dest = hwq->sqe_base_addr + hwq->sq_tail_slot;
+		lrbp->mcq_pending = true;
 		memcpy(dest, src, utrd_size);
 		ufshcd_inc_sq_tail(hwq);
-		spin_unlock(&hwq->sq_lock);
+		spin_unlock_irqrestore(&hwq->sq_lock, flags);
 	} else {
 		spin_lock_irqsave(&hba->outstanding_lock, flags);
 		if (hba->vops && hba->vops->setup_xfer_req)
@@ -3035,6 +3036,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
+	lrbp->req_abort_skip = false;
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -3046,7 +3048,6 @@ static void ufshcd_setup_scsi_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 
 	__ufshcd_setup_cmd(hba, cmd, lun, tag);
 	lrbp->intr_cmd = !ufshcd_is_intr_aggr_allowed(hba);
-	lrbp->req_abort_skip = false;
 
 	ufshcd_comp_scsi_upiu(hba, cmd);
 }
@@ -3099,12 +3100,12 @@ static void ufshcd_map_queues(struct Scsi_Host *shost)
 	}
 }
 
-/*
- * The only purpose of this function is to make the SCSI core skip the memset()
- * call for the private command data.
- */
+/* Avoid clearing all private command data on every dispatch. */
 static int ufshcd_init_cmd_priv(struct Scsi_Host *host, struct scsi_cmnd *cmd)
 {
+	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
+
+	lrbp->mcq_pending = false;
 	return 0;
 }
 
@@ -3232,15 +3233,17 @@ static int ufshcd_compose_dev_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	return ufshcd_compose_devman_upiu(hba, cmd);
 }
 
-/*
- * Check with the block layer if the command is inflight
- * @cmd: command to check.
- *
- * Return: true if command is inflight; false if not.
- */
-bool ufshcd_cmd_inflight(struct scsi_cmnd *cmd)
+static bool ufshcd_cmd_inflight(struct ufs_hba *hba, struct scsi_cmnd *cmd)
 {
-	return cmd && blk_mq_rq_state(scsi_cmd_to_rq(cmd)) == MQ_RQ_IN_FLIGHT;
+	struct request *rq = scsi_cmd_to_rq(cmd);
+	struct ufs_hw_queue *hwq;
+
+	if (!hba->mcq_enabled)
+		return blk_mq_rq_state(rq) == MQ_RQ_IN_FLIGHT;
+
+	/* A timed-out request remains in flight even after scsi_done(). */
+	hwq = ufshcd_mcq_req_to_hwq(hba, rq);
+	return hwq && ufshcd_mcq_poll_pending(hba, hwq, scsi_cmd_priv(cmd));
 }
 
 /*
@@ -6030,6 +6033,8 @@ void ufshcd_compl_one_cqe(struct ufs_hba *hba, int task_tag,
 			(struct utp_upiu_req *)lrbp->ucd_rsp_ptr);
 		cmd->result = 0;
 	}
+	if (cqe)
+		lrbp->mcq_pending = false;
 	/* Do not touch lrbp after scsi_done() has been called. */
 	scsi_done(cmd);
 }
@@ -6133,6 +6138,7 @@ static int ufshcd_poll(struct Scsi_Host *shost, unsigned int queue_num)
 static bool ufshcd_mcq_force_compl_one(struct request *rq, void *priv)
 {
 	struct scsi_cmnd *cmd = blk_mq_rq_to_pdu(rq);
+	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
 	struct scsi_device *sdev = rq->q->queuedata;
 	struct Scsi_Host *shost = sdev->host;
 	struct ufs_hba *hba = shost_priv(shost);
@@ -6146,10 +6152,14 @@ static bool ufshcd_mcq_force_compl_one(struct request *rq, void *priv)
 	 * them explicitly.
 	 */
 	scoped_guard(spinlock_irqsave, &hwq->cq_lock) {
-		if (!test_bit(SCMD_STATE_COMPLETE, &cmd->state)) {
-			set_host_byte(cmd, DID_REQUEUE);
+		/* scsi_timeout() can set SCMD_STATE_COMPLETE before any CQE. */
+		if (lrbp->mcq_pending) {
+			lrbp->mcq_pending = false;
 			ufshcd_release_scsi_cmd(hba, cmd);
-			scsi_done(cmd);
+			if (!test_bit(SCMD_STATE_COMPLETE, &cmd->state)) {
+				set_host_byte(cmd, DID_REQUEUE);
+				scsi_done(cmd);
+			}
 		}
 	}
 
@@ -7976,33 +7986,33 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 	return err ? : result;
 }
 
+struct ufshcd_lu_reset {
+	u64 lun;
+	int err;
+};
+
 static bool ufshcd_clear_lu_cmds(struct request *req, void *priv)
 {
 	struct scsi_cmnd *cmd = blk_mq_rq_to_pdu(req);
 	struct scsi_device *sdev = cmd->device;
 	struct Scsi_Host *shost = sdev->host;
 	struct ufs_hba *hba = shost_priv(shost);
-	const u64 lun = *(u64 *)priv;
+	struct ufshcd_lu_reset *reset = priv;
 	const u32 tag = req->tag;
+	int err;
 
-	if (blk_mq_is_reserved_rq(req) || sdev->lun != lun)
+	if (blk_mq_is_reserved_rq(req) || sdev->lun != reset->lun)
 		return true;
 
-	if (ufshcd_clear_cmd(hba, tag) < 0) {
+	err = ufshcd_clear_cmd(hba, tag);
+	if (err) {
+		reset->err = err;
 		dev_err(hba->dev, "%s: failed to clear request %d\n", __func__,
 			tag);
 		return true;
 	}
 
-	if (hba->mcq_enabled) {
-		struct ufs_hw_queue *hwq = ufshcd_mcq_req_to_hwq(hba, req);
-
-		if (hwq)
-			ufshcd_mcq_poll_cqe_lock(hba, hwq);
-		return true;
-	}
-
-	if (ufshcd_clear_outstanding_reqs(hba, BIT(tag)))
+	if (!hba->mcq_enabled && ufshcd_clear_outstanding_reqs(hba, BIT(tag)))
 		ufshcd_compl_one_cqe(hba, tag, NULL);
 	return true;
 }
@@ -8015,6 +8025,7 @@ static bool ufshcd_clear_lu_cmds(struct request *req, void *priv)
  */
 static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 {
+	struct ufshcd_lu_reset reset = { .lun = cmd->device->lun };
 	struct Scsi_Host *host;
 	struct ufs_hba *hba;
 	int err;
@@ -8032,7 +8043,8 @@ static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 		/* clear the commands that were pending for corresponding LUN */
 		blk_mq_tagset_busy_iter(&hba->host->tag_set,
 					ufshcd_clear_lu_cmds,
-					&cmd->device->lun);
+					&reset);
+		err = reset.err;
 	}
 
 	hba->req_abort_count = 0;
@@ -8112,7 +8124,7 @@ int ufshcd_try_to_abort_task(struct ufs_hba *hba, int tag)
 				hba->dev,
 				"%s: cmd with tag %d not pending in the device.\n",
 				__func__, tag);
-			if (!ufshcd_cmd_inflight(cmd)) {
+			if (!ufshcd_cmd_inflight(hba, cmd)) {
 				dev_info(hba->dev,
 					 "%s: cmd with tag=%d completed.\n",
 					 __func__, tag);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index be62165b785e012fe8f55e6cb661a4f9ad5c72a2..95b6a82601e7bf57ce93c93a7d22d6f242b063eb 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -166,6 +166,7 @@ struct ufs_pm_lvl_states {
  * @lun: LUN of the command
  * @intr_cmd: Interrupt command (doesn't participate in interrupt aggregation)
  * @req_abort_skip: skip request abort task flag
+ * @mcq_pending: MCQ request not yet retired by the driver
  * @issue_time_stamp: time stamp for debug purposes (CLOCK_MONOTONIC)
  * @issue_time_stamp_local_clock: time stamp for debug purposes (local_clock)
  * @compl_time_stamp: time stamp for statistics (CLOCK_MONOTONIC)
@@ -190,6 +191,7 @@ struct ufshcd_lrb {
 	u8 lun; /* UPIU LUN id field is only 8-bit wide */
 	bool intr_cmd;
 	bool req_abort_skip;
+	bool mcq_pending;
 	ktime_t issue_time_stamp;
 	u64 issue_time_stamp_local_clock;
 	ktime_t compl_time_stamp;

-- 
2.47.3


