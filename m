Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680621;
	b=cUSB8WoFGzGNP8aymIwbDuartnOe4l//STTpeop7P99viHXHjDDnHEaB1h5h8sLsLoMj
	 m1fPg7LzGTXqy0AzNTBDCn42q1biaUxkt3iFATllxEC0o2+yMBuloPvtfvM8riIlsJTrS
	 rGmUrfg1q3H6N2LYKvYan/MJ76QfZckV43xgReIUo9xzMIbVZSy1rfL0CSM7GMxndYxa8
	 nnMeAW/eSSPV/2otM1OVRdx6wZ+I4zLM91nhjb1dtfOFu48vIg4bPdZbEC4e/A5nAyq0G
	 VezEuA/xkgtgRURgnDew2QgCHzt73BMNuXJtAcSdwMTKvcg8MkECqNS7RpqhGdWOlPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zHI5ydwTc41lduHTX4Tywh+3WRoUbtWHo9mZ5UFhRR4=;
	b=4Ti75nAklYI1lU3n7eJqa1kg3c8Ija85Po9UlTWxxwQZf622dh2K2DJ8StOnQ2kxklTq
	 /oYcC93UOvBGcmrsrPieheAbwJpjjuvli2+4WnEw225vCw40B4Edzfcw9NAnQn98RJy7T
	 a8AwCeMb2c592yEbkZNcNMbpiMLa+B7a22o0QCo8ZZCa7fczhLTPVNaHV/yUMITcnRAO+
	 WQDk8Zkgsnpya3YwPS07/kDc1H5EBGtKa6fhjznw7Cs5/zkCZNG58TSViEFXf3IYVKvzg
	 +ac07ia2BcazYlD8/+hCLYOFSBhoBpAEuLnwpp983Oc9gIx31wIgZkUiQLa/5p9nStA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUhJs89A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11400606A32F
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 11:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUhJs89A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19ADA1F000D9;
	Sat, 19 Dec 2026 11:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680620;
	bh=zHI5ydwTc41lduHTX4Tywh+3WRoUbtWHo9mZ5UFhRR4=;
	h=From:To:Cc:Subject:Date;
	b=ZUhJs89AqpbRxYkqiiSi5Ds9nyLxRACsLQqMTEzMLAo8h4xT03YL1Y7m589NQaPaS
	 HGPY4WMIpR38VVjmY/M7C4jZn54ZjFn0crmeb7BmuCysBLY+WVS3ipCOgToeu4Y8tQ
	 XkKzTK9MTYpT/Z1J0tuV8ZjXwxynkCUE3AzYD504kYZ7ZDQ2PcX1MU6aCuhw/wx5pf
	 DpBrUS28zM0PyT68RJtB8Gz6AD5HsZJ3gt+23PqWP1kvcjZUcb8yat8hLf7VPaM/Su
	 KawBOhoq2c0WhuU/IzXKA5V6Nh6fog/86PiZs7K8jqb8o96Nh8Yc8Sl56fa6SDDjHa
	 mrHoGhizBYD0A==
From: Sasha Levin <sashal@kernel.org>
To: Justin Tee <justin.tee@broadcom.com>,
	Paul Ely <paul.ely@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: James Smart <jsmart2021@gmail.com>,
	Hannes Reinecke <hare@suse.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2] scsi: lpfc: Fix hbalock and buf_lock order in lpfc_sli_abort_taskmgmt()
Date: Sat, 19 Dec 2026 06:43:39 -0500
Message-ID: <20261219114339.1551070-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

lpfc_sli_abort_taskmgmt() takes lpfc_cmd->buf_lock while it holds
phba->hbalock, but lpfc_abort_handler() and the I/O completion path
take hbalock while they hold buf_lock. A LUN or target reset that races
an abort or an error completion of one of its I/Os can deadlock, with
hbalock held and IRQs off on the resetting CPU.

Only trylock buf_lock in the scan. If it's busy, drop hbalock and sleep
briefly so the holder can finish, then retry the same iotag. The I/O
queues can be flushed or freed while hbalock is dropped, so stop the
scan if HBA_IOQ_FLUSH or LPFC_QUEUE_FREE_INIT is set after retaking it,
and skip an I/O whose io_wq or pring is gone, the same test
lpfc_abort_handler() makes.

Found with slockdep.

Fixes: c2017260eea2 ("scsi: lpfc: Rework locking on SCSI io completion")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes since v1:
- Stop the scan if HBA_IOQ_FLUSH or LPFC_QUEUE_FREE_INIT is set after retaking hbalock
- Skip an I/O whose io_wq is NULL, not only one whose pring is NULL

v1: https://lore.kernel.org/all/20261218164808.3544376-1-sashal@kernel.org/

 drivers/scsi/lpfc/lpfc_sli.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
index 9173263c87f93..7c9c8c3f3776e 100644
--- a/drivers/scsi/lpfc/lpfc_sli.c
+++ b/drivers/scsi/lpfc/lpfc_sli.c
@@ -12872,6 +12872,7 @@ lpfc_sli_abort_taskmgmt(struct lpfc_vport *vport, struct lpfc_sli_ring *pring,
 	int sum, i, ret_val;
 	unsigned long iflags;
 	struct lpfc_sli_ring *pring_s4 = NULL;
+	struct lpfc_queue *io_wq;
 	u16 ulp_context, iotag, cqid = LPFC_WQE_CQ_ID_DEFAULT;
 	bool ia;
 
@@ -12894,7 +12895,17 @@ lpfc_sli_abort_taskmgmt(struct lpfc_vport *vport, struct lpfc_sli_ring *pring,
 
 		/* Guard against IO completion being called at same time */
 		lpfc_cmd = container_of(iocbq, struct lpfc_io_buf, cur_iocbq);
-		spin_lock(&lpfc_cmd->buf_lock);
+		if (!spin_trylock(&lpfc_cmd->buf_lock)) {
+			/* buf_lock nests outside hbalock, let its holder go */
+			spin_unlock_irqrestore(&phba->hbalock, iflags);
+			usleep_range(10, 20);
+			spin_lock_irqsave(&phba->hbalock, iflags);
+			if (test_bit(HBA_IOQ_FLUSH, &phba->hba_flag) ||
+			    (phba->sli.sli_flag & LPFC_QUEUE_FREE_INIT))
+				break;
+			i--;
+			continue;
+		}
 
 		if (!lpfc_cmd->pCmd) {
 			spin_unlock(&lpfc_cmd->buf_lock);
@@ -12902,8 +12913,8 @@ lpfc_sli_abort_taskmgmt(struct lpfc_vport *vport, struct lpfc_sli_ring *pring,
 		}
 
 		if (phba->sli_rev == LPFC_SLI_REV4) {
-			pring_s4 =
-			    phba->sli4_hba.hdwq[iocbq->hba_wqidx].io_wq->pring;
+			io_wq = phba->sli4_hba.hdwq[iocbq->hba_wqidx].io_wq;
+			pring_s4 = io_wq ? io_wq->pring : NULL;
 			if (!pring_s4) {
 				spin_unlock(&lpfc_cmd->buf_lock);
 				continue;
-- 
2.53.0

