Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612492;
	b=CCmsR0At3zn/wRAwnsyma0OEK5tYmgruJgpOegdqJNJ8GDLVkv/Hmjlqd0zTbDo3kGLi
	 +pJxqOkUtT86G4L5Rtrn3rORUAQmlsq+op6WffsogEFo8QD8HEw2Bg+bMEWq+AHD+oBw8
	 OOgixL25mRh7KuC9lyIA2a0Nb1ecnUu6JIgHpRNAE8URaDbd3l9q9njk+PlZgVKSO34Pl
	 Lo+Tg/RrzKq97P75egqa4+T8SxHmnY8PHvJ0SvAjWNj6kj5vJlWHsfTKqOeTYFY05HdGs
	 3DSk+HrBe+fPjjkm2XVeB1rAOHso6XYVB3RyTIpTBoJBZ5Ydjbj597Y/JTZ6nlqBNEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612492;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UsKIbtM/laE9T/SIBMfcJNpU+smLsiR9Ok/IUfIOHJs=;
	b=ihYSEXhvmwojo848qBJvJMRO/ly6OtBjCqLgjN2zBQjbdKfNM3+xPehPVwJVVSBHHXLh
	 FC3LHcjaB+LQ+qClUgkzOFVTrQzfKmE8miRjhijXQNP2L2bLpJQkY1FOhO7LWc4fdXlZ+
	 asR809mzVRkSvRCIcx7lLKG975WAcj/tZoBChFyhtbmGckjeQKPlW4b+PjdlI778NpqHz
	 4KrpNkTigc3vKZyESpXq2NrW/GgrNhCJYTrn9X7RePC3ZlmIra0iC49hXL3sS5zY7LGBA
	 NQMFueH1OEY8tggJYxmLkDrh0SqJzm5/MLdcQ2+acozyR8tx5kufdwusnVZdqniNe+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogd1UmH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539C3606A68F
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 16:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogd1UmH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A3781F000DD;
	Fri, 18 Dec 2026 16:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612492;
	bh=UsKIbtM/laE9T/SIBMfcJNpU+smLsiR9Ok/IUfIOHJs=;
	h=From:To:Cc:Subject:Date;
	b=ogd1UmH47sqNrOvPlFSujAiS1IYZnp240bkp9CbMtAths82nWzSuA+YyuGPFOYm/v
	 3uO0shiWhXiMomEx/mcspVTilUbMneq9fjbaPcA0euJie6Xl193+cl64ULM3AZaFxh
	 n8ZllV59+7J5SfQFvMHyWhHc9/YD6Jiue2m0j073gG/zkCHRwUUnD0dhN476JlsjaH
	 ojtBceuHNs2wWAWea+aSPZJ2N4NeeqcBEH4j4XhQXAMKM90a50rLYxcQi5DlFtlmim
	 WTfA7/cuBoPvW+9CXoWe3kThPuGkFEjM1X+yTQo27xuASJVDdTodrFq1YBASsmptnX
	 9avD36NtRoItA==
From: Sasha Levin <sashal@kernel.org>
To: Anil Gurumurthy <anil.gurumurthy@qlogic.com>,
	Sudarsana Kalluru <sudarsana.kalluru@qlogic.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: bfa: Don't run bfad_im_queuecommand() under the host lock
Date: Fri, 18 Dec 2026 11:48:10 -0500
Message-ID: <20261218164810.3544404-1-sashal@kernel.org>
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

bfad_im_queuecommand() is built with DEF_SCSI_QCMD(), so it takes
bfad_lock while holding the SCSI host_lock. bfad_iocmd_lunmask() holds
bfad_lock while bfad_reset_sdev_bflags() takes host_lock, so a LUN mask
enable or disable from the bsg vendor interface that races with I/O can
deadlock, and lockdep reports a circular locking dependency.

The queuecommand path doesn't rely on host_lock; the adapter state it
changes is protected by bfad_lock. Drop DEF_SCSI_QCMD().

Found with slockdep.

Fixes: 5b7db7af522d ("[SCSI] bfa: Implement LUN Masking feature using the SCSI Slave Callouts.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/bfa/bfad_im.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/bfa/bfad_im.c b/drivers/scsi/bfa/bfad_im.c
index 97990b285e173..0530325c32654 100644
--- a/drivers/scsi/bfa/bfad_im.c
+++ b/drivers/scsi/bfa/bfad_im.c
@@ -1200,7 +1200,8 @@ bfad_im_itnim_work_handler(struct work_struct *work)
 /*
  * Scsi_Host template entry, queue a SCSI command to the BFAD.
  */
-static enum scsi_qc_status bfad_im_queuecommand_lck(struct scsi_cmnd *cmnd)
+static enum scsi_qc_status bfad_im_queuecommand(struct Scsi_Host *h,
+						struct scsi_cmnd *cmnd)
 {
 	void (*done)(struct scsi_cmnd *) = scsi_done;
 	struct bfad_im_port_s *im_port =
@@ -1274,8 +1275,6 @@ static enum scsi_qc_status bfad_im_queuecommand_lck(struct scsi_cmnd *cmnd)
 	return 0;
 }
 
-static DEF_SCSI_QCMD(bfad_im_queuecommand)
-
 void
 bfad_rport_online_wait(struct bfad_s *bfad)
 {
-- 
2.53.0

