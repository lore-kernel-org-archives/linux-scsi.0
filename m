Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512677;
	b=RilchYbS2A4qn3ZFv7lrM9T62KzomnjzgvznvGG9GSloO7QVOoFimSn12NhHJAa5MbKg
	 cBMza1jlEdp8HPYoYFbROjKWx/AOo9aen/JNY6kv6RyVz6ziDSEaZFxhbIdbKuUX+jSHf
	 qms2bzSVXtg7kd9FCRw+GT9UgHuQEk4UA9i+7OwcANk9CqZJCm5ai2bE8Sw3Z/0hjvE0G
	 28C/na8b/iHurboHE5gsAeyMGMSvi/Q9nrs6XblcBuUGL2nJEWBJUPw4QhuWFiY1p6Beb
	 z0OLLiaP8WFMz6dTK+9fcE5YDtlaVlC+PdXe908ieZcTX8v3gMioBbYptiPktUX5Kkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CLUEYZjH8NPKLG45lUMwgAMNc+oclDR+F28riPgFHMU=;
	b=sK6qUXUv5m/ywLNd9khAgLlBKPKm2vzzhSbCKlyMsUU1e56YVRFXSE2uWB0s+Itm/90Y
	 HVrH3a3aim2A53PnzmKPKdzdtmpd7Z1Utm1kujWsAePmRIkt9GSfBKMydq/R/I7b4q7+c
	 5TQ6auk4YFA36xwboxrhZChkGab20aJOm5eU1izDAhwcXY2V8XUjjkb4IylALymreg4NQ
	 P2LNszcpYSrnQKMcioufRaulW7ysjopw1HwUqozTff6rahzQ5Thw0XK5MRvuXBA5Ro5R1
	 4h9uIVyqxdL4U5RZrYUY3rQvKDIyBdsD6WgE9EXjo/vdCZvChY6Fd6xPA8AuJsfNYsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ph/ZEU9m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61F4606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 13:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ph/ZEU9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A84B1F01565;
	Thu, 17 Dec 2026 13:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512677;
	bh=CLUEYZjH8NPKLG45lUMwgAMNc+oclDR+F28riPgFHMU=;
	h=From:To:Cc:Subject:Date;
	b=Ph/ZEU9mn/Afa0Pqfi2aOK+AXn9/Mc4NuY7e1Qm/i/yhtRxX8JV49zgg7/TLTEQuC
	 /StrcTSlykc522Z0SmjJK2ny9VaaG8ziX+MxS2G0ZvWfnK1ztQWSjAv2YXNmMR5zc+
	 OwHl0xwbUd2ru3G0o2sWmGM6UentqiOPdpgNy5OiHMWoXdLZHfPR/U/3Fqh6+U1Uw4
	 3hM6BaATU03Tk0aFVD209q2Sk5/hsRelUhPlzPQaAFezISqDxnVdaxOAQCvhjPWIvv
	 ZfzZVWmrmu+N6ikGDUuZaTdaYbdpt8WflWYZIyG7Udqbkk3CQsmYqbTHmFJiZgymJK
	 UCdt9H2MJcOXA==
From: Sasha Levin <sashal@kernel.org>
To: Brian King <brking@us.ibm.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: ipr: Fix self-deadlock on an HRRQ lock during fast reboot
Date: Thu, 17 Dec 2026 08:04:36 -0500
Message-ID: <20261217130436.2742402-1-sashal@kernel.org>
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

With the fast_reboot module parameter set, a reboot or kexec on a sis64
adapter quiesces the IOA instead of shutting it down. After the HCAMs
are cancelled, ipr_reset_cancel_hcam_done() checks every HRRQ for a
command that is still outstanding and, if it finds one, resets the IOA.
It does that from inside the loop, with hrrq->_lock held.
ipr_initiate_ioa_reset() then takes every hrrq[i]._lock in turn,
including the one already held, and the CPU spins forever on its own
lock with the host lock held and interrupts off. Any command still
outstanding on the adapter when its shutdown method runs, such as I/O
still in flight on a forced reboot or kexec, hangs the reboot this way.

Only look at the pending queue under the lock, and start the reset
after dropping it. ipr_initiate_ioa_reset() is then called with only
the host lock held, as ipr_timeout() and ipr_reset_cmd_failed() call
it.

Found with slockdep.

Fixes: 4fdd7c7aabbe ("ipr: Reboot speed improvements")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/ipr.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/scsi/ipr.c b/drivers/scsi/ipr.c
index a68ec85a77801..a021a38c9b7a9 100644
--- a/drivers/scsi/ipr.c
+++ b/drivers/scsi/ipr.c
@@ -8226,27 +8226,24 @@ static int ipr_reset_quiesce_done(struct ipr_cmnd *ipr_cmd)
 static int ipr_reset_cancel_hcam_done(struct ipr_cmnd *ipr_cmd)
 {
 	struct ipr_ioa_cfg *ioa_cfg = ipr_cmd->ioa_cfg;
-	struct ipr_cmnd *loop_cmd;
 	struct ipr_hrr_queue *hrrq;
 	int rc = IPR_RC_JOB_CONTINUE;
-	int count = 0;
+	bool pending;
 
 	ENTER;
 	ipr_cmd->job_step = ipr_reset_quiesce_done;
 
 	for_each_hrrq(hrrq, ioa_cfg) {
 		spin_lock(&hrrq->_lock);
-		list_for_each_entry(loop_cmd, &hrrq->hrrq_pending_q, queue) {
-			count++;
+		pending = !list_empty(&hrrq->hrrq_pending_q);
+		spin_unlock(&hrrq->_lock);
+
+		if (pending) {
 			ipr_initiate_ioa_reset(ioa_cfg, IPR_SHUTDOWN_NONE);
 			list_add_tail(&ipr_cmd->queue, &ipr_cmd->hrrq->hrrq_free_q);
 			rc = IPR_RC_JOB_RETURN;
 			break;
 		}
-		spin_unlock(&hrrq->_lock);
-
-		if (count)
-			break;
 	}
 
 	LEAVE;
-- 
2.53.0

