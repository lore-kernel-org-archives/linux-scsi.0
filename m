Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612490;
	b=GyG5lNDWTxVpWqbRb+xV/tPFuYJ6KtPhZFb54Q5gIiAMC5MLQTyL1PGKYFCLc/Nj34Ya
	 ljQEUot73nQwsFJCaUq/+q61xTojtuOpMgjyVzKcy3emsNjegmzvHe3kptOkLC/WMPngA
	 n8oP+PUiwo/CYZDZqZA5vv1kbjcTJ0WJp1/QRNKkGZkVeK9saPi3ZePPCM0bufnQOmMBI
	 NL6M8unWPDcwdaW1uB3K0FncOzDwBPy7u2H+U2MUrxymkp5AOx7sH9ELh1mlyNkKcXXYE
	 YJ6NcgIdGcBFS/xOJgsIggJe6iA06QBZzwSi+gh89xYd11sz+C+xlFePHC71s4lchUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O0+psFtRW/YiqmHhM7GojcXrcw0lecxQocAf6Znbnvc=;
	b=jDoc5nxIZ5HggFMJBXF+RSsVyZ3vE6iMxlFiSlbLkzjbXiPk4eZcEhO5t+7OcmieAzHn
	 MJ3bPkPggr/CKiz9lPBuniWBq5/FiPEriS4tJ5coedJOK5u2P7KiblFM37l2SNBM1Ukal
	 lwzzq+YPOVOzarjQvQSuNx/jKpJkpLVBwd9cDg96a8uMJV0EDHGrflsdmz0UK5VnVlZEF
	 dgutqPFqe9Ath2mI0yy29GPQqUvM3+H+KxFIsF0PC5kFwvrbSCUbzcSNqA7re1Z59nd3Z
	 sHzJeN1YvsrC9qyjujuhPuVDCi9ZW4oYHmLLcxUIsuA+wed/al05zgFFM3KbPUCN9vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSkaAkdL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D50606A682
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 16:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSkaAkdL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D53E1F000DB;
	Fri, 18 Dec 2026 16:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612490;
	bh=O0+psFtRW/YiqmHhM7GojcXrcw0lecxQocAf6Znbnvc=;
	h=From:To:Cc:Subject:Date;
	b=kSkaAkdLNhPonR47YGOcvdso0pJAsij5NH5nz6ZDdc8AnS6Wni8riXyGjuOh5O3HC
	 MG9j0J91Vj3j51C6xub5/sphw3zwtbcXaZ3Oo2gLzpF1lEqMMG6xbVMu3oSsgoXqih
	 MfU7u+Hv4MnqDlHrCkIlhEczse937of8fxiiEEAyZVk8lXfPIb7dTLbYlHNkzgxden
	 B6VRKLXALGeVfg9+LZWWaGr3fVr5mHO+kWTPgkG+TveKnERLPdIHBZw9dpUiigyCHM
	 q0DqHlqWxhi9Hmh0HUEODnzQjvlC9+CtY02hfg5ojV/hpogZ1hr6PsUQIrX3PazGf6
	 jnHHvcJ45igMA==
From: Sasha Levin <sashal@kernel.org>
To: Justin Tee <justin.tee@broadcom.com>,
	Paul Ely <paul.ely@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: James Smart <jsmart2021@gmail.com>,
	Hannes Reinecke <hare@suse.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: lpfc: Fix hbalock and buf_lock order in lpfc_sli_abort_taskmgmt()
Date: Fri, 18 Dec 2026 11:48:08 -0500
Message-ID: <20261218164808.3544376-1-sashal@kernel.org>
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
briefly so the holder can finish, then retry the same iotag.

Found with slockdep.

Fixes: c2017260eea2 ("scsi: lpfc: Rework locking on SCSI io completion")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/lpfc/lpfc_sli.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
index 9173263c87f93..a379c02cec6c6 100644
--- a/drivers/scsi/lpfc/lpfc_sli.c
+++ b/drivers/scsi/lpfc/lpfc_sli.c
@@ -12894,7 +12894,14 @@ lpfc_sli_abort_taskmgmt(struct lpfc_vport *vport, struct lpfc_sli_ring *pring,
 
 		/* Guard against IO completion being called at same time */
 		lpfc_cmd = container_of(iocbq, struct lpfc_io_buf, cur_iocbq);
-		spin_lock(&lpfc_cmd->buf_lock);
+		if (!spin_trylock(&lpfc_cmd->buf_lock)) {
+			/* buf_lock nests outside hbalock, let its holder go */
+			spin_unlock_irqrestore(&phba->hbalock, iflags);
+			usleep_range(10, 20);
+			spin_lock_irqsave(&phba->hbalock, iflags);
+			i--;
+			continue;
+		}
 
 		if (!lpfc_cmd->pCmd) {
 			spin_unlock(&lpfc_cmd->buf_lock);
-- 
2.53.0

