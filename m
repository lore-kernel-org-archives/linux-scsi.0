Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512680;
	b=sZR9YvMePIyU54ztG4tchhD4x8Iu6l0OVKUhh2GU3ClbCpf6P0t1s951ZxH8gU8xJ/SP
	 4VggevHaRwY0vB41iD511iyp9ejcX5DqdO4JpEgBkMkR98l8+W+Ko4x57qO6xymHj6qie
	 D0NwGRTgcaVA+bcNRXGPCSLyqX4kQjVX7gMDxNsYZK8ttLlxm2QT5uaK8caz7Jgrrhd2H
	 rhuF2SL65I+fexbMnnurE6sjBO00Tf/vXqwslz/zveKBelA9POcO/IKNJ951Fs+6iLN4f
	 OA1VT3Kjy6YMSPRycKEWBljH5ewCPbpFYFmrwwjaMAoqldEz0S0d0arPzP+3T/U8tNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pQngs9s2FLFHnHvalmz8wyol00lpKoVqCmQZcO9YWrc=;
	b=dKSpmTmhpvo1Ptu0qZ7O81V/iquIkrgsoEzTGsSFDn1TOTKBTg6Pd0/MOWZDPDC/oaXN
	 S6SVSZsY5L8i5gcHEu//rYjbi2SVO5ddZmbpoqPAYwANJJMO5FeWCnbnyzk82PmX8gCgA
	 tL/nfKDqGHS9YUT4tDQmBphrBESU9RfHs/Dwhh+BaBREzsgl0I+vxhTMhh5cf1oL/ZQkR
	 NvVJDeonzDVEECvhrzq0J7JFKCyXVZTbi0gadEbywv8wsUS5rNLJe5lfKTsU4Ieh1z7k+
	 bf5Lry01A09YBrwPioKpI5vrzL3cvW/xA3+y2jhtN3ntLwY4G9zuJy3nvExRpk67gPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVcbBNSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2087C606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 13:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVcbBNSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1587F1F01566;
	Thu, 17 Dec 2026 13:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512679;
	bh=pQngs9s2FLFHnHvalmz8wyol00lpKoVqCmQZcO9YWrc=;
	h=From:To:Cc:Subject:Date;
	b=mVcbBNSkQfVJVtQHSNEMVIP1zxYkg1ZzCayiG7Q/y98IrlCXZK2mDGuwBmJsj8nq0
	 YP1R+jbWc8jnWY1fhkbYbZXy9aRGZbYSCdE9tkdt2LehJaPIVeIeMMTLULfpUTOOOE
	 SX4nN1sTocx7b6iyeItCynXX+nFvHJhAsyLlMUgc9uT19VvORxrj1WPPyAVEbZLIBP
	 vEeh83miA7CJHl80exykvPPrtQfNkQoUew6cDAT5w6jvvkfizyQukJ3jKv1iirJvyG
	 F/gCt2ahC3Tt8viU+EBTKSpCJXLeSBpzBXsMY4IX5GeRNlyNm+3xv0suwciWJwlj+D
	 /J5n5rw1oNWLA==
From: Sasha Levin <sashal@kernel.org>
To: Nilesh Javali <njavali@marvell.com>,
	GR-FC-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: qla2xxx: Do not dump ISP82xx/8044 firmware under hardware_lock
Date: Thu, 17 Dec 2026 08:04:37 -0500
Message-ID: <20261217130438.2742471-1-sashal@kernel.org>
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

On ISP82xx and ISP8044 adapters with allow_cna_fw_dump set, a mailbox
command timeout or a firmware system error sleeps with hardware_lock
held and interrupts disabled. qla82xx_fw_dump() and qla8044_fw_dump()
take the IDC lock, which sleeps while the hardware semaphore is busy,
and then wait for the chip reset in a loop of msleep(1000) that can run
for up to MAX_LOOP_TIMEOUT seconds. The reset is done by the DPC
thread, which skips its work while the mailbox command is still marked
busy, or which is itself the caller. Meanwhile the adapter's interrupt
handlers spin on hardware_lock. Only root can set allow_cna_fw_dump;
after that, a mailbox command that times out or a system error reported
by the firmware is enough.

The mailbox timeout reaches the dump through qla2xxx_dump_fw(), which
takes hardware_lock around ->fw_dump(). The system error AEN reaches it
through qla2x00_async_event(), which the 82xx and 8044 interrupt
handlers call in hard interrupt context with hardware_lock held.

The 82xx/8044 dump does not touch ha->fw_dump or the ISP registers
that hardware_lock serializes. It blocks SCSI requests, sets
ha->flags.isp82xx_no_md_cap, sets the reset owner in the CRB device
state under the IDC hardware semaphore (on 82xx this also sets
ha->flags.nic_core_reset_owner) and waits for the reset. The 82xx CRB
accessors take ha->hw_lock themselves, and the sysfs ISP reset runs a
similar sequence without hardware_lock. Call it without hardware_lock
from qla2xxx_dump_fw(). In the system error handler skip it for these
adapters: it cannot sleep there, and unless the handler marks the
adapter offline, it already schedules an ISP abort, whose
qla82xx_abort_isp() and qla8044_abort_isp() handle the reset as they do
when allow_cna_fw_dump is not set.

Found with slockdep.

Fixes: a1b23c5a1d17 ("[SCSI] qla2xxx: Read capture firmware dump on mailbox timeout for ISP8044 and ISP82XX.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/qla2xxx/qla_dbg.c | 5 +++++
 drivers/scsi/qla2xxx/qla_isr.c | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/qla2xxx/qla_dbg.c b/drivers/scsi/qla2xxx/qla_dbg.c
index cdf7940eab538..709f44d857c1a 100644
--- a/drivers/scsi/qla2xxx/qla_dbg.c
+++ b/drivers/scsi/qla2xxx/qla_dbg.c
@@ -731,6 +731,11 @@ void qla2xxx_dump_fw(scsi_qla_host_t *vha)
 {
 	unsigned long flags;
 
+	if (IS_P3P_TYPE(vha->hw)) {
+		vha->hw->isp_ops->fw_dump(vha);
+		return;
+	}
+
 	spin_lock_irqsave(&vha->hw->hardware_lock, flags);
 	vha->hw->isp_ops->fw_dump(vha);
 	spin_unlock_irqrestore(&vha->hw->hardware_lock, flags);
diff --git a/drivers/scsi/qla2xxx/qla_isr.c b/drivers/scsi/qla2xxx/qla_isr.c
index 89c2af3fee4f2..efc46fa264c1a 100644
--- a/drivers/scsi/qla2xxx/qla_isr.c
+++ b/drivers/scsi/qla2xxx/qla_isr.c
@@ -1462,7 +1462,8 @@ qla2x00_async_event(scsi_qla_host_t *vha, struct rsp_que *rsp, uint16_t *mb)
 		if ((IS_QLA27XX(ha) || IS_QLA28XX(ha)) &&
 		    rd_reg_word(&reg24->mailbox7) & BIT_8)
 			ha->isp_ops->mpi_fw_dump(vha, 1);
-		ha->isp_ops->fw_dump(vha);
+		if (!IS_P3P_TYPE(ha))
+			ha->isp_ops->fw_dump(vha);
 		ha->flags.fw_init_done = 0;
 		QLA_FW_STOPPED(ha);
 
-- 
2.53.0

